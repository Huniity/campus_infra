

module "resource_group" {
  source = "../../azure_ressource_group"

  name        = "campus-loans-tests-rg"
  location    = var.location
  environment = "tests"
  description = "Resource group for tests environment"
}


module "cosmos_db" {
  source = "../../azure_cosmos_db"

  name                = "campus-tests-cosmos-db"
  location            = var.cosmos_db_location
  resource_group_name = module.resource_group.name
}


module "function_storage" {
  source = "../../azure_function_storage"

  name                = "campusloanstests"
  resource_group_name = module.resource_group.name
  location            = var.location
}


module "device_function_app" {
  source = "../../azure_function_app"

  name                = "campus-tests-device-func"
  resource_group_name = module.resource_group.name
  location            = var.location

  storage_account_name      = module.function_storage.name
  deployment_container_name = "device-service-deployment"

  python_version = "3.15"


  app_settings = {
    COSMOS_ENDPOINT = module.cosmos_db.endpoint
    COSMOS_KEY      = module.cosmos_db.primary_key
    COSMOS_DATABASE = "CampusLoanAppDeviceDB"
    AUTH0_DOMAIN    = "dev-6jn77sh2mrm2t2mh.us.auth0.com"
    AUTH0_AUDIENCE  = "https://api.campus-loans.local"
  }

}

module "event_grid" {
  source = "../../azure_event_grid"

  name                = "campus-loans-tests-events"
  location            = var.location
  resource_group_name = module.resource_group.name
}


module "static_app" {
  source = "../../azure_storage_static_web_app"

  storage_account_id = module.function_storage.id
}
