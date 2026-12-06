locals {
  workspace_name              = "dbw-${var.workload}-${var.environment}"
  managed_resource_group_name = "rg-${var.workload}-${var.environment}-managed"
}
