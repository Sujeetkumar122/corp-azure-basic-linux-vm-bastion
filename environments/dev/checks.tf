check "environment_name_validation" {
  assert {
    condition     = contains(["dev", "stage", "prod"], var.environment)
    error_message = "Variable 'environment' must be dev, stage, or prod."
  }
}

check "bastion_subnet_check" {
  assert {
    condition     = contains([for k, s in var.subnets : s.name], "AzureBastionSubnet")
    error_message = "Subnets must include 'AzureBastionSubnet'."
  }
}
