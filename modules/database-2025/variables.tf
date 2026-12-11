variable "rg_name" {
  description = "Resource group for the database"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "tags" {
  description = "Tags applied to the database server"
  type        = map(string)
}

variable "server_name" {
  description = "Name of the PostgreSQL Flexible Server (globally unique, lowercase)"
  type        = string
}

variable "postgres_version" {
  description = "PostgreSQL major version"
  type        = string
  default     = "16"
}

variable "sku_name" {
  description = "Compute size (this subscription blocks the Burstable sizes, so General Purpose D2ds_v5 is the cheapest allowed)"
  type        = string
  default     = "GP_Standard_D2ds_v5"
}

variable "storage_mb" {
  description = "Storage size in MB (32 GB is the smallest)"
  type        = number
  default     = 32768
}

variable "storage_tier" {
  description = "Performance tier of the storage"
  type        = string
  default     = "P4"
}

variable "backup_retention_days" {
  description = "Days backups are kept (7 is the minimum)"
  type        = number
  default     = 7
}

variable "geo_redundant_backup" {
  description = "Copy backups to the paired region"
  type        = bool
  default     = false
}

variable "zone" {
  description = "Availability zone of the server (null lets Azure pick a zone with capacity)"
  type        = string
  default     = null
}

variable "admin_login" {
  description = "Administrator login of the server"
  type        = string
  default     = "pgadmin2025"
}

variable "admin_password" {
  description = "Administrator password of the server"
  type        = string
  sensitive   = true
}
