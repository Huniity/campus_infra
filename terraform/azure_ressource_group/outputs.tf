

output "name" {
  description = "Azure RG name."
  value       = azurerm_resource_group.this.name
}

output "id" {
  description = "Azure RG ID."
  value       = azurerm_resource_group.this.id
}

output "location" {
  description = "Azure RG location."
  value       = azurerm_resource_group.this.location
}