

variable "name" {
  type        = string
  description = "The Function App name"
}

variable "resource_group_name" {
  type        = string
  description = "The Resource Group name"
}

variable "location" {
  type        = string
  description = "The Azure region"
}

variable "storage_account_name" {
  type        = string
  description = "Function Storage Account name"
}

variable "deployment_container_name" {
  type        = string
  description = "Blob container for deployment packages"
}

variable "python_version" {
  type    = string
  default = "3.15"
}

variable "suffix" {
  type    = string
  default = "ad27"
}

variable "app_insights_connection_string" {
  type      = string
  default   = null
  sensitive = true
}

variable "app_settings" {
  description = "Environment variables for the Function App"
  type        = map(string)
  default     = {}
  sensitive   = true
}