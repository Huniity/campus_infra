

output "name" {
  value = azurerm_function_app_flex_consumption.this.name
}

output "id" {
  value = azurerm_function_app_flex_consumption.this.id
}

output "service_plan_id" {
  value = azurerm_service_plan.this.id
}
