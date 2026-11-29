variable "resource_group_name" {
  type        = string
  description = "Name of the Resource Group"
}

variable "location" {
  type        = string
  description = "Location of the Resource Group"
}

variable "vm_name" {
  type        = string
  description = "Name of the Virtual Machine"
}

variable "ssh_key_public" {
  type        = string
  description = "SSH_Key"
}

variable "storage_account_name" {
  type        = string
  description = "Name of the Storage Account"
}

variable "storage_container_name" {
  type        = string
  description = "Name of the Storage Container"
}

variable "virtual_network_name" {
  type        = string
  description = "Name of the Virtual Network"
}

variable "vnet_address_prefix" {
  type        = string
  description = "Address prefix of the Virtual Network"
}

variable "subnet_name" {
  type        = string
  description = "Name of the Subnet"
}

variable "subnet_address_prefix" {
  type        = string
  description = "Address prefix of the Subnet"
}

variable "network_security_group_name" {
  type        = string
  description = "Name of the Network Security Group"
}

variable "public_ip_address_name" {
  type        = string
  description = "Name of the Public IP Address"
}

variable "dns_label" {
  type        = string
  description = "DNS label of the Public IP Address"
}

variable "vm_size" {
  type        = string
  description = "Size of the Virtual Machine"
}