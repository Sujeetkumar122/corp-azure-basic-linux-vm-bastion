check "environment_name_validation" {
  assert {
    condition     = var.environment == "prod"
    error_message = "Production environment must be set to prod."
  }
}

check "bastion_subnet_check" {
  assert {
    condition     = contains([for k, s in var.subnets : s.name], "AzureBastionSubnet")
    error_message = "Subnets must include 'AzureBastionSubnet'."
  }
}
