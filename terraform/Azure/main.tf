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
