output "resource_group_name" { value = module.resource-group.name }
output "vnet_id" { value = module.vnet.vnet_id }
output "host_subnet_name" { value = module.vnet.host_subnet_name }
output "container_subnet_name" { value = module.vnet.container_subnet_name }
output "host_subnet_nsg_association_id" { value = module.vnet.host_subnet_nsg_association_id }
output "container_subnet_nsg_association_id" { value = module.vnet.container_subnet_nsg_association_id }
