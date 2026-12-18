module "resource_groups" {
  source          = "../../modules/azurerm_resource_group"
  resource_groups = var.resource_groups
}

module "virtual_networks" {
  source     = "../../modules/azurerm_virtual_network"
  vnets      = var.vnets
  subnets    = var.subnets
  depends_on = [module.resource_groups]
}

module "bastion" {
  source = "../../modules/azurerm_bastion"
  bastion_hosts = {
    "main" = {
      name                = "bas-${var.environment}-basic-01"
      location            = var.location
      resource_group_name = module.resource_groups.resource_group_names["compute"]
      subnet_id           = module.virtual_networks.subnet_ids["bastion"]
      tags                = var.common_tags
    }
  }
  depends_on = [module.virtual_networks]
}

module "virtual_machines" {
  source = "../../modules/azurerm_linux_virtual_machine"
  virtual_machines = {
    "app-01" = {
      name                         = "vm-${var.environment}-basic-app-01"
      location                     = var.location
      resource_group_name          = module.resource_groups.resource_group_names["compute"]
      size                         = var.vm_size
      admin_username               = var.vm_admin_username
      admin_password               = var.vm_admin_password
      subnet_id                    = module.virtual_networks.subnet_ids["workload"]
      os_disk_storage_account_type = "Premium_LRS"
      tags                         = var.common_tags
    }
  }
  depends_on = [module.virtual_networks]
}
