# Development Environment Variables
# Configuration variables for the dev environment

# ===================================================
# Azure Configuration
# ===================================================

variable "subscription_id" {
  description = "The Azure Subscription ID to use for resources"
  type        = string
}

variable "tenant_id" {
  description = "The Azure tenant ID"
  type        = string
}

variable "location" {
  description = "The Azure region where resources will be created"
  type        = string
  default     = "Central US"
}

# ===================================================
# Container App Configuration
# ===================================================

variable "queue_wrapper_api_image" {
  description = "Container image for the queue wrapper API"
  type        = string
  default     = "mcr.microsoft.com/azuredocs/containerapps-helloworld:latest"
}

# ===================================================
# Infrastructure Module Configuration
# ===================================================
# NOTE: Module sources are now hardcoded in modules/main/main.tf
# Update the GitHub repository URLs in that file to point to your actual repository

# ===================================================
# Database Configuration
# ===================================================
# PostgreSQL credentials are now automatically generated and stored in Key Vault

# ===================================================
# Network Configuration
# ===================================================

variable "enable_vpn_gateway" {
  description = "Enable VPN Gateway for dev environment"
  type        = bool
  default     = false
}

variable "vpn_shared_key" {
  description = "Shared key for VPN Gateway connection"
  type        = string
  sensitive   = true
  default     = null
}

variable "postgresql_admin_password" {
  description = "PostgreSQL admin password (generate externally for better security)"
  type        = string
  sensitive   = true
}

# ===================================================
# Governance Configuration
# ===================================================

variable "entity" {
  description = "Entity name for governance"
  type        = string
  default     = "ACME"
}

variable "department" {
  description = "Department name for governance"
  type        = string
  default     = "Digital"
}

variable "audience" {
  description = "Audience for governance"
  type        = string
  default     = "Internal"
}

variable "technical_contact" {
  description = "Technical contact for governance"
  type        = string
  default     = "Unknown"
}

variable "business_contact" {
  description = "Business contact for governance"
  type        = string
  default     = "Unknown"
}

variable "environment" {
  description = "Environment for governance"
  type        = string
  default     = "dev"
}

# ===================================================
# Resource Group Configuration
# ===================================================

variable "resource_group_lock" {
  description = "Apply a lock to the resource group to prevent accidental deletion"
  type        = bool
  default     = false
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

# ===================================================
# Secrets Configuration
# ===================================================

variable "queue_wrapper_secrets" {
  description = "Secrets for the queue wrapper application"
  type        = map(string)
  sensitive   = true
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


