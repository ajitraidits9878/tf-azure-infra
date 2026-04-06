# Monitoring Composition Variables

variable "application_name" {
  description = "Application name"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "location" {
  description = "Azure region for resources"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "entity" {
  description = "Entity name"
  type        = string
}

variable "department" {
  description = "Department name"
  type        = string
}

variable "audience" {
  description = "Audience name"
  type        = string
}

variable "technical_contact" {
  description = "Technical contact name"
  type        = string
}

variable "business_contact" {
  description = "Business contact name"
  type        = string
}

variable "enable_auto_alerts" {
  description = "Enable automatic alerting for common metrics"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Additional tags to merge with the governance tags"
  type        = map(string)
  default     = {}
} 