module "Azure" {
  source      = "./Azure"
  workload    = var.workload
  environment = var.environment
  location    = var.location
  vnet_cidr   = var.vnet_cidr
}


module "Databricks" {
  source      = "./Databricks"
  workload    = var.workload
  environment = var.environment
  location    = var.location


  resource_group_name                 = module.Azure.resource_group_name
  vnet_id                             = module.Azure.vnet_id
  host_subnet_name                    = module.Azure.host_subnet_name
  container_subnet_name               = module.Azure.container_subnet_name
  host_subnet_nsg_association_id      = module.Azure.host_subnet_nsg_association_id
  container_subnet_nsg_association_id = module.Azure.container_subnet_nsg_association_id
}
