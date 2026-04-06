# Service Bus Sub-Composition Variables

variable "application_name" {
  description = "Application name"
  type        = string
}

variable "environment" {
  description = "Environment name"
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

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region for resources"
  type        = string
}

variable "service_bus_sku" {
  description = "SKU for the Service Bus namespace"
  type        = string
  default     = "Standard"
  validation {
    condition     = contains(["Basic", "Standard", "Premium"], var.service_bus_sku)
    error_message = "Service Bus SKU must be Basic, Standard, or Premium."
  }
}

# ===================================================
# Enhanced Configuration Variables
# ===================================================

variable "enable_private_endpoint" {
  description = "Enable private endpoint for secure network access"
  type        = bool
  default     = false
}

variable "enable_partitioning" {
  description = "Enable partitioning for queues and topics"
  type        = bool
  default     = false
}

variable "enable_session_support" {
  description = "Enable session support for queues and topics"
  type        = bool
  default     = false
}

variable "enable_duplicate_detection" {
  description = "Enable duplicate detection for queues and topics"
  type        = bool
  default     = false
}

variable "enable_monitoring" {
  description = "Enable monitoring for the Service Bus namespace"
  type        = bool
  default     = true
}

variable "enable_managed_identity" {
  description = "Enable managed identity for the Service Bus namespace"
  type        = bool
  default     = true
}

variable "enable_shared_access_policies" {
  description = "Enable shared access policies for the Service Bus namespace"
  type        = bool
  default     = false
}

variable "enable_network_rules" {
  description = "Enable network rules for the Service Bus namespace"
  type        = bool
  default     = false
}

variable "monitoring_action_group_ids" {
  description = "List of action group IDs for monitoring alerts"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Additional tags to merge with the governance tags"
  type        = map(string)
  default     = {}
} 