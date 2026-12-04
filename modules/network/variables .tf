variable "virtual_network_name" {
  description = "The name of the virtual network."
  type        = string
  default     = "example-network"
}

variable "virtual_machine_subnet_name" {
  description = "The subnet ID for the virtual machine."
  type        = string
  default     = "example-subnet-id"
}

variable "virtual_machine_network_interface" {
  description = "The network interface for the virtual machine."
  type        = string
  default     = "example-nic"
}

variable "virtual_machine_ip_address" {
  description = "The IP address for the virtual machine."
  type        = string
  default     = "example-ip-address"
}

variable "virtual_network_address" {
  description = "The address space for the virtual network."
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_address" {
  description = "The address prefix for the subnet."
  type        = string
  default     = "10.0.2.0/24"
}

variable "network_security_group_name" {
  description = "The name of the network security group."
  type        = string
  default     = "example-nsg"
}

variable "resource_group_name" {
  type = string
}

variable "resource_group_location" {
  type = string
}

variable "dns_label" {
  type = string
}

