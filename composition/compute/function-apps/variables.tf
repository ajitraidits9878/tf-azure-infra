# Function Apps Sub-Composition Variables

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "location" {
  description = "Azure region for resources"
  type        = string
}

variable "environment" {
  description = "Environment name"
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

variable "technical_contact" {
  description = "Technical contact for governance"
  type        = string
}

variable "business_contact" {
  description = "Business contact for governance"
  type        = string
}

variable "service_bus_listen_connection_string" {
  description = "Service Bus listen connection string"
  type        = string
  sensitive   = true
}

variable "service_bus_connection_name" {
  description = "Service Bus connection name"
  type        = string
}

variable "service_bus_namespace_id" {
  description = "Service Bus namespace ID"
  type        = string
}

variable "container_registry_id" {
  description = "Container registry ID for role assignments"
  type        = string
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

variable "application_insights_key" {
  description = "Application Insights instrumentation key"
  type        = string
  default     = null
}

variable "test_queue_trigger_storage" {
  description = "Storage account information for test queue trigger function"
  type = object({
    name               = string
    primary_access_key = string
    connection_string  = string
    storage_account_id = string
  })
  sensitive = true
}

variable "azure_test_storage" {
  description = "Storage account information for azure test function"
  type = object({
    name               = string
    primary_access_key = string
    connection_string  = string
    storage_account_id = string
  })
  sensitive = true
}

variable "test_queue_trigger_function_env_vars" {
  description = "Environment variables for the test queue trigger function app, set by GitHub Actions"
  type        = map(string)
  default     = {}
}

variable "log_analytics_workspace_id" {
  description = "The ID of the global Log Analytics Workspace to use for all function apps."
  type        = string
  default     = null
}

variable "tags" {
  description = "Additional tags to merge with the governance tags"
  type        = map(string)
  default     = {}
} 