variable "bastion_hosts" {
  description = "Map of Azure Bastion hosts"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    subnet_id           = string
    tags                = optional(map(string), {})
  }))
}
