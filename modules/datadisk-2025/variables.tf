variable "rg_name" {
  description = "Resource group for the data disks"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "tags" {
  description = "Tags applied to every data disk"
  type        = map(string)
}

variable "vms" {
  description = "VMs that each get one data disk, keyed by VM name; zone is null for VMs outside a zone"
  type = map(object({
    vm_id = string
    zone  = optional(string)
  }))
}

variable "disk_size_gb" {
  description = "Size of each data disk in GB"
  type        = number
  default     = 10
}

variable "storage_account_type" {
  description = "Storage type of the data disks"
  type        = string
  default     = "Standard_LRS"
}

variable "lun" {
  description = "Logical unit number the disk is attached at"
  type        = number
  default     = 0
}

variable "caching" {
  description = "Caching mode of the attached disks"
  type        = string
  default     = "ReadWrite"
}
