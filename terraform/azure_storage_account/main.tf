

module "resource_group" {
  source      = "../azure_ressource_group"
  name        = "campus-loan-storage-account-rg"
  location    = var.location
  description = "Resource group for the storage account"
  environment = var.environment
}

resource "azurerm_storage_account" "this" {
  name                     = "campusloanstorageaccount"
  resource_group_name      = module.resource_group.name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  https_traffic_only_enabled      = true
  min_tls_version                 = "TLS1_2"
  allow_nested_items_to_be_public = false
}

resource "azurerm_storage_container" "tfstate" {
  name                  = "campus-loan-remote-tfstate"
  storage_account_id    = azurerm_storage_account.this.id
  container_access_type = "private"
}
