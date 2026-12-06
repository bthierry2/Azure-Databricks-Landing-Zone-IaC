
variable "workload" { type = string }
variable "environment" { type = string }
variable "location" { type = string }


variable "resource_group_name" { type = string }
variable "vnet_id" { type = string }
variable "host_subnet_name" { type = string }
variable "container_subnet_name" { type = string }
variable "host_subnet_nsg_association_id" { type = string }
variable "container_subnet_nsg_association_id" { type = string }
