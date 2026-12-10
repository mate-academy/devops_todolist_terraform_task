variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "vm_name" {
  description = "Virtual machine name"
  type        = string
}

variable "vm_size" {
  description = "Virtual machine size"
  type        = string
}

variable "admin_username" {
  description = "Admin username on the VM"
  type        = string
  default     = "azureuser"
}

variable "ssh_key_public" {
  description = "Public SSH key content"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for the network interface"
  type        = string
}

variable "public_ip_id" {
  description = "Public IP resource ID"
  type        = string
}

variable "install_script_url" {
  description = "Raw URL of install-app.sh used by the CustomScript extension"
  type        = string
}