# Corporate Azure Basic Linux VM & Azure Bastion Foundation

## Overview
Foundational modular Terraform repository provisioning **Ubuntu Linux Virtual Machines** (with private NICs and Managed Identity) alongside **Azure Bastion** for secure SSH access without exposing VMs to the public internet.

## Directory Structure
Zero loose `.tf` files in root.
```text
corp-azure-basic-linux-vm-bastion/
├── .gitignore
├── .tflint.hcl
├── README.md
├── environments/
│   ├── dev/
│   └── prod/
└── modules/
    ├── azurerm_resource_group/
    ├── azurerm_virtual_network/
    ├── azurerm_bastion/
    └── azurerm_linux_virtual_machine/
```

## Quick Start
```bash
cd environments/dev
terraform init
terraform plan -out=dev.tfplan
terraform apply dev.tfplan
```
