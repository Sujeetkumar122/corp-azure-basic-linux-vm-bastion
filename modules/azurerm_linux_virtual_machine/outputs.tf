output "vm_ids" {
  description = "Map of Virtual Machine IDs"
  value       = { for k, v in azurerm_linux_virtual_machine.vm : k => v.id }
}

output "vm_private_ips" {
  description = "Map of VM Private IP addresses"
  value       = { for k, v in azurerm_network_interface.nic : k => v.ip_configuration[0].private_ip_address }
}
