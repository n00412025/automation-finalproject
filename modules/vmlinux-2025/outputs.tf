output "hostnames" {
  description = "Hostnames of the Linux VMs"
  value       = { for k, vm in azurerm_linux_virtual_machine.vm : k => vm.computer_name }
}

output "fqdns" {
  description = "Fully qualified domain names of the Linux VMs"
  value       = { for k, pip in azurerm_public_ip.pip : k => pip.fqdn }
}

output "private_ips" {
  description = "Private IP addresses of the Linux VMs"
  value       = { for k, vm in azurerm_linux_virtual_machine.vm : k => vm.private_ip_address }
}

output "public_ips" {
  description = "Public IP addresses of the Linux VMs"
  value       = { for k, vm in azurerm_linux_virtual_machine.vm : k => vm.public_ip_address }
}

output "vm_ids" {
  description = "IDs of the Linux VMs, used by the data disk module"
  value       = { for k, vm in azurerm_linux_virtual_machine.vm : k => vm.id }
}

output "zones" {
  description = "Availability zone of each Linux VM"
  value       = { for k, v in var.linux_vms : k => v.zone }
}

output "nics" {
  description = "NIC ID and IP configuration name of each Linux VM, used by the load balancer module"
  value = {
    for k, nic in azurerm_network_interface.nic : k => {
      nic_id                = nic.id
      ip_configuration_name = nic.ip_configuration[0].name
    }
  }
}
