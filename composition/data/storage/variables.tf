# Storage Sub-Composition Variables

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region for resources"
  type        = string
}

variable "entity" {
  description = "Entity name for governance"
  type        = string
}

variable "department" {
  description = "Department name for governance"
  type        = string
}

variable "audience" {
  description = "Audience for governance"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "technical_contact" {
  description = "Technical contact for governance"
  type        = string
}

variable "business_contact" {
  description = "Business contact for governance"
  type        = string
}

# ===================================================
# Enhanced Configuration Variables
# ===================================================

variable "enable_private_endpoint" {
  description = "Enable private endpoint for secure network access"
  type        = bool
  default     = false
}

variable "enable_advanced_threat_protection" {
  description = "Enable advanced threat protection for the storage account"
  type        = bool
  default     = true
}

variable "enable_point_in_time_restore" {
  description = "Enable point-in-time restore for the storage account"
  type        = bool
  default     = false
}

variable "enable_immutable_storage" {
  description = "Enable immutable storage for compliance requirements"
  type        = bool
  default     = false
}

variable "enable_hierarchical_namespace" {
  description = "Enable hierarchical namespace for the storage account"
  type        = bool
  default     = false
}

variable "enable_large_file_shares" {
  description = "Enable large file shares for the storage account"
  type        = bool
  default     = false
}

variable "enable_monitoring" {
  description = "Enable monitoring for the storage account"
  type        = bool
  default     = true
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