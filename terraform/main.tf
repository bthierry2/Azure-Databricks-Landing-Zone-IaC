module "Azure" {
  source      = "./Azure"
  workload    = var.workload
  environment = var.environment
  location    = var.location
}
