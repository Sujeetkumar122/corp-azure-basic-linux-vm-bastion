environment       = "prod"
location          = "eastus2"
vm_admin_username = "azureuser"
vm_admin_password = "P@ssw0rdBasicProd2026!"
vm_size           = "Standard_D2s_v5"

common_tags = {
  Environment = "prod"
  ManagedBy   = "Terraform"
  Project     = "Basic-Linux-VM-Bastion"
}

resource_groups = {
  "compute" = {
    name     = "rg-prod-basic-vm-eastus2-01"
    location = "eastus2"
  }
}

vnets = {
  "vm-vnet" = {
    name                = "vnet-prod-basic-vm-01"
    location            = "eastus2"
    resource_group_name = "rg-prod-basic-vm-eastus2-01"
    address_space       = ["10.40.0.0/16"]
  }
}

subnets = {
  "bastion" = {
    name                = "AzureBastionSubnet"
    vnet_key            = "vm-vnet"
    resource_group_name = "rg-prod-basic-vm-eastus2-01"
    prefix              = "10.40.1.0/24"
  }
  "workload" = {
    name                = "snet-prod-workload-01"
    vnet_key            = "vm-vnet"
    resource_group_name = "rg-prod-basic-vm-eastus2-01"
    prefix              = "10.40.2.0/24"
  }
}
