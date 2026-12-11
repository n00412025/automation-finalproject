variable "rg_name" {
  description = "Resource group for the Windows VMs"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "tags" {
  description = "Tags applied to every Windows VM resource"
  type        = map(string)
}

variable "subnet_id" {
  description = "Subnet the VM network interfaces join"
  type        = string
}

variable "vm_count" {
  description = "Number of Windows VMs to create"
  type        = number
  default     = 1
}

variable "vm_name_prefix" {
  description = "VM names are this prefix plus a number (computer names are limited to 15 characters)"
  type        = string
}

variable "avset_name" {
  description = "Name of the availability set"
  type        = string
}

variable "avset_fault_domains" {
  description = "Fault domains in the availability set"
  type        = number
  default     = 2
}

variable "avset_update_domains" {
  description = "Update domains in the availability set"
  type        = number
  default     = 5
}

variable "vm_size" {
  description = "VM size (1 or 2 vCPU)"
  type        = string
  default     = "Standard_F1ads_v7"
}

variable "disk_controller_type" {
  description = "Disk controller of the VM (v7 sizes need NVMe)"
  type        = string
  default     = "NVMe"
}

variable "admin_username" {
  description = "Local administrator of the Windows VMs"
  type        = string
  default     = "winadmin2025"
}

variable "admin_password" {
  description = "Password of the local administrator"
  type        = string
  sensitive   = true
}

variable "image" {
  description = "Marketplace image for the Windows VMs"
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
  default = {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-datacenter-azure-edition"
    version   = "latest"
  }
}

variable "os_disk_storage_type" {
  description = "Storage type of the OS disk"
  type        = string
  default     = "Standard_LRS"
}

variable "os_disk_caching" {
  description = "Caching mode of the OS disk"
  type        = string
  default     = "ReadWrite"
}

variable "boot_diagnostics_uri" {
  description = "Blob endpoint of the storage account used for boot diagnostics"
  type        = string
}

variable "public_ip_sku" {
  description = "SKU of the VM public IP address"
  type        = string
  default     = "Standard"
}

variable "public_ip_allocation" {
  description = "Allocation method of the VM public IP address"
  type        = string
  default     = "Static"
}

variable "dns_label_prefix" {
  description = "Letter put in front of each VM name to form its DNS label (labels must start with a letter)"
  type        = string
  default     = "n"
}

variable "antimalware" {
  description = "Microsoft Antimalware extension"
  type = object({
    publisher = string
    type      = string
    version   = string
  })
  default = {
    publisher = "Microsoft.Azure.Security"
    type      = "IaaSAntimalware"
    version   = "1.3"
  }
}
