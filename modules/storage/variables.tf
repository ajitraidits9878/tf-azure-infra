variable "storage_account_name" {
  description = "Name of the storage account. If use_random_suffix is true, this will be truncated to 12 characters and a random suffix will be appended. Otherwise, it will be truncated to 24 characters to comply with Azure naming limits."
  type        = string
  validation {
    condition     = can(regex("^[a-z0-9-]{3,36}$", var.storage_account_name))
    error_message = "Storage account name must be between 3 and 36 characters long and contain only lowercase letters, numbers, and hyphens."
  }
}

variable "use_random_suffix" {
  description = "Whether to append a random suffix to the storage account name for uniqueness"
  type        = bool
  default     = false
}

variable "random_suffix_length" {
  description = "Length of the random suffix to append to the storage account name. When use_random_suffix is true, this will be appended to the truncated base name (max 12 chars), so total length will be 12 + random_suffix_length."
  type        = number
  default     = 8
  validation {
    condition     = var.random_suffix_length >= 4 && var.random_suffix_length <= 12
    error_message = "Random suffix length must be between 4 and 12 characters to ensure total name length stays within Azure's 24-character limit."
  }
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region where resources will be created"
  type        = string
}

variable "account_tier" {
  description = "Storage account tier (Standard or Premium)"
  type        = string
  default     = "Standard"
  validation {
    condition     = contains(["Standard", "Premium"], var.account_tier)
    error_message = "Account tier must be either Standard or Premium."
  }
}

variable "account_replication_type" {
  description = "Storage account replication type"
  type        = string
  default     = "LRS"
  validation {
    condition     = contains(["LRS", "GRS", "RAGRS", "ZRS", "GZRS", "RAGZRS"], var.account_replication_type)
    error_message = "Account replication type must be one of: LRS, GRS, RAGRS, ZRS, GZRS, RAGZRS."
  }
}

variable "account_kind" {
  description = "Storage account kind"
  type        = string
  default     = "StorageV2"
  validation {
    condition     = contains(["Storage", "StorageV2", "BlobStorage", "FileStorage", "BlockBlobStorage"], var.account_kind)
    error_message = "Account kind must be one of: Storage, StorageV2, BlobStorage, FileStorage, BlockBlobStorage."
  }
}

variable "access_tier" {
  description = "Storage account access tier"
  type        = string
  default     = "Hot"
  validation {
    condition     = contains(["Hot", "Cool", "Archive"], var.access_tier)
    error_message = "Access tier must be one of: Hot, Cool, Archive."
  }
}

variable "public_network_access_enabled" {
  description = "Enable public network access to the storage account"
  type        = bool
  default     = true
}

variable "network_rules" {
  description = "Network rules for the storage account"
  type = object({
    default_action             = string
    ip_rules                   = list(string)
    virtual_network_subnet_ids = list(string)
    bypass                     = list(string)
  })
  default = {
    default_action             = "Allow"
    ip_rules                   = []
    virtual_network_subnet_ids = []
    bypass                     = ["AzureServices"]
  }
}

variable "blob_properties" {
  description = "Blob service properties"
  type = object({
    versioning_enabled              = bool
    change_feed_enabled             = bool
    delete_retention_days           = number
    container_delete_retention_days = number
  })
  default = {
    versioning_enabled              = false
    change_feed_enabled             = false
    delete_retention_days           = 7
    container_delete_retention_days = 7
  }
}

variable "infrastructure_encryption_enabled" {
  description = "Enable infrastructure encryption"
  type        = bool
  default     = false
}

variable "allow_nested_items_to_be_public" {
  description = "Allow nested items to be public"
  type        = bool
  default     = false
}

variable "enable_https_traffic_only" {
  description = "Enable HTTPS traffic only"
  type        = bool
  default     = true
}

variable "min_tls_version" {
  description = "Minimum TLS version"
  type        = string
  default     = "TLS1_2"
}

variable "allow_shared_key_access" {
  description = "Allow shared key access"
  type        = bool
  default     = true
}



variable "containers" {
  description = "Map of storage containers to create"
  type = map(object({
    name         = string
    access_type  = string
    metadata     = map(string)
  }))
  default = {}
  validation {
    condition = alltrue([
      for container in values(var.containers) : 
      contains(["private", "blob", "container"], container.access_type)
    ])
    error_message = "Container access type must be one of: private, blob, container."
  }
}

variable "generate_sas_token" {
  description = "Generate a SAS token for the storage account"
  type        = bool
  default     = false
}

variable "sas_token_expiry" {
  description = "SAS token expiry duration (e.g., '24h', '7d')"
  type        = string
  default     = "24h"
}

variable "sas_permissions" {
  description = "SAS token permissions"
  type = object({
    read    = bool
    write   = bool
    delete  = bool
    list    = bool
    add     = bool
    create  = bool
    update  = bool
    process = bool
  })
  default = {
    read    = true
    write   = false
    delete  = false
    list    = true
    add     = false
    create  = false
    update  = false
    process = false
  }
}

variable "cors_rules" {
  description = "CORS rules for the blob service"
  type = object({
    allowed_headers    = list(string)
    allowed_methods    = list(string)
    allowed_origins    = list(string)
    exposed_headers    = list(string)
    max_age_in_seconds = number
  })
  default = {
    allowed_headers    = ["*"]
    allowed_methods    = ["GET", "POST", "PUT", "DELETE", "HEAD"]
    allowed_origins    = ["*"]
    exposed_headers    = ["*"]
    max_age_in_seconds = 86400
  }
}

variable "enable_lifecycle_policy" {
  description = "Enable lifecycle management policy"
  type        = bool
  default     = false
}

variable "lifecycle_rules" {
  description = "Lifecycle management rules"
  type = list(object({
    name    = string
    enabled = bool
    filters = object({
      prefix_match = list(string)
      blob_types   = list(string)
    })
    actions = object({
      base_blob = object({
        tier_to_cool_after_days    = number
        tier_to_archive_after_days = number
        delete_after_days          = number
      })
      snapshot = object({
        delete_after_days = number
      })
      version = object({
        delete_after_days = number
      })
    })
  }))
  default = []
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

# ===================================================
# Advanced Security Configuration
# ===================================================

variable "enable_advanced_threat_protection" {
  description = "Enable advanced threat protection for the storage account"
  type        = bool
  default     = true  # Changed from false to true for security
}

variable "enable_soft_delete" {
  description = "Enable soft delete for blobs and containers"
  type        = bool
  default     = true
}

variable "soft_delete_retention_days" {
  description = "Soft delete retention period in days"
  type        = number
  default     = 30  # Changed from 7 to 30 for better compliance
}

# ===================================================
# Data Protection Configuration
# ===================================================

variable "enable_point_in_time_restore" {
  description = "Enable point-in-time restore for the storage account"
  type        = bool
  default     = false
}

variable "enable_immutable_storage" {
  description = "Enable immutable storage for compliance requirements"
  type        = bool
  default     = false
}

variable "legal_hold_enabled" {
  description = "Enable legal hold for the storage account"
  type        = bool
  default     = false
}

# ===================================================
# Performance Configuration
# ===================================================

variable "enable_hierarchical_namespace" {
  description = "Enable hierarchical namespace for the storage account"
  type        = bool
  default     = false
}

variable "enable_large_file_shares" {
  description = "Enable large file shares for the storage account"
  type        = bool
  default     = false
}

# ===================================================
# Monitoring Configuration
# ===================================================

variable "enable_monitoring" {
  description = "Enable monitoring for the storage account"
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