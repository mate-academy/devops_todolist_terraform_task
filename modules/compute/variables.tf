variable "virtual_machine_name" {
  description = "The name of the virtual machine."
  type        = string
  default     = "example-vm"

}

variable "virtual_machine_size" {
  description = "The size of the virtual machine."
  type        = string
  default     = "example-size"
}

variable "virtual_machine_admin_username" {
  description = "The admin username for the virtual machine."
  type        = string
  default     = "example-username"
}

variable "resource_group_name" {
  type = string
}

variable "resource_group_location" {
  type = string
}

variable "subnet_id" {
  description = "The ID of the subnet for the network interface."
  type        = string
}

variable "public_ip_id" {
  description = "The ID of the public IP address for the network interface."
  type        = string
}

variable "ssh_key_public" {
  description = "The content of the SSH public key."
  type        = string
}
