

variable "location" {
  description = "Azure deployment location"
  type        = string
  default     = "francencentral"
}

variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "tenant_id" {
  description = "Azure tenant ID"
  type        = string
}


variable "cosmos_db_location" {
  description = "Azure Cosmos DB account location"
  type        = string
}

