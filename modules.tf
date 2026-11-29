module "network" {
  source = "./modules/network"

  resource_group_name         = azurerm_resource_group.example.name
  location                    = azurerm_resource_group.example.location
  virtual_network_name        = var.virtual_network_name
  network_security_group_name = var.network_security_group_name
  vnet_address_prefix         = var.vnet_address_prefix
  subnet_name                 = var.subnet_name
  subnet_address_prefix       = var.subnet_address_prefix
  dns_label                   = var.dns_label
  public_ip_address_name      = var.public_ip_address_name
}

module "compute" {
  source = "./modules/compute"

  network_interface_name = "${var.vm_name}-nic"
  resource_group_name    = azurerm_resource_group.example.name
  location               = azurerm_resource_group.example.location
  subnet_id              = module.network.subnet_id
  public_ip_id           = module.network.public_ip_id
  ssh_key_public         = var.ssh_key_public
  vm_name                = var.vm_name
  vm_size                = var.vm_size
}

module "storage" {
  source = "./modules/storage"

  storage_account_name = var.storage_account_name
  resource_group_name  = azurerm_resource_group.example.name
  location             = azurerm_resource_group.example.location
  container_name       = var.storage_container_name
}