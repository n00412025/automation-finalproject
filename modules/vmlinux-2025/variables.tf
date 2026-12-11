variable "rg_name" {
  description = "Resource group for the Linux VMs"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "tags" {
  description = "Tags applied to every Linux VM resource"
  type        = map(string)
}

variable "subnet_id" {
  description = "Subnet the VM network interfaces join"
  type        = string
}

variable "linux_vms" {
  description = "Linux VMs to create, keyed by VM name, each in its own availability zone"
  type = map(object({
    zone = string
  }))
}

variable "vm_size" {
  description = "VM size (1 or 2 vCPU)"
  type        = string
  default     = "Standard_D2as_v4"
}

variable "admin_username" {
  description = "Admin user created on each Linux VM"
  type        = string
  default     = "linuxadmin"
}

variable "public_key_path" {
  description = "Path to the SSH public key installed on the VMs"
  type        = string
}

variable "image" {
  description = "Marketplace image for the Linux VMs"
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
  default = {
    publisher = "almalinux"
    offer     = "almalinux-x86_64"
    sku       = "9-gen2"
    version   = "9.9.2026113001"
  }
}

variable "os_disk_storage_type" {
  description = "Storage type of the OS disks"
  type        = string
  default     = "Standard_LRS"
}

variable "os_disk_caching" {
  description = "Caching mode of the OS disks"
  type        = string
  default     = "ReadWrite"
}

variable "boot_diagnostics_uri" {
  description = "Blob endpoint of the storage account used for boot diagnostics"
  type        = string
}

variable "public_ip_sku" {
  description = "SKU of the VM public IP addresses"
  type        = string
  default     = "Standard"
}

variable "public_ip_allocation" {
  description = "Allocation method of the VM public IP addresses"
  type        = string
  default     = "Static"
}

variable "dns_label_prefix" {
  description = "Letter put in front of each VM name to form its DNS label (labels must start with a letter)"
  type        = string
  default     = "n"
}

variable "extensions" {
  description = "VM extensions installed on every Linux VM"
  type = map(object({
    publisher                  = string
    type                       = string
    version                    = string
    auto_upgrade_minor_version = bool
  }))
  default = {
    networkwatcher = {
      publisher                  = "Microsoft.Azure.NetworkWatcher"
      type                       = "NetworkWatcherAgentLinux"
      version                    = "1.0"
      auto_upgrade_minor_version = true
    }
    azuremonitor = {
      publisher                  = "Microsoft.Azure.Monitor"
      type                       = "AzureMonitorLinuxAgent"
      version                    = "1.0"
      auto_upgrade_minor_version = true
    }
  }
}
