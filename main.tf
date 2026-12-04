terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "3.105.0"
    }
  }
}

provider "azurerm" {
  features {}

}

resource "azurerm_resource_group" "rg" {
  name     = "mate-azure-task-12"
  location = "East US"
}

module "todoapp_webserver_network" {
  source = "./modules/network"

  resource_group_name     = azurerm_resource_group.rg.name
  resource_group_location = azurerm_resource_group.rg.location

  network_security_group_name = "defaultnsg"

  virtual_network_name    = "vnet"
  virtual_network_address = "10.0.0.0/16"

  virtual_machine_subnet_name = "default"
  subnet_address              = "10.0.0.0/24"

  virtual_machine_network_interface = "matebox-nic"

  virtual_machine_ip_address = "linuxboxpip"
  dns_label                  = "matetask"

}

module "todoapp_webserver_compute" {
  source = "./modules/compute"

  resource_group_name     = azurerm_resource_group.rg.name
  resource_group_location = azurerm_resource_group.rg.location

  virtual_machine_name           = "matebox"
  virtual_machine_size           = "Standard_E2_v4"
  virtual_machine_admin_username = "mateadmin"

  subnet_id      = module.todoapp_webserver_network.subnet_id
  public_ip_id   = module.todoapp_webserver_network.public_ip_id
  ssh_key_public = var.ssh_key_public
}

module "todoapp_webserver_storage" {
  source = "./modules/storage"

  resource_group_name     = azurerm_resource_group.rg.name
  resource_group_location = azurerm_resource_group.rg.location
  storage_account_name    = "task12artifacts01"
}