output "hostnames" {
  description = "Hostnames of the Windows VMs"
  value       = azurerm_windows_virtual_machine.vm[*].computer_name
}

output "fqdns" {
  description = "Domain names of the Windows VMs"
  value       = azurerm_public_ip.pip[*].fqdn
}

output "private_ips" {
  description = "Private IP addresses of the Windows VMs"
  value       = azurerm_windows_virtual_machine.vm[*].private_ip_address
}

output "public_ips" {
  description = "Public IP addresses of the Windows VMs"
  value       = azurerm_windows_virtual_machine.vm[*].public_ip_address
}

output "vm_names" {
  description = "Names of the Windows VMs, used by the data disk module"
  value       = local.vm_names
}

output "vm_ids" {
  description = "IDs of the Windows VMs, in the same order as vm_names"
  value       = azurerm_windows_virtual_machine.vm[*].id
}
