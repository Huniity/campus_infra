

resource "azurerm_resource_group" "this" {
  name     = var.name
  location = var.location

  tags = {
    project     = "campus-device-loan-app"
    environment = var.environment
    description = var.description
    managed_by  = "terraform"
  }
}