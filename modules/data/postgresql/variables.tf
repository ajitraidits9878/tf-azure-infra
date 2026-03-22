variable "server_name" {
  description = "Name of the PostgreSQL server"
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

variable "administrator_login" {
  description = "Administrator login for the PostgreSQL server"
  type        = string
}

variable "administrator_password" {
  description = "Administrator password for the PostgreSQL server"
  type        = string
  sensitive   = true
}

variable "postgresql_version" {
  description = "PostgreSQL version"
  type        = string
  default     = "14"
  validation {
    condition     = contains(["11", "12", "13", "14", "15", "16"], var.postgresql_version)
    error_message = "PostgreSQL version must be one of: 11, 12, 13, 14, 15, 16."
  }
}

variable "sku_name" {
  description = "PostgreSQL SKU name"
  type        = string
  default     = "B_Standard_B1ms"
}

variable "storage_mb" {
  description = "Storage size in MB"
  type        = number
  default     = 32768
}

variable "zone" {
  description = "Availability zone for the server"
  type        = string
  default     = "1"
}

variable "backup_retention_days" {
  description = "Backup retention days"
  type        = number
  default     = 7
}

variable "geo_redundant_backup_enabled" {
  description = "Enable geo-redundant backups"
  type        = bool
  default     = false
}

variable "public_network_access_enabled" {
  description = "Enable public network access to the PostgreSQL server"
  type        = bool
  default     = true
}



variable "databases" {
  description = "Map of PostgreSQL databases to create"
  type = map(object({
    name      = string
    collation = string
    charset   = string
  }))
  default = {}
}

variable "firewall_rules" {
  description = "Map of firewall rules to create"
  type = map(object({
    name             = string
    start_ip_address = string
    end_ip_address   = string
  }))
  default = {}
}

variable "configurations" {
  description = "PostgreSQL server configuration parameters"
  type        = map(string)
  default     = {}
}

variable "users" {
  description = "Map of PostgreSQL users to create"
  type = map(object({
    name     = string
    password = string
    roles    = optional(list(string), [])
  }))
  default = {}
}

variable "application_name" {
  description = "Application name"
  type        = string
}

variable "audience" {
  description = "Audience tag value"
  type        = string
}

variable "department" {
  description = "Department tag value"
  type        = string
}

variable "entity" {
  description = "Entity tag value"
  type        = string
}

variable "environment" {
  description = "Environment tag value"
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

variable "tags" {
  description = "Tags to be applied to the resources"
  type        = map(string)
  default     = {}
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

variable "private_dns_zone_ids" {
  description = "List of private DNS zone IDs for private endpoint"
  type        = list(string)
  default     = []
}

# ===================================================
# High Availability Configuration
# ===================================================

variable "enable_high_availability" {
  description = "Enable high availability for the PostgreSQL server"
  type        = bool
  default     = false
}

variable "standby_availability_zone" {
  description = "Availability zone for standby server"
  type        = string
  default     = null
}

# ===================================================
# Maintenance Configuration
# ===================================================

variable "maintenance_window" {
  description = "Maintenance window configuration"
  type = object({
    day_of_week = number
    start_hour = number
    start_minute = number
  })
  default = null
}

# ===================================================
# Performance & Monitoring Configuration
# ===================================================

variable "enable_query_store" {
  description = "Enable query store for performance monitoring"
  type        = bool
  default     = false
}

variable "enable_audit_logging" {
  description = "Enable audit logging for the PostgreSQL server"
  type        = bool
  default     = true  # Changed from false to true for security
}

# Note: Audit log retention is managed through Azure Monitor and Log Analytics
# The log_retention_days parameter is not supported in PostgreSQL 14

# ===================================================
# Monitoring Configuration
# ===================================================

variable "enable_monitoring" {
  description = "Enable monitoring for the PostgreSQL server"
  type        = bool
  default     = true
}

variable "monitoring_action_group_ids" {
  description = "List of action group IDs for monitoring alerts"
  type        = list(string)
  default     = []
}

# ===================================================
# Governance Tags
# =================================================== 