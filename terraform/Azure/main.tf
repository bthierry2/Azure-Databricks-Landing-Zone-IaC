module "resource_groups" {

  source              = "./modules/resource_groups"
  resource_group_name = local.resource_group_name
  location            = var.location
}


module "storage_account" {
  source               = "./modules/storage_account"
  storage_account_name = local.storage_account_name
  resource_group_name  = module.resource_groups.name
  location             = module.resource_groups.location
}

module "network" {
  source                = "./modules/network"
  vnet_name             = local.vnet_name
  nsg_name              = local.nsg_name
  host_subnet_name      = local.host_subnet_name
  container_subnet_name = local.container_subnet_name
  location              = var.location
  resource_group_name   = module.resource_groups.name
  vnet_cidr             = var.vnet_cidr
}
