environment       = "dev"
location          = "eastus2"
vm_admin_username = "azureuser"
vm_admin_password = "P@ssw0rdBasicDev2026!"
vm_size           = "Standard_B2s"

common_tags = {
  Environment = "dev"
  ManagedBy   = "Terraform"
  Project     = "Basic-Linux-VM-Bastion"
}

resource_groups = {
  "compute" = {
    name     = "rg-dev-basic-vm-eastus2-01"
    location = "eastus2"
  }
}

vnets = {
  "vm-vnet" = {
    name                = "vnet-dev-basic-vm-01"
    location            = "eastus2"
    resource_group_name = "rg-dev-basic-vm-eastus2-01"
    address_space       = ["10.30.0.0/16"]
  }
}

subnets = {
  "bastion" = {
    name                = "AzureBastionSubnet"
    vnet_key            = "vm-vnet"
    resource_group_name = "rg-dev-basic-vm-eastus2-01"
    prefix              = "10.30.1.0/24"
  }
  "workload" = {
    name                = "snet-dev-workload-01"
    vnet_key            = "vm-vnet"
    resource_group_name = "rg-dev-basic-vm-eastus2-01"
    prefix              = "10.30.2.0/24"
  }
}
