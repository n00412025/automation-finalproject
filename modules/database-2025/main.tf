resource "azurerm_postgresql_flexible_server" "db" {
  name                          = var.server_name
  location                      = var.location
  resource_group_name           = var.rg_name
  version                       = var.postgres_version
  sku_name                      = var.sku_name
  storage_mb                    = var.storage_mb
  storage_tier                  = var.storage_tier
  backup_retention_days         = var.backup_retention_days
  geo_redundant_backup_enabled  = var.geo_redundant_backup
  zone                          = var.zone
  administrator_login           = var.admin_login
  administrator_password        = var.admin_password
  public_network_access_enabled = true
  tags                          = var.tags

  # Azure picks the zone when none is set; don't try to change it afterwards.
  lifecycle {
    ignore_changes = [zone]
  }
}
