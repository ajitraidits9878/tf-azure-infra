# Container Registry Sub-Composition Variables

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

variable "container_registry_sku" {
  description = "SKU for the Azure Container Registry"
  type        = string
  default     = "Basic"
  validation {
    condition     = contains(["Basic", "Standard", "Premium"], var.container_registry_sku)
    error_message = "Container registry SKU must be Basic, Standard, or Premium."
  }
}

variable "registry_name_prefix" {
  description = "Prefix for the container registry name. The full name will be: {prefix}{environment}"
  type        = string
  default     = "digitalintegrations"
}

variable "admin_enabled" {
  description = "Enable admin user for the Container Registry"
  type        = bool
  default     = false
}

variable "create_private_endpoint" {
  description = "Create a private endpoint for the Container Registry"
  type        = bool
  default     = false
}

variable "subnet_id" {
  description = "Subnet ID for private endpoint"
  type        = string
  default     = null
}

variable "private_dns_zone_ids" {
  description = "Private DNS zone IDs for private endpoint"
  type        = list(string)
  default     = null
}

# ===================================================
# Enhanced Configuration Variables
# ===================================================

variable "enable_vulnerability_assessment" {
  description = "Enable vulnerability assessment for the container registry"
  type        = bool
  default     = true
}

variable "enable_content_trust" {
  description = "Enable content trust for the container registry"
  type        = bool
  default     = true
}

variable "enable_quarantine_policy" {
  description = "Enable quarantine policy for the container registry"
  type        = bool
  default     = false
}

variable "enable_geo_replication" {
  description = "Enable geographic replication for the container registry"
  type        = bool
  default     = false
}

variable "enable_private_endpoint" {
  description = "Enable private endpoint for secure network access"
  type        = bool
  default     = false
}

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

variable "tags" {
  description = "Additional tags to merge with the governance tags"
  type        = map(string)
  default     = {}
} 