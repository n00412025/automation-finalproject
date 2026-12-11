output "resource_group_name" {
  value = module.rgroup-2025.rg_name
}

output "vnet_name" {
  value = module.network-2025.vnet_name
}

output "subnet_name" {
  value = module.network-2025.subnet_name
}

output "log_analytics_workspace_name" {
  value = module.common-2025.law_name
}

output "recovery_services_vault_name" {
  value = module.common-2025.rsv_name
}

output "storage_account_name" {
  value = module.common-2025.sa_name
}

output "linux_hostnames" {
  value = module.vmlinux-2025.hostnames
}

output "linux_fqdns" {
  value = module.vmlinux-2025.fqdns
}

output "linux_private_ips" {
  value = module.vmlinux-2025.private_ips
}

output "linux_public_ips" {
  value = module.vmlinux-2025.public_ips
}

output "windows_hostnames" {
  value = module.vmwindows-2025.hostnames
}

output "windows_fqdns" {
  value = module.vmwindows-2025.fqdns
}

output "windows_private_ips" {
  value = module.vmwindows-2025.private_ips
}

output "windows_public_ips" {
  value = module.vmwindows-2025.public_ips
}

output "load_balancer_name" {
  value = module.loadbalancer-2025.lb_name
}

output "load_balancer_fqdn" {
  value = module.loadbalancer-2025.lb_fqdn
}

output "database_name" {
  value = module.database-2025.db_name
}
