# Development Environment Configuration
# This file defines the dev environment infrastructure

# ===================================================
# Provider Registrations
# ===================================================

# Register required providers for Application Insights and monitoring
resource "azurerm_resource_provider_registration" "alerts_management" {
  name = "Microsoft.AlertsManagement"
}

resource "azurerm_resource_provider_registration" "monitor" {
  name = "Microsoft.Monitor"
}

# ===================================================
# Main Infrastructure
# ===================================================

# Deploy the main infrastructure platform
module "main" {
  source = "./composition/main"
  
  # Dependencies on provider registrations
  depends_on = [
    azurerm_resource_provider_registration.alerts_management,
    azurerm_resource_provider_registration.monitor
  ]

  # Basic configuration
  environment    = "dev"
  location       = var.location
  tenant_id      = var.tenant_id
  subscription_id = var.subscription_id

  # Governance configuration for Key Vault module
  entity            = var.entity
  department        = var.department
  audience          = var.audience
  technical_contact = var.technical_contact
  business_contact  = var.business_contact

  # Resource group configuration (locks disabled for development)
  resource_group_lock       = false
  resource_group_lock_level = "CanNotDelete"

  # Service Bus configuration
  service_bus_sku = "Standard"
  service_bus_connection_name = "digitalintegrationsdev_SERVICEBUS"

  # PostgreSQL configuration
  enable_postgresql        = true
  postgresql_public_access = false  # Disabled for security - using private endpoint

  # Monitoring configuration
  enable_auto_alerts = false  # Disabled for dev environment

  # Database configuration
  postgresql_admin_password = var.postgresql_admin_password

  # Container app configuration
  queue_wrapper_api_image = var.queue_wrapper_api_image

  # Secrets configuration
  queue_wrapper_secrets = var.queue_wrapper_secrets

  # Environment variables configuration
  queue_wrapper_env_vars = var.queue_wrapper_env_vars

  test_queue_trigger_function_env_vars = var.test_queue_trigger_function_env_vars


} 