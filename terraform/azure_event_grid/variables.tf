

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

variable "suffix" {
  type        = string
  description = "The suffix for the Event Grid topic"
  default     = "ad27"
}