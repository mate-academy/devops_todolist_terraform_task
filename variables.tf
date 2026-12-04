variable "resource_group_name" {
  description = "The name of the resource group"
  default     = "example-resources"
}

variable "resource_group_location" {
  description = "The location for all resources."
  default     = "example-location"
}

variable "ssh_key_public" {
  description = "Content of the SSH public key (ssh-rsa ...)."
  type        = string
}