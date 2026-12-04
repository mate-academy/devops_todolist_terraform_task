output "subnet_id" {
  value = azurerm_subnet.example.id
}

output "virtual_network_id" {
  value = azurerm_virtual_network.example.id
}

output "network_security_group_id" {
  value = azurerm_network_security_group.example.id
}

output "network_security_group_name" {
  value = azurerm_network_security_group.example.name
}

output "network_security_group_location" {
  value = azurerm_network_security_group.example.location
}

output "public_ip_id" {
  value = azurerm_public_ip.example.id
}

output "public_ip_address" {
  value = azurerm_public_ip.example.ip_address
}

output "fqdn" {
  value = azurerm_public_ip.example.fqdn
}