output "vm_ids" {
  description = "Provisioned VM IDs"
  value       = module.virtual_machines.vm_ids
}

output "vm_private_ips" {
  description = "Private IPs of VMs"
  value       = module.virtual_machines.vm_private_ips
}

output "bastion_dns_names" {
  description = "Bastion DNS names"
  value       = module.bastion.bastion_dns_names
}
