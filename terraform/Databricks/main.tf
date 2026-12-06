module "workspace" {
  source                      = "./modules/workspace"
  workspace_name              = local.workspace_name
  managed_resource_group_name = local.managed_resource_group_name
  location                    = var.location
  resource_group_name         = var.resource_group_name

  vnet_id                             = var.vnet_id
  host_subnet_name                    = var.host_subnet_name
  container_subnet_name               = var.container_subnet_name
  host_subnet_nsg_association_id      = var.host_subnet_nsg_association_id
  container_subnet_nsg_association_id = var.container_subnet_nsg_association_id
}
