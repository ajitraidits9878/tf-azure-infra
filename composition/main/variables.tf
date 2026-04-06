# Digital Integrations Platform - Variables
# Configuration variables for the platform composition module

# ===================================================
# Basic Configuration
# ===================================================

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "location" {
  description = "Azure region for all resources"
  type        = string
  default     = "Central US"
}

variable "tenant_id" {
  description = "Azure tenant ID"
  type        = string
}

variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}



# ===================================================
# Container App Configuration
# ===================================================

variable "queue_wrapper_api_image" {
  description = "Container image for the queue wrapper API (not used when container_apps module is commented out)"
  type        = string
  default     = "mcr.microsoft.com/azuredocs/containerapps-helloworld:latest"
}

# ===================================================
# Governance Configuration
# ===================================================

variable "entity" {
  description = "Entity name for governance"
  type        = string
}

variable "department" {
  description = "Department name for governance"
  type        = string
}

variable "audience" {
  description = "Audience for governance"
  type        = string
}

variable "technical_contact" {
  description = "Technical contact for governance"
  type        = string
}

variable "business_contact" {
  description = "Business contact for governance"
  type        = string
}

# ===================================================
# Resource Group Configuration
# ===================================================

variable "resource_group_lock" {
  description = "Apply a lock to the resource group"
  type        = bool
  default     = true
}

variable "resource_group_lock_level" {
  description = "The type of lock to apply to the resource group (CanNotDelete or ReadOnly)"
  type        = string
  default     = "CanNotDelete"
  validation {
    condition     = contains(["CanNotDelete", "ReadOnly"], var.resource_group_lock_level)
    error_message = "Lock level must be either 'CanNotDelete' or 'ReadOnly'."
  }
}

variable "vnet_resource_group_name" {
  description = "Name of the resource group containing the virtual network"
  type        = string
  default     = "acme-sales-nonprod-vnet-rg"
}

# ===================================================
# Container Registry Configuration
# ===================================================

variable "container_registry_sku" {
  description = "SKU for the Azure Container Registry"
  type        = string
  default     = "Basic"
  validation {
    condition     = contains(["Basic", "Standard", "Premium"], var.container_registry_sku)
    error_message = "Container registry SKU must be Basic, Standard, or Premium."
  }
}

# ===================================================
# Monitoring Configuration
# ===================================================

variable "enable_auto_alerts" {
  description = "Enable automatic alerting for common metrics"
  type        = bool
  default     = false
}

# ===================================================
# Service Bus Configuration
# ===================================================

variable "service_bus_sku" {
  description = "SKU for the Service Bus namespace"
  type        = string
  default     = "Standard"
  validation {
    condition     = contains(["Basic", "Standard", "Premium"], var.service_bus_sku)
    error_message = "Service Bus SKU must be Basic, Standard, or Premium."
  }
}

variable "service_bus_connection_name" {
  description = "Name of the Service Bus connection string environment variable"
  type        = string
  default     = "digitalintegrationsdev_SERVICEBUS"
}

variable "service_bus_namespace_id" {
  description = "Service Bus namespace ID"
  type        = string
  default     = null
}

# ===================================================
# PostgreSQL Configuration
# ===================================================

variable "enable_postgresql" {
  description = "Enable PostgreSQL database"
  type        = bool
  default     = false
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

variable "postgresql_version" {
  description = "PostgreSQL version"
  type        = string
  default     = "14"
  validation {
    condition     = contains(["11", "12", "13", "14", "15", "16"], var.postgresql_version)
    error_message = "PostgreSQL version must be one of: 11, 12, 13, 14, 15, 16."
  }
}

variable "postgresql_admin_password" {
  description = "PostgreSQL admin password (provide externally for better security)"
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Additional tags to merge with the governance tags"
  type        = map(string)
  default     = {}
}

# ===================================================
# Secrets Configuration
# ===================================================

variable "queue_wrapper_secrets" {
  description = "Secrets for the queue wrapper application (not used when container_apps module is commented out)"
  type        = map(string)
  sensitive   = true
  default     = {}
}

variable "queue_wrapper_env_vars" {
  description = "Environment variables for the queue wrapper application"
  type        = map(string)
  default     = {}
}

# ===================================================
# Function App Configuration
# ===================================================

variable "test_queue_trigger_function_env_vars" {
  description = "Environment variables for the test queue trigger function app, set by GitHub Actions"
  type        = map(string)
  default     = {}
}

# ===================================================
# GitHub Actions OIDC Configuration
# ===================================================

variable "github_oidc_configurations" {
  description = "Map of GitHub OIDC configurations for different repositories and Azure resources. Each configuration creates a separate managed identity and federated credentials."
  type = map(object({
    # GitHub repository configuration
    github_repository = string  # Format: "org/repo" (e.g., "ACMEEnterprises/service-options-api")
    github_branch    = string  # Optional: branch name (e.g., "main") or "" for all branches
    github_environment = string # Optional: environment name (e.g., "production") or "" for all environments
    
    # Azure resource configuration
    target_resource_id = string  # The Azure resource ID to grant permissions to (e.g., ACR ID)
    target_resource_name = string # Friendly name for the resource (used in identity naming)
    
    # Role assignments
    roles = list(string)  # List of role names to assign (e.g., ["AcrPull", "AcrPush"])
    
    # Resource group for the managed identity
    resource_group_name = string  # Resource group where the managed identity will be created
  }))
  default = {}
}
