# Digital Integrations Platform - Main Composition Outputs

# ===================================================
# Resource Group Information
# ===================================================

output "resource_group_name" {
  description = "The name of the resource group"
  value       = module.resource_group.resource_group_name
}

output "resource_group_id" {
  description = "The ID of the resource group"
  value       = module.resource_group.resource_group_id
}

output "location" {
  description = "The Azure region of the resources"
  value       = module.resource_group.resource_group_location
}

output "resource_group_lock_id" {
  description = "The ID of the resource group lock (if enabled)"
  value       = module.resource_group.resource_group_lock_id
}

# ===================================================
# Container Registry Information
# ===================================================

output "container_registry_name" {
  description = "The name of the container registry"
  value       = module.container_registry.container_registry_name
}

output "container_registry_login_server" {
  description = "The login server for the container registry"
  value       = module.container_registry.container_registry_login_server
}

output "container_registry_id" {
  description = "The ID of the container registry"
  value       = module.container_registry.container_registry_id
}

# ===================================================
# Function App Information
# ===================================================

output "function_app_names" {
  description = "Names of all function apps"
  value       = module.function_apps.function_app_names
}

output "function_app_urls" {
  description = "URLs of all function apps"
  value       = module.function_apps.function_app_urls
}

output "function_app_ids" {
  description = "IDs of all function apps"
  value       = module.function_apps.function_app_ids
}

# ===================================================
# Container App Information
# ===================================================

# Container App Information - COMMENTED OUT
# ===================================================

# output "container_app_names" {
#   description = "Names of all container apps"
#   value       = module.container_apps.container_app_names
# }
#
# output "container_app_urls" {
#   description = "URLs of all container apps"
#   value       = module.container_apps.container_app_urls
# }
#
# output "container_app_ids" {
#   description = "IDs of all container apps"
#   value       = module.container_apps.container_app_ids
# }
#
# output "container_app_environment_id" {
#   description = "The ID of the Container App environment"
#   value       = module.container_apps.container_app_environment_id
# }

# ===================================================
# Service Bus Information
# ===================================================

output "service_bus_namespace_name" {
  description = "The name of the Service Bus namespace"
  value       = module.service_bus.service_bus_namespace_name
}

output "service_bus_namespace_id" {
  description = "The ID of the Service Bus namespace"
  value       = module.service_bus.service_bus_namespace_id
}

output "service_bus_connection_strings" {
  description = "Service Bus connection strings"
  value       = module.service_bus.service_bus_connection_strings
  sensitive   = true
}

# ===================================================
# PostgreSQL Information
# ===================================================

output "postgresql_server_name" {
  description = "The name of the PostgreSQL server"
  value       = module.postgresql.postgresql_server_name
}

output "postgresql_server_id" {
  description = "The ID of the PostgreSQL server"
  value       = module.postgresql.postgresql_server_id
}

output "postgresql_fqdn" {
  description = "FQDN of the PostgreSQL server"
  value       = module.postgresql.postgresql_fqdn
  sensitive   = true
}

output "postgresql_admin_connection_string" {
  description = "PostgreSQL admin connection string"
  value       = module.postgresql.postgresql_admin_connection_string
  sensitive   = true
}

output "postgresql_dns_zone_ids" {
  description = "The IDs of the PostgreSQL DNS zones"
  value       = module.postgresql.postgresql_dns_zone_ids
}

# ===================================================
# Monitoring Information
# ===================================================

output "log_analytics_workspace_name" {
  description = "The name of the Log Analytics workspace"
  value       = module.monitoring.log_analytics_workspace_name
}

output "log_analytics_workspace_id" {
  description = "The ID of the Log Analytics workspace"
  value       = module.monitoring.log_analytics_workspace_id
}

output "function_insights_instrumentation_key" {
  description = "The instrumentation key for Function App Application Insights"
  value       = module.monitoring.function_insights_instrumentation_key
  sensitive   = true
}

output "function_insights_connection_string" {
  description = "The connection string for Function App Application Insights"
  value       = module.monitoring.function_insights_connection_string
  sensitive   = true
}

output "web_insights_instrumentation_key" {
  description = "The instrumentation key for Web App/Container App Application Insights"
  value       = module.monitoring.web_insights_instrumentation_key
  sensitive   = true
}

output "web_insights_connection_string" {
  description = "The connection string for Web App/Container App Application Insights"
  value       = module.monitoring.web_insights_connection_string
  sensitive   = true
}

