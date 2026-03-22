variable "service_bus_name" {
  description = "Name of the Service Bus namespace"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region where resources will be created"
  type        = string
}

variable "queues" {
  description = "Map of Service Bus queues to create"
  type = map(object({
    name                                    = string
    max_size_in_megabytes                   = optional(number, 1024)
    default_message_ttl                     = optional(string, "P14D")
    requires_session                        = optional(bool, false)
    dead_lettering_on_message_expiration    = optional(bool, true)
    max_delivery_count                      = optional(number, 10)
    lock_duration                           = optional(string, "PT5M")
    auto_delete_on_idle                     = optional(string, "P10675199DT2H48M5.4775807S")
    duplicate_detection_history_time_window = optional(string, "PT10M")
  }))
}

variable "sku" {
  description = "SKU for the Service Bus namespace"
  type        = string
  default     = "Standard"
}

variable "tags" {
  description = "Tags to be applied to the resources"
  type        = map(string)
  default     = {}
}

variable "application_name" {
  description = "Application name"
  type        = string
}

variable "entity" {
  description = "Entity tag value"
  type        = string
}

variable "department" {
  description = "Department tag value"
  type        = string
}

variable "audience" {
  description = "Audience tag value"
  type        = string
}

variable "technical_contact" {
  description = "Technical contact tag value"
  type        = string
}

variable "business_contact" {
  description = "Business contact tag value"
  type        = string
}

variable "environment" {
  description = "Environment tag value"
  type        = string
}

variable "create_sas_policy" {
  description = "Whether to create a SAS policy for sending messages"
  type        = bool
  default     = false
}

# ===================================================
# Private Networking Configuration
# ===================================================

variable "enable_private_endpoint" {
  description = "Enable private endpoint for secure network access"
  type        = bool
  default     = false
}

variable "private_endpoint_subnet_id" {
  description = "Subnet ID for private endpoint"
  type        = string
  default     = null
}

# ===================================================
# Advanced Messaging Configuration
# ===================================================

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

variable "duplicate_detection_history_time_window" {
  description = "Time window for duplicate detection in ISO 8601 format"
  type        = string
  default     = "PT10M"
}

# ===================================================
# Monitoring & Alerting Configuration
# ===================================================

variable "enable_monitoring" {
  description = "Enable monitoring for the Service Bus namespace"
  type        = bool
  default     = true
}

variable "monitoring_action_group_ids" {
  description = "List of action group IDs for monitoring alerts"
  type        = list(string)
  default     = []
}

# ===================================================
# Security Configuration
# ===================================================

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

variable "network_rules" {
  description = "Network rules configuration"
  type = object({
    default_action = string
    ip_rules = list(object({
      action   = string
      ip_range = string
    }))
    virtual_networks = list(object({
      action    = string
      subnet_id = string
    }))
  })
  default = null
}

# ===================================================
# Governance Tags
# ===================================================

# Note: Governance tag variables are already declared above
# application_name, entity, department, audience, technical_contact, business_contact, environment 