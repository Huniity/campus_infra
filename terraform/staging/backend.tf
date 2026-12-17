
# https://developer.hashicorp.com/terraform/language/backend/azurerm?
terraform {
  backend "azurerm" {
    resource_group_name  = "campus-loan-storage-account-rg"
    storage_account_name = "campusloanstorageaccount"
    container_name       = "campus-loan-remote-tfstate"
    key                  = "staging.terraform.tfstate"
  }
}