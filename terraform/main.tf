module "Azure" {
  source      = "./Azure"
  workload    = var.workload
  environment = var.environment
  location    = var.location
  vnet_cidr   = var.vnet_cidr
}


module "databricks" {
  source      = "./databricks"
  workload    = var.workload
  environment = var.environment
  location    = var.location


  resource_group_name                 = module.azure.resource_group_name
  vnet_id                             = module.azure.vnet_id
  host_subnet_name                    = module.azure.host_subnet_name
  container_subnet_name               = module.azure.container_subnet_name
  host_subnet_nsg_association_id      = module.azure.host_subnet_nsg_association_id
  container_subnet_nsg_association_id = module.azure.container_subnet_nsg_association_id
}
