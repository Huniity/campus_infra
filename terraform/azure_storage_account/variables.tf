

variable "location" {
  description = "Azure deployment location."
  type        = string
  default     = "francencentral"
}

variable "subscription_id" {
  description = "Azure subscription ID."
  type        = string
}

variable "tenant_id" {
  description = "Azure tenant ID."
  type        = string
}

variable "environment" {
  description = "Environment tag for the standalone storage infrastructure."
  type        = string
  default     = "shared"
}