variable "registry_name" {
  description = "Name of the Container Registry"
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

variable "sku" {
  description = "SKU for the Container Registry"
  type        = string
  default     = "Standard"
  validation {
    condition     = contains(["Basic", "Standard", "Premium"], var.sku)
    error_message = "SKU must be one of: Basic, Standard, Premium."
  }
}

variable "admin_enabled" {
  description = "Enable admin user for the Container Registry"
  type        = bool
  default     = false
}

variable "public_network_access_enabled" {
  description = "Enable public network access"
  type        = bool
  default     = true
}

variable "quarantine_policy_enabled" {
  description = "Enable quarantine policy"
  type        = bool
  default     = false
}

variable "retention_policy_enabled" {
  description = "Enable retention policy"
  type        = bool
  default     = false
}

variable "trust_policy_enabled" {
  description = "Enable trust policy"
  type        = bool
  default     = false
}

variable "zone_redundancy_enabled" {
  description = "Enable zone redundancy"
  type        = bool
  default     = false
}

variable "georeplications" {
  description = "List of georeplications"
  type = list(object({
    location                  = string
    zone_redundancy_enabled   = bool
    regional_endpoint_enabled = bool
    tags                      = map(string)
  }))
  default = []
}

variable "network_rule_set" {
  description = "Network rule set configuration"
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

variable "retention_policy" {
  description = "Retention policy configuration"
  type = object({
    days    = number
    enabled = bool
  })
  default = null
}

variable "trust_policy" {
  description = "Trust policy configuration"
  type = object({
    enabled = bool
  })
  default = null
}

variable "export_policy" {
  description = "Export policy configuration"
  type = object({
    enabled = bool
  })
  default = null
}

variable "identity" {
  description = "Identity configuration"
  type = object({
    type         = string
    identity_ids = list(string)
  })
  default = null
}

variable "encryption" {
  description = "Encryption configuration"
  type = object({
    enabled            = bool
    key_vault_key_id   = string
    identity_client_id = string
  })
  default = null
}



variable "scope_maps" {
  description = "Map of scope maps to create"
  type = map(object({
    name        = string
    actions     = list(string)
    description = string
  }))
  default = {}
}

variable "tokens" {
  description = "Map of tokens to create"
  type = map(object({
    name          = string
    scope_map_key = string
    enabled       = bool
  }))
  default = {}
}

variable "tags" {
  description = "Tags to be applied to the resources"
  type        = map(string)
  default     = {}
}

# ===================================================
# Security Configuration
# ===================================================

variable "enable_vulnerability_assessment" {
  description = "Enable vulnerability assessment for the container registry"
  type        = bool
  default     = true  # Changed from false to true for security
}

variable "enable_content_trust" {
  description = "Enable content trust for the container registry"
  type        = bool
  default     = true  # Changed from false to true for security
}

variable "enable_quarantine_policy" {
  description = "Enable quarantine policy for the container registry"
  type        = bool
  default     = false
}

# ===================================================
# Retention & Lifecycle Configuration
# ===================================================

# Note: retention_policy is already declared above

variable "enable_lifecycle_management" {
  description = "Enable lifecycle management for the container registry"
  type        = bool
  default     = false
}

variable "lifecycle_rules" {
  description = "Lifecycle management rules"
  type = list(object({
    name = string
    enabled = bool
    filters = object({
      tag_prefixes = list(string)
      untagged = bool
    })
    actions = object({
      delete_after_days = number
    })
  }))
  default = []
}

# ===================================================
# Geographic Replication Configuration
# ===================================================

variable "enable_geo_replication" {
  description = "Enable geographic replication for the container registry"
  type        = bool
  default     = false
}

variable "geo_replication_locations" {
  description = "List of locations for geographic replication"
  type        = list(string)
  default     = []
}

# ===================================================
# Advanced Networking Configuration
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
# Monitoring Configuration
# ===================================================

variable "enable_monitoring" {
  description = "Enable monitoring for the container registry"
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