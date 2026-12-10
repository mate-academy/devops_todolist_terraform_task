output "public_ip_fqdn" {
  description = "FQDN of the VM public IP"
  value       = module.network.fqdn
}

output "storage_account_name" {
  description = "Storage account name"
  value       = module.storage.storage_account_name
}

output "vm_id" {
  description = "Virtual machine ID"
  value       = module.compute.vm_id
}