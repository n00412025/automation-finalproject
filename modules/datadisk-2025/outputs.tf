output "disk_names" {
  description = "Names of the data disks"
  value       = [for d in azurerm_managed_disk.disk : d.name]
}
