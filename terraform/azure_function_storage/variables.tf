

variable "name" {
  description = "The Azure Storage Account name."
  type        = string
}

variable "resource_group_name" {
  description = "The Resource Group name where to create the Azure Storage Account."
  type        = string
}

variable "location" {
  description = "The Azure location for the Azure Storage Account."
  type        = string
  default     = "francencentral"
}

variable "suffix" {
  description = "Suffix for the Azure Storage Account name."
  type        = string
  default     = "ad27"
}