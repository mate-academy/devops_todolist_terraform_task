variable "storage_account_name" {
  description = "The name of the storage account"
  type        = string
  default     = "examplestorageaccount"
}

variable "azurerm_storage_container" {
  description = "The name of the storage container"
  type        = string
  default     = "task-artifacts"
}

variable "resource_group_name" {
  type = string
}

variable "resource_group_location" {
  type = string
}
