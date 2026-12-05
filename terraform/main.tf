module "azure" {
  source      = "terraform/Azure"
  workload    = var.workload
  environment = var.environment
  location    = var.location
}
