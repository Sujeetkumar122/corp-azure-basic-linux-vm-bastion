variable "virtual_machines" {
  description = "Map of Linux Virtual Machines"
  type = map(object({
    name                         = string
    location                     = string
    resource_group_name          = string
    size                         = string
    admin_username               = string
    admin_password               = string
    subnet_id                    = string
    os_disk_storage_account_type = optional(string, "Standard_LRS")
    tags                         = optional(map(string), {})
  }))
}
