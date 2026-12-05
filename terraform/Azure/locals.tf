
locals {
  resource_group_name  = "rg-${var.workload}-${var.environment}"
  storage_account_name = "st${var.workload}${var.environment}thi"

}

