

variable "name" {
  description = "The Name for the resources"
  type        = string
}

variable "location" {
  description = "The Azure region where to create the resources"
  type        = string
  default    = "francencentral"
}

variable "resource_group_name" {
  description = "The Resource Group name"
  type        = string
}

variable "suffix" {
  description = "The suffix for the resources"
  type        = string
  default     = "ad27"
}
