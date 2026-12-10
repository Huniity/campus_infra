

variable "name" {
  description = "Azure Cosmos DB account name."
  type        = string
}

variable "location" {
  description = "Azure location where the Cosmos DB account will be created."
  type        = string
  default     = "francecentral"
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the Cosmos DB account."
  type        = string
}

variable "suffix" {
  description = "Suffix for the Cosmos DB account name."
  type        = string
  default     = "ad27"
}