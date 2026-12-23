

data "azurerm_storage_account" "this" {
  name                = var.storage_account_name
  resource_group_name = var.resource_group_name
}

resource "azurerm_storage_container" "deployment" {
  name                  = var.deployment_container_name
  storage_account_id    = data.azurerm_storage_account.this.id
  container_access_type = "private"
}

resource "azurerm_service_plan" "this" {
  name                = "${var.name}-plan-${var.suffix}"
  resource_group_name = var.resource_group_name
  location            = var.location

  os_type  = "Linux"
  sku_name = "FC1"
}

resource "azurerm_function_app_flex_consumption" "this" {
  name                = "${var.name}-${var.suffix}"
  resource_group_name = var.resource_group_name
  location            = var.location
  service_plan_id     = azurerm_service_plan.this.id

  storage_container_type      = "blobContainer"
  storage_container_endpoint  = "${data.azurerm_storage_account.this.primary_blob_endpoint}${azurerm_storage_container.deployment.name}"
  storage_authentication_type = "StorageAccountConnectionString"
  storage_access_key          = data.azurerm_storage_account.this.primary_access_key

  runtime_name           = "python"
  runtime_version        = var.python_version
  instance_memory_in_mb  = 512
  maximum_instance_count = 40

  https_only = true


  app_settings = merge(
    var.app_settings,
    var.app_insights_connection_string == null ? {} : {
      APPLICATIONINSIGHTS_CONNECTION_STRING = var.app_insights_connection_string
    }
  )

  site_config {}
}
