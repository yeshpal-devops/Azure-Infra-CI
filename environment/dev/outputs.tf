output "resource_group_name" {
  value = module.rg.name
}

output "virtual_network_id" {
  value = module.vnet.vnet_id
}

output "workload_subnet_id" {
  value = module.vnet.subnet_id
}
