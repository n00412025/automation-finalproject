locals {
  vm_names = [for i in range(var.vm_count) : "${var.vm_name_prefix}${i + 1}"]
}

resource "azurerm_availability_set" "avset" {
  name                         = var.avset_name
  location                     = var.location
  resource_group_name          = var.rg_name
  platform_fault_domain_count  = var.avset_fault_domains
  platform_update_domain_count = var.avset_update_domains
  managed                      = true
  tags                         = var.tags
}

resource "azurerm_public_ip" "pip" {
  count               = var.vm_count
  name                = "${local.vm_names[count.index]}-pip"
  location            = var.location
  resource_group_name = var.rg_name
  sku                 = var.public_ip_sku
  allocation_method   = var.public_ip_allocation
  domain_name_label   = "${var.dns_label_prefix}${local.vm_names[count.index]}"
  tags                = var.tags
}

resource "azurerm_network_interface" "nic" {
  count               = var.vm_count
  name                = "${local.vm_names[count.index]}-nic"
  location            = var.location
  resource_group_name = var.rg_name
  tags                = var.tags

  ip_configuration {
    name                          = "${local.vm_names[count.index]}-ipconfig"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.pip[count.index].id
  }
}

resource "azurerm_windows_virtual_machine" "vm" {
  count                 = var.vm_count
  name                  = local.vm_names[count.index]
  computer_name         = local.vm_names[count.index]
  location              = var.location
  resource_group_name   = var.rg_name
  size                  = var.vm_size
  disk_controller_type  = var.disk_controller_type
  availability_set_id   = azurerm_availability_set.avset.id
  admin_username        = var.admin_username
  admin_password        = var.admin_password
  network_interface_ids = [azurerm_network_interface.nic[count.index].id]
  tags                  = var.tags

  os_disk {
    name                 = "${local.vm_names[count.index]}-osdisk"
    caching              = var.os_disk_caching
    storage_account_type = var.os_disk_storage_type
  }

  source_image_reference {
    publisher = var.image.publisher
    offer     = var.image.offer
    sku       = var.image.sku
    version   = var.image.version
  }

  boot_diagnostics {
    storage_account_uri = var.boot_diagnostics_uri
  }
}

resource "azurerm_virtual_machine_extension" "antimalware" {
  count                      = var.vm_count
  name                       = var.antimalware.type
  virtual_machine_id         = azurerm_windows_virtual_machine.vm[count.index].id
  publisher                  = var.antimalware.publisher
  type                       = var.antimalware.type
  type_handler_version       = var.antimalware.version
  auto_upgrade_minor_version = true
  tags                       = var.tags

  settings = jsonencode({
    AntimalwareEnabled        = true
    RealtimeProtectionEnabled = "true"
    ScheduledScanSettings = {
      isEnabled = "true"
      day       = "7"
      time      = "120"
      scanType  = "Quick"
    }
  })
}