# ===================================================
# Legacy Application Insights (for backward compatibility)
# ===================================================

output "application_insights_instrumentation_key" {
  description = "The instrumentation key for Application Insights (legacy - use function_insights_instrumentation_key instead)"
  value       = module.monitoring.function_insights_instrumentation_key
  sensitive   = true
}

output "application_insights_connection_string" {
  description = "The connection string for Application Insights (legacy - use function_insights_connection_string instead)"
  value       = module.monitoring.function_insights_connection_string
  sensitive   = true
}

# ===================================================
# Storage Account Information
# ===================================================

output "function_storage_accounts" {
  description = "Storage account information for function apps"
  value       = module.storage.function_storage_accounts
  sensitive   = true
}

# ===================================================
# Key Vault Information
# ===================================================

# Service Option API Key Vault outputs

output "key_vault_service_option_api_uri" {
  description = "The URI of the service-option-api Key Vault"
  value       = module.key_vault_service_option_api.key_vault_uri
}

output "key_vault_service_option_api_id" {
  description = "The ID of the service-option-api Key Vault"
  value       = module.key_vault_service_option_api.key_vault_id
}

output "key_vault_service_option_api_name" {
  description = "The name of the service-option-api Key Vault"
  value       = module.key_vault_service_option_api.key_vault_name
}

# ===================================================
# PostgreSQL Credentials (Auto-generated)
# ===================================================

# Note: PostgreSQL admin username is hardcoded as "postgres"
# See the postgresql composition module for connection details 

# ===================================================
# Service Option API Container Registry Information
# ===================================================

output "container_registry_service_option_api_name" {
  description = "The name of the service-option-api container registry"
  value       = module.container_registry_service_option_api.container_registry_name
}

output "container_registry_service_option_api_login_server" {
  description = "The login server for the service-option-api container registry"
  value       = module.container_registry_service_option_api.container_registry_login_server
}

output "container_registry_service_option_api_id" {
  description = "The ID of the service-option-api container registry"
  value       = module.container_registry_service_option_api.container_registry_id
}

# ===================================================
# GitHub Actions OIDC Identity Information
# ===================================================

output "github_oidc_identities" {
  description = "Map of GitHub OIDC managed identities with their details (client_id, principal_id, tenant_id, subscription_id)"
  value = {
    for key, identity in azurerm_user_assigned_identity.github_oidc : key => {
      client_id     = identity.client_id
      principal_id  = identity.principal_id
      tenant_id     = var.tenant_id
      subscription_id = var.subscription_id
      name          = identity.name
      resource_group_name = identity.resource_group_name
      github_repository   = local.github_oidc_configurations[key].github_repository
      target_resource_name = local.github_oidc_configurations[key].target_resource_name
    }
  }
}

output "github_oidc_federated_credentials" {
  description = "Map of GitHub OIDC federated identity credential details (issuer, subject, audience) for validation"
  value = {
    for key, credential in azurerm_federated_identity_credential.github_oidc : key => {
      name                = credential.name
      issuer              = credential.issuer
      subject             = credential.subject
      audience            = credential.audience
      identity_name       = azurerm_user_assigned_identity.github_oidc[key].name
      identity_client_id  = azurerm_user_assigned_identity.github_oidc[key].client_id
      resource_group_name = credential.resource_group_name
      github_repository   = local.github_oidc_configurations[key].github_repository
    }
  }
}

# Legacy outputs for backward compatibility (if needed)
# These can be removed if not needed
output "github_actions_identity_client_id" {
  description = "[DEPRECATED] Use github_oidc_identities instead. The client ID of the first GitHub OIDC identity."
  value       = length(azurerm_user_assigned_identity.github_oidc) > 0 ? values(azurerm_user_assigned_identity.github_oidc)[0].client_id : null
}

output "github_actions_identity_tenant_id" {
  description = "[DEPRECATED] Use github_oidc_identities instead. The tenant ID for GitHub OIDC identities."
  value       = length(azurerm_user_assigned_identity.github_oidc) > 0 ? var.tenant_id : null
}

output "github_actions_identity_subscription_id" {
  description = "[DEPRECATED] Use github_oidc_identities instead. The subscription ID for GitHub OIDC identities."
  value       = length(azurerm_user_assigned_identity.github_oidc) > 0 ? var.subscription_id : null
} 


