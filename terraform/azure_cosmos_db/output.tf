

output "name" {
  description = "Created Azure Cosmos DB account name."
  value       = azurerm_cosmosdb_account.this.name
}

output "endpoint" {
  description = "Created Azure Cosmos DB account endpoint."
  value       = azurerm_cosmosdb_account.this.endpoint
}

output "id" {
  description = "Created Azure Cosmos DB account ID."
  value       = azurerm_cosmosdb_account.this.id
}

output "primary_key" {
  description = "Cosmos DB primary access key"
  value       = azurerm_cosmosdb_account.this.primary_key
  sensitive   = true
}