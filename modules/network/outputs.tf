output "subnet_id" {
  description = "Subnet ID"
  value       = azurerm_subnet.this.id
}

output "public_ip_id" {
  description = "Public IP resource ID"
  value       = azurerm_public_ip.this.id
}

output "public_ip_name" {
  description = "Public IP resource name"
  value       = azurerm_public_ip.this.name
}

output "fqdn" {
  description = "FQDN of the public IP"
  value       = azurerm_public_ip.this.fqdn
}