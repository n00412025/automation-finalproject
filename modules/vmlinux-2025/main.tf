locals {
  # One entry per VM and extension, e.g. "2025-linux-vm1-networkwatcher"
  vm_extensions = {
    for pair in setproduct(keys(var.linux_vms), keys(var.extensions)) :
    "${pair[0]}-${pair[1]}" => {
      vm        = pair[0]
      extension = var.extensions[pair[1]]
    }
  }
}

resource "azurerm_public_ip" "pip" {
  for_each            = var.linux_vms
  name                = "${each.key}-pip"
  location            = var.location
  resource_group_name = var.rg_name
  sku                 = var.public_ip_sku
  allocation_method   = var.public_ip_allocation
  zones               = [each.value.zone]
  domain_name_label   = "${var.dns_label_prefix}${each.key}"
  tags                = var.tags
}

resource "azurerm_network_interface" "nic" {
  for_each            = var.linux_vms
  name                = "${each.key}-nic"
  location            = var.location
  resource_group_name = var.rg_name
  tags                = var.tags

  ip_configuration {
    name                          = "${each.key}-ipconfig"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.pip[each.key].id
  }
}

resource "azurerm_linux_virtual_machine" "vm" {
  for_each                        = var.linux_vms
  name                            = each.key
  computer_name                   = each.key
  location                        = var.location
  resource_group_name             = var.rg_name
  size                            = var.vm_size
  zone                            = each.value.zone
  admin_username                  = var.admin_username
  disable_password_authentication = true
  network_interface_ids           = [azurerm_network_interface.nic[each.key].id]
  tags                            = var.tags

  admin_ssh_key {
    username   = var.admin_username
    public_key = file(var.public_key_path)
  }

  os_disk {
    name                 = "${each.key}-osdisk"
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

resource "azurerm_virtual_machine_extension" "ext" {
  for_each                   = local.vm_extensions
  name                       = each.value.extension.type
  virtual_machine_id         = azurerm_linux_virtual_machine.vm[each.value.vm].id
  publisher                  = each.value.extension.publisher
  type                       = each.value.extension.type
  type_handler_version       = each.value.extension.version
  auto_upgrade_minor_version = each.value.extension.auto_upgrade_minor_version
  tags                       = var.tags
}
