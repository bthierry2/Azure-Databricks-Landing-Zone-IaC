module "Azure" {
  source      = "./Azure"
  workload    = var.workload
  environment = var.environment
  location    = var.location
  vnet_cidr   = var.vnet_cidr
}
