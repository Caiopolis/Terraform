
output "subnet_id" {
  description = "id da Subnet"
  value       = azurerm_subnet.subnet.id
}

output "security_group_id" {
  description = "id da Network Security Group criada na Azure"
  value       = azurerm_network_security_group.vnet-security.id
}