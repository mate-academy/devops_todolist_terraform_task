output "subnet_id" {
  value = azurerm_subnet.example.id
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