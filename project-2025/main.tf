variable "admin_source_cidr" {
  description = "Public IPv4 CIDR of the automation network, allowed to access management ports"
  type        = string
  default     = "153.68.121.78/32"
}

locals {
  humber_id = "2025" # last 4 digits of the Humber ID, put in front of every name
  location  = "westus3"

  tags = {
    Project        = "CCGC 5502 Automation Project"
    Name           = "victor.varon"
    ExpirationDate = "2028-12-31"
    Environment    = "Lab"
  }

  # Passwords and keys live outside the repo so nothing secret is committed.
  secrets_dir      = pathexpand("~/.ccgc5502")
  ssh_public_key   = pathexpand("~/.ssh/ccgc5502_rsa.pub")
  ssh_private_key  = pathexpand("~/.ssh/ccgc5502_rsa")
  windows_password = trimspace(file("${local.secrets_dir}/windows_admin_password"))
  db_password      = trimspace(file("${local.secrets_dir}/db_admin_password"))

  # One Linux VM per availability zone; add an entry to scale out.
  linux_vms = {
    "${local.humber_id}-linux-vm1" = { zone = "1" }
    "${local.humber_id}-linux-vm2" = { zone = "2" }
    "${local.humber_id}-linux-vm3" = { zone = "3" }
  }
}

module "rgroup-2025" {
  source   = "../modules/rgroup-2025"
  rg_name  = "${local.humber_id}-RG"
  location = local.location
  tags     = local.tags
}

module "network-2025" {
  source                    = "../modules/network-2025"
  rg_name                   = module.rgroup-2025.rg_name
  location                  = local.location
  tags                      = local.tags
  vnet_name                 = "${local.humber_id}-VNET"
  vnet_address_space        = ["10.0.0.0/16"]
  subnet_name               = "${local.humber_id}-SUBNET"
  subnet_address_prefixes   = ["10.0.1.0/24"]
  nsg_name                  = "${local.humber_id}-NSG"
  nsg_source_address_prefix = var.admin_source_cidr
}

module "common-2025" {
  source             = "../modules/common-2025"
  rg_name            = module.rgroup-2025.rg_name
  location           = local.location
  tags               = local.tags
  law_name           = "${local.humber_id}-LAW"
  law_retention_days = 30
  rsv_name           = "n${local.humber_id}-RSV" # vault names must start with a letter
  sa_name            = "${local.humber_id}commonvvaron"
  sa_replication     = "LRS"
}

module "vmlinux-2025" {
  source               = "../modules/vmlinux-2025"
  rg_name              = module.rgroup-2025.rg_name
  location             = local.location
  tags                 = local.tags
  subnet_id            = module.network-2025.subnet_id
  linux_vms            = local.linux_vms
  vm_size              = "Standard_D2as_v4"
  admin_username       = "linuxadmin"
  public_key_path      = local.ssh_public_key
  boot_diagnostics_uri = module.common-2025.sa_primary_blob_endpoint

  # Install the subnet security rules before creating the Linux servers.
  depends_on = [module.network-2025]
}

module "vmwindows-2025" {
  source               = "../modules/vmwindows-2025"
  rg_name              = module.rgroup-2025.rg_name
  location             = local.location
  tags                 = local.tags
  subnet_id            = module.network-2025.subnet_id
  vm_count             = 1
  vm_name_prefix       = "${local.humber_id}-win-vm"
  avset_name           = "${local.humber_id}-WIN-AVSET"
  vm_size              = "Standard_F1ads_v7"
  admin_username       = "winadmin2025"
  admin_password       = local.windows_password
  boot_diagnostics_uri = module.common-2025.sa_primary_blob_endpoint
}

module "datadisk-2025" {
  source   = "../modules/datadisk-2025"
  rg_name  = module.rgroup-2025.rg_name
  location = local.location
  tags     = local.tags

  # One 10 GB disk for each of the 4 VMs
  vms = merge(
    { for name, id in module.vmlinux-2025.vm_ids : name => { vm_id = id, zone = module.vmlinux-2025.zones[name] } },
    { for i, name in module.vmwindows-2025.vm_names : name => { vm_id = module.vmwindows-2025.vm_ids[i], zone = null } }
  )
  disk_size_gb = 10
}

module "loadbalancer-2025" {
  source         = "../modules/loadbalancer-2025"
  rg_name        = module.rgroup-2025.rg_name
  location       = local.location
  tags           = local.tags
  lb_name        = "${local.humber_id}-LB"
  public_ip_name = "${local.humber_id}-LB-PIP"
  dns_label      = "n${local.humber_id}-lb" # DNS labels must start with a letter
  backend_nics   = module.vmlinux-2025.nics
}

module "database-2025" {
  source         = "../modules/database-2025"
  rg_name        = module.rgroup-2025.rg_name
  location       = local.location
  tags           = local.tags
  server_name    = "${local.humber_id}-psql-vvaron"
  sku_name       = "GP_Standard_D2ds_v5"
  admin_login    = "pgadmin2025"
  admin_password = local.db_password
}

resource "local_file" "inventory" {
  filename        = "${path.module}/ansible/inventory.ini"
  file_permission = "0600"
  content = templatefile("${path.module}/ansible/inventory.tftpl", {
    hosts       = module.vmlinux-2025.public_ips
    fqdns       = module.vmlinux-2025.fqdns
    private_key = local.ssh_private_key
  })
}

resource "terraform_data" "ansible" {
  depends_on = [module.datadisk-2025, module.vmlinux-2025, module.loadbalancer-2025]
  triggers_replace = [module.vmlinux-2025.vm_ids, local_file.inventory.content,
    { for f in fileset("${path.module}/ansible", "**/*.yml") : f => filesha256("${path.module}/ansible/${f}") if f != "verify.yml" }
  ]
  # Configuration must exist before Ansible starts.
  input = local_file.ansible_config.id

  provisioner "local-exec" {
    working_dir = "${path.module}/ansible"
    command     = "ansible-playbook 2025-playbook.yml"
  }
}

resource "local_file" "ansible_config" {
  filename        = "${path.module}/ansible/ansible.cfg"
  file_permission = "0644"
  content         = <<-EOT
    [defaults]
    inventory = ./inventory.ini
    roles_path = ./roles
    interpreter_python = auto_silent

    [ssh_connection]
    ssh_args = -o StrictHostKeyChecking=accept-new
  EOT
}
