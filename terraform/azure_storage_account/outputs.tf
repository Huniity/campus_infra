

output "resource_group_name" {
  description = "Created Azure Resource Group name."
  value       = module.resource_group.name
}

output "resource_group_id" {
  description = "Created Azure Resource Group ID."
  value       = module.resource_group.id
}

output "storage_account_name" {
  description = "Created Azure Storage Account name."
  value       = azurerm_storage_account.this.name
}

output "storage_account_id" {
  description = "Created Azure Storage Account ID."
  value       = azurerm_storage_account.this.id
}
