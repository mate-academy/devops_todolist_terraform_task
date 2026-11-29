terraform {
  backend "azurerm" {
    use_cli              = true
    use_azuread_auth     = true
    resource_group_name  = "terraform-backend-rg"
    storage_account_name = "todotfstate2026"
    container_name       = "tfstate"
    key                  = "todolist.tfstate"
  }
}
