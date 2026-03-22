# Container Apps Environment Module Variables

variable "name" {
  description = "The name of the Container Apps Environment"
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group where the Container Apps Environment will be created"
  type        = string
}

variable "location" {
  description = "The Azure region where the Container Apps Environment will be created"
  type        = string
}

variable "log_analytics_workspace_id" {
  description = "The ID of the Log Analytics workspace to use for the Container Apps Environment"
  type        = string
}

variable "application_name" {
  description = "The application name tag value for the Container Apps Environment"
  type        = string
}

variable "environment" {
  description = "The environment tag value for the Container Apps Environment"
  type        = string
}

variable "entity" {
  description = "The entity tag value for the Container Apps Environment"
  type        = string
}

variable "department" {
  description = "The department tag value for the Container Apps Environment"
  type        = string
}

variable "audience" {
  description = "The audience tag value for the Container Apps Environment"
  type        = string
}

variable "technical_contact" {
  description = "The technical contact tag value for the Container Apps Environment"
  type        = string
}

variable "business_contact" {
  description = "The business contact tag value for the Container Apps Environment"
  type        = string
}

variable "tags" {
  description = "Additional tags to merge with the governance tags"
  type        = map(string)
  default     = {}
} 