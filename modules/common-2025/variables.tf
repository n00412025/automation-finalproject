variable "rg_name" {
  description = "Resource group for the common services"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "tags" {
  description = "Tags applied to every common service"
  type        = map(string)
}

variable "law_name" {
  description = "Name of the Log Analytics workspace"
  type        = string
}

variable "law_sku" {
  description = "Pricing tier of the Log Analytics workspace"
  type        = string
  default     = "PerGB2018"
}

variable "law_retention_days" {
  description = "Days the workspace keeps data"
  type        = number
  default     = 30
}

variable "rsv_name" {
  description = "Name of the Recovery Services vault (must start with a letter)"
  type        = string
}

variable "rsv_sku" {
  description = "SKU of the Recovery Services vault"
  type        = string
  default     = "Standard"
}

variable "rsv_storage_mode" {
  description = "Backup storage redundancy of the vault"
  type        = string
  default     = "LocallyRedundant"
}

variable "sa_name" {
  description = "Name of the storage account (3-24 lowercase letters and numbers, globally unique)"
  type        = string
}

variable "sa_tier" {
  description = "Performance tier of the storage account"
  type        = string
  default     = "Standard"
}

variable "sa_replication" {
  description = "Replication type of the storage account"
  type        = string
  default     = "LRS"
}
