# Container Apps Sub-Composition Variables

variable "application_name" {
  description = "Application name"
  type        = string
}

variable "environment" {
  description = "Environment name"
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

variable "entity" {
  description = "Entity name"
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

variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "key_vault_id" {
  description = "Key Vault ID for role assignments"
  type        = string
}



variable "log_analytics_workspace_id" {
  description = "The ID of the global Log Analytics Workspace to use for all container apps."
  type        = string
  default     = null
}

variable "container_registry_login_server" {
  description = "Container registry login server (optional - leave null/empty to bypass registry attachment)"
  type        = string
  default     = null
}

variable "container_registry_id" {
  description = "Container registry ID for role assignments (optional)"
  type        = string
  default     = null
}

variable "enable_auto_monitoring" {
  description = "Enable auto monitoring"
  type        = bool
  default     = true
}

variable "enable_monitoring_alerts" {
  description = "Enable monitoring alerts"
  type        = bool
  default     = false
}

variable "monitoring_action_group_ids" {
  description = "Monitoring action group IDs"
  type        = list(string)
  default     = []
}

variable "environment_variables" {
  description = "Environment variables for container apps"
  type        = map(string)
  default     = {}
}

variable "queue_wrapper_environment_variables" {
  description = "Environment variables specific to the queue wrapper API"
  type        = map(string)
  default     = {}
}

variable "queue_wrapper_api_image" {
  description = "Container image for the queue wrapper API (defaults to public placeholder if not provided)"
  type        = string
  default     = "mcr.microsoft.com/azuredocs/containerapps-helloworld:latest"
}


# ===================================================
# Enhanced Configuration Variables
# ===================================================

variable "enable_monitoring" {
  description = "Enable monitoring integration for container apps"
  type        = bool
  default     = true
}

variable "enable_logging" {
  description = "Enable logging for container apps"
  type        = bool
  default     = true
}

variable "enable_metrics" {
  description = "Enable metrics collection for container apps"
  type        = bool
  default     = true
}

variable "enable_security_scanning" {
  description = "Enable security scanning for container apps"
  type        = bool
  default     = true
}

variable "enable_vulnerability_assessment" {
  description = "Enable vulnerability assessment for container apps"
  type        = bool
  default     = true
}

variable "enable_auto_scaling" {
  description = "Enable automatic scaling for container apps"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Additional tags to merge with the governance tags"
  type        = map(string)
  default     = {}
} 