

# https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/log_analytics_workspace
resource "azurerm_log_analytics_workspace" "this" {
  name                = "${var.name}-log-${var.suffix}"
  resource_group_name = var.resource_group_name
  location            = var.location
  
  sku                 = "PerGB2018"
  retention_in_days      = 30
}

resource "azurerm_application_insights" "this" {
  name                = "${var.name}-appi-${var.suffix}"
  resource_group_name = var.resource_group_name
  location            = var.location
  application_type    = "web"
  workspace_id        = azurerm_log_analytics_workspace.this.id
}