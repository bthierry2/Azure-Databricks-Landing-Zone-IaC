module "resource-groups" {

  source              = "./modules/resource-groups"
  resource_group_name = local.resource_group_name
  location            = var.location
}




module "storage-account" {
  source               = "./modules/storage-account"
  storage_account_name = local.storage_account_name
  resource_group_name  = module.resource-group.name
  location             = module.resource-group.location
}
