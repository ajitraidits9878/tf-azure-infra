# Key Vault Sub-Composition Variables
 
# ===================================================
# Basic Configuration
# ===================================================
 
variable "key_vault_name" {
  description = "Name of the Key Vault (must be 3-24 characters, alphanumeric and hyphens only)"
  type        = string
  validation {
    condition     = can(regex("^[a-zA-Z0-9-]{3,24}$", var.key_vault_name))
    error_message = "Key Vault name must be 3-24 characters, alphanumeric and hyphens only."
  }
}
 
variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}
 
variable "location" {
  description = "Azure region for resources"
  type        = string
}
 
variable "tenant_id" {
  description = "Azure tenant ID"
  type        = string
}
 
# ===================================================
# Security Configuration
# ===================================================
 
variable "sku_name" {
  description = "SKU name for the Key Vault (standard or premium)"
  type        = string
  default     = "standard"
  validation {
    condition     = contains(["standard", "premium"], var.sku_name)
    error_message = "SKU name must be either 'standard' or 'premium'."
  }
}
 
variable "enabled_for_disk_encryption" {
  description = "Enable Key Vault for disk encryption"
  type        = bool
  default     = true
}
 
variable "enabled_for_deployment" {
  description = "Enable Key Vault for deployment"
  type        = bool
  default     = true
}
 
variable "enabled_for_template_deployment" {
  description = "Enable Key Vault for template deployment"
  type        = bool
  default     = true
}
 
variable "soft_delete_retention_days" {
  description = "Number of days to retain soft-deleted Key Vault (7-90)"
  type        = number
  default     = 7
  validation {
    condition     = var.soft_delete_retention_days >= 7 && var.soft_delete_retention_days <= 90
    error_message = "Soft delete retention days must be between 7 and 90."
  }
}
 
variable "purge_protection_enabled" {
  description = "Enable purge protection to prevent permanent data loss"
  type        = bool
  default     = true
}
 
# ===================================================
# Network Access Configuration
# ===================================================
 
variable "network_acls" {
  description = "Network access control list configuration"
  type = object({
    default_action             = string
    bypass                     = string
    ip_rules                   = list(string)
    virtual_network_subnet_ids = list(string)
  })
  default = {
    default_action             = "Allow"
    bypass                     = "AzureServices"
    ip_rules                   = []
    virtual_network_subnet_ids = []
  }
}

# ===================================================
# Access Policies Configuration
# ===================================================

variable "access_policies" {
  description = "List of access policies for the Key Vault"
  type = list(object({
    tenant_id = string
    object_id = string
    permissions = object({
      keys         = list(string)
      secrets      = list(string)
      certificates = list(string)
    })
  }))
  default = []
}
 
# ===================================================
# Private Endpoint Configuration
# ===================================================
 
variable "private_endpoint_subnet_id" {
  description = "Subnet ID for private endpoint (optional, will use default subnet if not provided)"
  type        = string
  default     = null
}
 
# ===================================================
# Governance Tags
# ===================================================
 
variable "application_name" {
  description = "Application name for governance tags"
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
 
variable "iac" {
  description = "Infrastructure as Code tool tag value"
  type        = string
  default     = "Terraform"
}
 
variable "is_public" {
  description = "Whether the resource is public-facing"
  type        = string
  default     = "false"
}
 
variable "tags" {
  description = "Additional tags to merge with the governance tags"
  type        = map(string)
  default     = {}
}