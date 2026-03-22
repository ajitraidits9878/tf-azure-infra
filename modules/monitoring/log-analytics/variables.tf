# Log Analytics Module Variables

variable "name" {
  description = "The name of the Log Analytics workspace"
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group where the Log Analytics workspace will be created"
  type        = string
}

variable "location" {
  description = "The Azure region where the Log Analytics workspace will be created"
  type        = string
}

variable "sku" {
  description = "The SKU of the Log Analytics workspace"
  type        = string
  default     = "PerGB2018"
  
  validation {
    condition     = contains(["Free", "PerNode", "Premium", "Standard", "Standalone", "Unlimited", "CapacityReservation", "PerGB2018"], var.sku)
    error_message = "The SKU must be one of: Free, PerNode, Premium, Standard, Standalone, Unlimited, CapacityReservation, PerGB2018."
  }
}

variable "retention_in_days" {
  description = "The workspace data retention in days"
  type        = number
  default     = 30
  
  validation {
    condition     = var.retention_in_days >= 30 && var.retention_in_days <= 730
    error_message = "Retention in days must be between 30 and 730."
  }
}

variable "entity" {
  description = "The entity tag value for the Log Analytics workspace"
  type        = string
}

variable "department" {
  description = "The department tag value for the Log Analytics workspace"
  type        = string
}

variable "audience" {
  description = "The audience tag value for the Log Analytics workspace"
  type        = string
}

variable "technical_contact" {
  description = "The technical contact tag value for the Log Analytics workspace"
  type        = string
}

variable "business_contact" {
  description = "The business contact tag value for the Log Analytics workspace"
  type        = string
}

variable "tags" {
  description = "Additional tags to merge with the governance tags"
  type        = map(string)
  default     = {}
} 