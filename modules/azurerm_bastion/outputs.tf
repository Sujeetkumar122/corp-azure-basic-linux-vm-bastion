output "bastion_dns_names" {
  description = "DNS names of provisioned Azure Bastion hosts"
  value       = { for k, v in azurerm_bastion_host.bastion : k => v.dns_name }
}
