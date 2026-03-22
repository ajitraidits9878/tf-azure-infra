variable "name" {
  description = "Name of the container app"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "location" {
  description = "Azure region for resources"
  type        = string
}

variable "container_app_environment_id" {
  description = "ID of the container app environment"
  type        = string
}

variable "registry_server" {
  description = "Container registry server (optional - leave null/empty to bypass registry attachment)"
  type        = string
  default     = null
}

variable "registry_identity_id" {
  description = "User-assigned managed identity ID for registry access"
  type        = string
  default     = null
}

variable "identity_ids" {
  description = "List of user-assigned managed identity IDs for the container app"
  type        = list(string)
  default     = []
}

variable "image" {
  description = "Container image"
  type        = string
  default     = "mcr.microsoft.com/azuredocs/containerapps-helloworld:latest"
}

variable "cpu" {
  description = "CPU for the container"
  type        = number
  default     = 0.25
}

variable "memory" {
  description = "Memory for the container"
  type        = string
  default     = "0.5Gi"
}

variable "revision_mode" {
  description = "Revision mode for the container app"
  type        = string
  default     = "Single"
  validation {
    condition     = contains(["Single", "Multiple"], var.revision_mode)
    error_message = "Revision mode must be either 'Single' or 'Multiple'."
  }
}

variable "min_replicas" {
  description = "Minimum number of replicas"
  type        = number
  default     = 0
}

variable "max_replicas" {
  description = "Maximum number of replicas"
  type        = number
  default     = 10
}

variable "ingress_enabled" {
  description = "Enable ingress for the container app"
  type        = bool
  default     = true
}

variable "ingress_external_enabled" {
  description = "Whether ingress is externally enabled"
  type        = bool
  default     = true
}

variable "target_port" {
  description = "Target port for ingress"
  type        = number
  default     = 80
}

variable "ingress_transport" {
  description = "Transport protocol for ingress"
  type        = string
  default     = "auto"
  validation {
    condition     = contains(["auto", "http", "http2", "tcp"], var.ingress_transport)
    error_message = "Transport must be one of: auto, http, http2, tcp."
  }
}

variable "allow_insecure_connections" {
  description = "Allow insecure connections"
  type        = bool
  default     = false
}

variable "environment_variables" {
  description = "Map of environment variables to set in the container"
  type        = map(string)
  default     = {}
}

variable "secret_environment_variables" {
  description = "Map of secret environment variables (references to secrets)"
  type        = map(string)
  default     = {}
}

variable "secrets" {
  description = "Map of secrets to set in the container"
  type = map(object({
    name  = string
    value = string
  }))
  default   = {}
  sensitive = true
}

variable "volumes" {
  description = "List of volumes to mount"
  type = list(object({
    name         = string
    storage_type = string
    storage_name = string
  }))
  default = []
}

variable "custom_domains" {
  description = "List of custom domains"
  type = list(object({
    name           = string
    certificate_id = string
  }))
  default = []
}

variable "dapr_enabled" {
  description = "Enable Dapr for the container app"
  type        = bool
  default     = false
}

variable "dapr_app_id" {
  description = "Dapr application ID"
  type        = string
  default     = null
}

variable "dapr_app_port" {
  description = "Dapr application port"
  type        = number
  default     = null
}

variable "dapr_app_protocol" {
  description = "Dapr application protocol"
  type        = string
  default     = "http"
  validation {
    condition     = contains(["http", "grpc"], var.dapr_app_protocol)
    error_message = "Dapr app protocol must be either 'http' or 'grpc'."
  }
}

# ===================================================
# Monitoring & Observability Configuration
# ===================================================

variable "enable_monitoring" {
  description = "Enable monitoring integration for the container app"
  type        = bool
  default     = true
}

variable "enable_logging" {
  description = "Enable logging for the container app"
  type        = bool
  default     = true
}

variable "enable_metrics" {
  description = "Enable metrics collection for the container app"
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
  description = "Enable security scanning for the container image"
  type        = bool
  default     = true  # Changed from false to true for security
}

variable "enable_vulnerability_assessment" {
  description = "Enable vulnerability assessment for the container app"
  type        = bool
  default     = true  # Changed from false to true for security
}

variable "security_profile" {
  description = "Security profile configuration for the container"
  type = object({
    run_as_non_root = bool
    run_as_user = number
    allow_privilege_escalation = bool
  })
  default = null
}

# ===================================================
# Scaling & Performance Configuration
# ===================================================

variable "scaling_rules" {
  description = "List of custom scaling rules for the container app"
  type = list(object({
    name = string
    metric = string
    threshold = number
    operator = string
    time_window = string
  }))
  default = []
}

variable "enable_auto_scaling" {
  description = "Enable automatic scaling based on metrics"
  type        = bool
  default     = true
}

# ===================================================
# Health Check Configuration
# ===================================================

variable "health_check" {
  description = "Health check configuration for the container app"
  type = object({
    enabled = bool
    path = string
    port = number
    initial_delay = number
    period = number
    timeout = number
    failure_threshold = number
  })
  default = null
}

# ===================================================
# Governance Tags
# ===================================================

variable "application_name" {
  description = "The application name tag value for the container app"
  type        = string
}

variable "entity" {
  description = "The entity tag value for the container app"
  type        = string
}

variable "department" {
  description = "The department tag value for the container app"
  type        = string
}

variable "audience" {
  description = "The audience tag value for the container app"
  type        = string
}

variable "technical_contact" {
  description = "The technical contact tag value for the container app"
  type        = string
}

variable "business_contact" {
  description = "The business contact tag value for the container app"
  type        = string
}

variable "environment" {
  description = "The environment tag value for the container app"
  type        = string
}

variable "tags" {
  description = "Additional tags to merge with the governance tags"
  type        = map(string)
  default     = {}
}

 