output "storage_account_name" {
  description = "Storage account name"
  value       = azurerm_storage_account.this.name
}

output "container_name" {
  description = "Storage container name"
  value       = azurerm_storage_container.task_artifacts.name
}