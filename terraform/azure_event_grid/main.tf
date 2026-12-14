

resource "azurerm_eventgrid_topic" "this" {
  name                = "${var.name}-${var.suffix}"
  location            = var.location
  resource_group_name = var.resource_group_name

}
