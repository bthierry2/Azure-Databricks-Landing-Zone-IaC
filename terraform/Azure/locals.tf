
locals {
  resource_group_name   = "rg-${var.workload}-${var.environment}"
  storage_account_name  = "st${var.workload}${var.environment}thi"
  vnet_name             = "vnet-${var.workload}-${var.environment}"
  nsg_name              = "nsg-${var.workload}-${var.environment}"
  host_subnet_name      = "snet-${var.workload}-spoke-host-${var.environment}" # snet-azdbx-spoke-host-dev
  container_subnet_name = "snet-${var.workload}-spoke-container-${var.environment}"
}

