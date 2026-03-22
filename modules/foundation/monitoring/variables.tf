variable "log_analytics_workspaces" {
  description = "Map of Log Analytics workspaces to create"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    sku                 = optional(string, "PerGB2018")
    retention_in_days   = optional(number, 30)
    tags                = optional(map(string), {})
  }))
  default = {}
}

variable "application_insights" {
  description = "Map of Application Insights instances to create"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    workspace_id        = optional(string)
    workspace_key       = optional(string)
    application_type    = optional(string, "web")
    tags                = optional(map(string), {})
  }))
  default = {}
}

variable "metric_alerts" {
  description = "Map of metric alerts to create"
  type = map(object({
    name                = string
    resource_group_name = string
    scopes              = list(string)
    description         = optional(string)
    severity            = optional(number, 3)
    frequency           = optional(string, "PT1M")
    window_size         = optional(string, "PT5M")
    criteria = object({
      metric_namespace = string
      metric_name      = string
      aggregation      = string
      operator         = string
      threshold        = number
    })
    actions = optional(list(object({
      action_group_id = string
    })), [])
    tags = optional(map(string), {})
  }))
  default = {}
}

variable "action_groups" {
  description = "Map of action groups to create"
  type = map(object({
    name                = string
    resource_group_name = string
    short_name          = string
    email_receivers = optional(list(object({
      name          = string
      email_address = string
    })), [])
    webhook_receivers = optional(list(object({
      name        = string
      service_uri = string
    })), [])
    tags = optional(map(string), {})
  }))
  default = {}
}

variable "enable_monitoring" {
  description = "Enable monitoring and alerting"
  type        = bool
  default     = true
}

variable "default_retention_days" {
  description = "Default retention days for Log Analytics workspace"
  type        = number
  default     = 30
}

# Auto-monitoring variables
variable "enable_auto_monitoring" {
  description = "Enable automatic monitoring setup for compute resources"
  type        = bool
  default     = false
}

variable "create_auto_workspace" {
  description = "Create an auto Log Analytics workspace (only set to true if no global workspace is provided)"
  type        = bool
  default     = false
}

variable "environment" {
  description = "Environment name (used for auto-generated resource names)"
  type        = string
  default     = "dev"
}

variable "location" {
  description = "Azure region for auto-created monitoring resources"
  type        = string
  default     = null
}

variable "resource_group_name" {
  description = "Resource group name for auto-created monitoring resources"
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags to be applied to the resources"
  type        = map(string)
  default     = {}
}

# Auto Log Analytics Workspace
variable "auto_workspace_name" {
  description = "Name for auto-created Log Analytics workspace (defaults to {environment}-log-analytics)"
  type        = string
  default     = null
}

variable "auto_workspace_sku" {
  description = "SKU for auto-created Log Analytics workspace"
  type        = string
  default     = "PerGB2018"
}

variable "auto_retention_days" {
  description = "Retention days for auto-created Log Analytics workspace"
  type        = number
  default     = 30
}

# Auto Application Insights
variable "create_function_insights" {
  description = "Create Application Insights for Function Apps"
  type        = bool
  default     = false
}

variable "create_web_insights" {
  description = "Create Application Insights for Web Apps/Container Apps"
  type        = bool
  default     = false
}

variable "function_insights_name" {
  description = "Name for Function App Application Insights (defaults to {environment}-func-insights)"
  type        = string
  default     = null
}

variable "web_insights_name" {
  description = "Name for Web App Application Insights (defaults to {environment}-web-insights)"
  type        = string
  default     = null
}

# Diagnostic settings
# NOTE: Diagnostic settings removed due to dependency issues with resource attributes
# that cannot be determined until apply. Consider configuring diagnostics manually.

# Auto alerting
variable "enable_auto_alerts" {
  description = "Enable automatic alerting for common metrics"
  type        = bool
  default     = false
}

variable "function_error_threshold" {
  description = "Threshold for function app error count alerts"
  type        = number
  default     = 10
}

variable "function_response_time_threshold" {
  description = "Threshold for function app response time alerts (in milliseconds)"
  type        = number
  default     = 5000
}

variable "auto_alert_action_group_ids" {
  description = "List of action group IDs for auto-generated alerts"
  type        = list(string)
  default     = []
}

variable "log_analytics_workspace_id" {
  description = "If set, use this Log Analytics Workspace ID instead of creating a new one."
  type        = string
  default     = null
}

# Organizational tag variables
variable "application_name" {
  description = "Application name for resource tagging"
  type        = string
  default     = null
}

variable "entity" {
  description = "Entity name for resource tagging"
  type        = string
  default     = null
}

variable "department" {
  description = "Department name for resource tagging"
  type        = string
  default     = null
}

variable "audience" {
  description = "Audience name for resource tagging"
  type        = string
  default     = null
}

variable "technical_contact" {
  description = "Technical contact name for resource tagging"
  type        = string
  default     = null
}

variable "business_contact" {
  description = "Business contact name for resource tagging"
  type        = string
  default     = null
} 