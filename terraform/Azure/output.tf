output "resource_group_name" { value = module.resource_groups.name }
output "vnet_id" { value = module.network.vnet_id }
output "host_subnet_name" { value = module.network.host_subnet_name }
output "container_subnet_name" { value = module.network.container_subnet_name }
output "host_subnet_nsg_association_id" { value = module.network.host_subnet_nsg_association_id }
output "container_subnet_nsg_association_id" { value = module.network.container_subnet_nsg_association_id }
