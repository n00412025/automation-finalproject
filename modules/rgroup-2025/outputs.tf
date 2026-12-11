output "rg_name" {
  description = "Name of the resource group"
  value       = azurerm_resource_group.rg.name
}

output "location" {
  description = "Region of the resource group"
  value       = azurerm_resource_group.rg.location
}
