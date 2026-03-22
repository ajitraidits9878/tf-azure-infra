variable "function_app_name" {
  description = "Base name of the Function App (suffix will be added for uniqueness)"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "storage_resource_group_name" {
  description = "Name of the resource group containing the storage account"
  type        = string
}

variable "location" {
  description = "Azure region where resources will be created"
  type        = string
}

variable "name_suffix_length" {
  description = "Length of random suffix for function app name uniqueness"
  type        = number
  default     = 8
}

variable "os_type" {
  description = "Operating system type for the function app"
  type        = string
  default     = "Linux"
  validation {
    condition     = var.os_type == "Linux"
    error_message = "OS type must be 'Linux'."
  }
}

variable "sku_name" {
  description = "SKU name for the service plan"
  type        = string
  default     = "Y1"
}

variable "runtime_stack" {
  description = "Runtime stack for the function app"
  type        = string
  default     = "python"
  validation {
    condition     = contains(["python", "node", "dotnet", "java", "powershell"], var.runtime_stack)
    error_message = "Runtime stack must be one of: python, node, dotnet, java, powershell."
  }
}

variable "runtime_version" {
  description = "Runtime version"
  type        = string
  default     = null
}

variable "python_version" {
  description = "Python version (if using Python runtime)"
  type        = string
  default     = "3.11"
}

variable "node_version" {
  description = "Node.js version (if using Node runtime)"
  type        = string
  default     = "18"
}

variable "dotnet_version" {
  description = ".NET version (if using .NET runtime)"
  type        = string
  default     = "6.0"
}

variable "java_version" {
  description = "Java version (if using Java runtime)"
  type        = string
  default     = "11"
}

variable "enable_managed_identity" {
  description = "Enable managed identity for the function app"
  type        = bool
  default     = true
}

variable "identity_ids" {
  description = "List of user-assigned managed identity IDs for the function app"
  type        = list(string)
  default     = []
}

variable "managed_identity_client_id" {
  description = "Client ID of the user-assigned managed identity for the function app"
  type        = string
  default     = null
}

variable "storage_account_name" {
  description = "Name of the storage account to use for the Function App"
  type        = string
}

variable "storage_account_access_key" {
  description = "Primary access key for the storage account (not needed when using managed identity)"
  type        = string
  sensitive   = true
  default     = null
}

variable "storage_account_connection_string" {
  description = "Primary connection string for the storage account (not needed when using managed identity)"
  type        = string
  sensitive   = true
  default     = null
}

variable "application_insights_key" {
  description = "Instrumentation key for Application Insights instance"
  type        = string
  default     = null
}

variable "application_insights_connection_string" {
  description = "Connection string for Application Insights instance"
  type        = string
  default     = null
}

variable "trigger_type" {
  description = "Type of function trigger"
  type        = string
  default     = "http"
  validation {
    condition     = contains(["servicebus_queue", "http", "timer", "blob", "cosmosdb", "eventhub"], var.trigger_type)
    error_message = "Trigger type must be one of: servicebus_queue, http, timer, blob, cosmosdb, eventhub."
  }
}

variable "service_bus_connection" {
  description = "Connection string for the Service Bus namespace (required for servicebus trigger)"
  type        = string
  sensitive   = true
  default     = null
}

variable "service_bus_connection_name" {
  description = "Name of the Service Bus connection string setting"
  type        = string
  default     = "ServiceBusConnection"
}

variable "queue_name" {
  description = "Name of the Service Bus queue to listen to (required for servicebus trigger)"
  type        = string
  default     = null
}

variable "timer_schedule" {
  description = "CRON expression for timer trigger"
  type        = string
  default     = null
}

variable "http_auth_level" {
  description = "Authorization level for HTTP trigger"
  type        = string
  default     = "function"
  validation {
    condition     = var.http_auth_level == null || var.http_auth_level == "function" || var.http_auth_level == "anonymous" || var.http_auth_level == "admin"
    error_message = "HTTP auth level must be one of: function, anonymous, admin."
  }
}

variable "run_from_package" {
  description = "Enable run from package deployment"
  type        = string
  default     = "1"
}

variable "enable_sync_update_site" {
  description = "Whether to enable sync update site for the function app"
  type        = string
  default     = "false"
}

variable "enable_oryx_build" {
  description = "Enable Oryx build during deployment"
  type        = string
  default     = "true"
}

variable "additional_app_settings" {
  description = "Additional app settings for the function app"
  type        = map(string)
  default     = {}
}



variable "connection_strings" {
  description = "Connection strings for the function app"
  type = list(object({
    name  = string
    value = string
    type  = string
  }))
  default   = []
  sensitive = true
}

# Site configuration
variable "use_32_bit_worker" {
  description = "Use 32-bit worker process"
  type        = bool
  default     = false
}

variable "ftps_state" {
  description = "FTPS state"
  type        = string
  default     = "Disabled"
  validation {
    condition     = contains(["AllAllowed", "FtpsOnly", "Disabled"], var.ftps_state)
    error_message = "FTPS state must be one of: AllAllowed, FtpsOnly, Disabled."
  }
}

variable "http2_enabled" {
  description = "Enable HTTP/2"
  type        = bool
  default     = false
}

variable "minimum_tls_version" {
  description = "Minimum TLS version"
  type        = string
  default     = "1.2"
}

variable "remote_debugging_enabled" {
  description = "Enable remote debugging"
  type        = bool
  default     = false
}

variable "remote_debugging_version" {
  description = "Remote debugging version"
  type        = string
  default     = "VS2022"
}

variable "cors_allowed_origins" {
  description = "CORS allowed origins"
  type        = list(string)
  default     = []
}

variable "cors_support_credentials" {
  description = "CORS support credentials"
  type        = bool
  default     = false
}

variable "ip_restrictions" {
  description = "IP restrictions for the function app"
  type = list(object({
    ip_address                = optional(string)
    service_tag               = optional(string)
    virtual_network_subnet_id = optional(string)
    name                      = string
    priority                  = number
    action                    = string
  }))
  default = []
}

# ===================================================
# Monitoring & Observability Configuration
# ===================================================

variable "enable_monitoring" {
  description = "Enable monitoring integration for the function app"
  type        = bool
  default     = true
}

variable "enable_logging" {
  description = "Enable logging for the function app"
  type        = bool
  default     = true
}

variable "enable_metrics" {
  description = "Enable metrics collection for the function app"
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

variable "enable_security_scanning" {
  description = "Enable security scanning for the function app"
  type        = bool
  default     = true  # Changed from false to true for security
}

variable "enable_vulnerability_assessment" {
  description = "Enable vulnerability assessment for the function app"
  type        = bool
  default     = true  # Changed from false to true for security
}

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
# Performance & Scaling Configuration
# ===================================================

variable "enable_auto_scaling" {
  description = "Enable automatic scaling for the function app"
  type        = bool
  default     = true
}

variable "enable_always_on" {
  description = "Enable always on for the function app (Premium plan only)"
  type        = bool
  default     = false
}

variable "enable_web_sockets" {
  description = "Enable web sockets for the function app"
  type        = bool
  default     = false
}

# ===================================================
# Backup & Recovery Configuration
# ===================================================

variable "enable_backup" {
  description = "Enable backup for the function app"
  type        = bool
  default     = false
}

variable "backup_retention_days" {
  description = "Backup retention period in days"
  type        = number
  default     = 7
}

# ===================================================
# Governance Tags
# ===================================================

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
  description = "The environment tag value for the function app"
  type        = string
}

variable "tags" {
  description = "Additional tags to merge with the governance tags"
  type        = map(string)
  default     = {}
}



# ===================================================
# Enhanced Runtime & Scaling Configuration
# ===================================================

variable "runtime_configuration" {
  description = "Enhanced runtime configuration for the function app"
  type = object({
    name    = string
    version = string
  })
  default = {
    name    = "python"
    version = "3.11"
  }
}

variable "scaling_configuration" {
  description = "Scaling configuration for the function app"
  type = object({
    minimum_instance_count = number
    maximum_instance_count = number
    enable_auto_scaling    = bool
  })
  default = {
    minimum_instance_count = 1
    maximum_instance_count = 10
    enable_auto_scaling    = true
  }
}

variable "deployment_storage_config" {
  description = "Deployment storage configuration"
  type = object({
    type       = string
    value      = string
    mount_path = optional(string, "/mount/path")
    share_name = optional(string, "functions")
  })
  default = null
  sensitive = true
}

variable "enable_deployment_storage" {
  description = "Enable deployment storage configuration"
  type        = bool
  default     = false
}







 