# PostgreSQL Sub-Composition Variables

variable "application_name" {
  description = "Application name"
  type        = string
}

variable "environment" {
  description = "Environment name"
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

variable "audience" {
  description = "Audience tag for resources"
  type        = string
}

variable "department" {
  description = "Department tag for resources"
  type        = string
}

variable "entity" {
  description = "Entity tag for resources"
  type        = string
}

variable "business_contact" {
  description = "Business contact tag for resources"
  type        = string
}

variable "technical_contact" {
  description = "Technical contact tag for resources"
  type        = string
}

variable "enable_postgresql" {
  description = "Enable PostgreSQL database"
  type        = bool
  default     = false
}

# Optional override for PostgreSQL server name; if not set, uses default naming
variable "server_name" {
  description = "Optional override for the PostgreSQL server name"
  type        = string
  default     = null
}

variable "postgresql_sku" {
  description = "SKU for PostgreSQL server"
  type        = string
  default     = "B_Standard_B1ms"
}

variable "postgresql_storage_mb" {
  description = "Storage size in MB for PostgreSQL server"
  type        = number
  default     = 32768
}

variable "postgresql_public_access" {
  description = "Enable public network access for PostgreSQL"
  type        = bool
  default     = false
}

variable "postgresql_admin_password" {
  description = "PostgreSQL admin password"
  type        = string
  sensitive   = true
}

variable "postgresql_version" {
  description = "PostgreSQL version"
  type        = string
  default     = "14"  # Use stable, recent version
  validation {
    condition     = contains(["11", "12", "13", "14", "15", "16"], var.postgresql_version)
    error_message = "PostgreSQL version must be one of: 11, 12, 13, 14, 15, 16."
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

variable "enable_high_availability" {
  description = "Enable high availability for the PostgreSQL server"
  type        = bool
  default     = false
}

variable "enable_audit_logging" {
  description = "Enable audit logging for the PostgreSQL server"
  type        = bool
  default     = true
}

variable "enable_query_store" {
  description = "Enable query store for performance monitoring"
  type        = bool
  default     = false
}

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

variable "tags" {
  description = "Additional tags to merge with the governance tags"
  type        = map(string)
  default     = {}
} 

variable "existing_postgresql_private_dns_zone_id" {
  description = "Existing Private DNS zone ID for 'postgres.database.azure.com' to reuse (skip creation if set)"
  type        = string
  default     = null
}
 
variable "skip_postgresql_dns_vnet_link" {
  description = "If true, do not create a VNet link for the Postgres Private DNS zone"
  type        = bool
  default     = true
}

# Optional override for databases map; if not set, uses default digitalintegrations DB
variable "databases" {
  description = "Optional map of databases to create on the PostgreSQL server"
  type = map(object({
    name      = string
    charset   = string
    collation = string
  }))
  default = {
    digitalintegrations = {
      name      = "digitalintegrations"
      charset   = "UTF8"
      collation = "en_US.utf8"
    }
  }
}