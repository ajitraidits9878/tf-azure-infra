variable "identity_name" {
  description = "Name of the user-assigned managed identity"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region where the identity will be created"
  type        = string
}

variable "tags" {
  description = "Tags to be applied to the identity"
  type        = map(string)
  default     = {}
}

variable "federated_credentials" {
  description = "Map of federated identity credentials to create"
  type = map(object({
    name     = string
    issuer   = string
    audience = list(string)
    subject  = string
  }))
  default = {}
}

variable "role_assignments" {
  description = "Map of role assignments to create for the identity"
  type = map(object({
    scope                = string
    role_definition_name = string
  }))
  default = {}
}

# ===================================================
# Advanced Identity Features
# ===================================================

variable "enable_federated_credentials" {
  description = "Enable federated credentials for the identity"
  type        = bool
  default     = false
}

variable "enable_role_assignments" {
  description = "Enable role assignments for the identity"
  type        = bool
  default     = false
}

variable "enable_cross_tenant_access" {
  description = "Enable cross-tenant access for the identity"
  type        = bool
  default     = false
}

variable "enable_managed_identity_operator" {
  description = "Enable managed identity operator role for the identity"
  type        = bool
  default     = false
}

# ===================================================
# Monitoring Configuration
# ===================================================

variable "enable_monitoring" {
  description = "Enable monitoring for the identity"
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

# Note: tags variable is already declared above 