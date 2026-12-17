

resource "azurerm_storage_account_static_website" "web" {
  storage_account_id = var.storage_account_id

  index_document     = "index.html"
  error_404_document = "index.html"
}