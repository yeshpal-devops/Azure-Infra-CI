output "vnet_id" {
  value = azurerm_virtual_network.vnet.id
}

output "subnet_id" {
  value = azurerm_subnet.workload.id
}

output "subnet_default_outbound_access_enabled" {
  value = azurerm_subnet.workload.default_outbound_access_enabled
}

output "ingress_rule_count" {
  value = length(azurerm_network_security_group.workload.security_rule)
}
