# Development Environment Outputs
# Key outputs from the main infrastructure platform

# ===================================================
# Resource Group Information
# ===================================================

output "resource_group_name" {
  description = "The name of the resource group"
  value       = module.main.resource_group_name
}

output "resource_group_id" {
  description = "The ID of the resource group"
  value       = module.main.resource_group_id
}

output "location" {
  description = "The Azure region of the resources"
  value       = module.main.location
}

# ===================================================
# Container Registry Information
# ===================================================

output "container_registry_name" {
  description = "The name of the container registry"
  value       = module.main.container_registry_name
}

output "container_registry_login_server" {
  description = "The login server for the container registry"
  value       = module.main.container_registry_login_server
}

output "container_registry_id" {
  description = "The ID of the container registry"
  value       = module.main.container_registry_id
}

# ===================================================
# Function App Information
# ===================================================

output "function_app_names" {
  description = "Names of all function apps"
  value       = module.main.function_app_names
}

output "function_app_ids" {
  description = "IDs of all function apps"
  value       = module.main.function_app_ids
}

output "function_app_urls" {
  description = "URLs of all function apps"
  value       = module.main.function_app_urls
}

# ===================================================
# Container App Information - COMMENTED OUT
# ===================================================

# output "container_app_names" {
#   description = "Names of all container apps"
#   value       = module.main.container_app_names
# }
#
# output "container_app_urls" {
#   description = "URLs of all container apps"
#   value       = module.main.container_app_urls
# }
#
# output "container_app_ids" {
#   description = "IDs of all container apps"
#   value       = module.main.container_app_ids
# }

# ===================================================
# Service Bus Information
# ===================================================

output "service_bus_namespace_name" {
  description = "The name of the Service Bus namespace"
  value       = module.main.service_bus_namespace_name
}

output "service_bus_namespace_id" {
  description = "The ID of the Service Bus namespace"
  value       = module.main.service_bus_namespace_id
}

output "service_bus_connection_strings" {
  description = "Service Bus connection strings"
  value       = module.main.service_bus_connection_strings
  sensitive   = true
}

# ===================================================
# Database Information
# ===================================================

output "postgresql_server_name" {
  description = "The name of the PostgreSQL server"
  value       = module.main.postgresql_server_name
}

output "postgresql_server_id" {
  description = "The ID of the PostgreSQL server"
  value       = module.main.postgresql_server_id
}

output "postgresql_fqdn" {
  description = "The FQDN of the PostgreSQL server"
  value       = module.main.postgresql_fqdn
}

output "postgresql_dns_zone_ids" {
  description = "The IDs of the PostgreSQL DNS zones"
  value       = module.main.postgresql_dns_zone_ids
}

# ===================================================
# Monitoring Information
# ===================================================

output "log_analytics_workspace_name" {
  description = "The name of the Log Analytics workspace"
  value       = module.main.log_analytics_workspace_name
}

output "log_analytics_workspace_id" {
  description = "The ID of the Log Analytics workspace"
  value       = module.main.log_analytics_workspace_id
}

# output "container_app_environment_id" {
#   description = "The ID of the Container App environment"
#   value       = module.main.container_app_environment_id
# } 

# ===================================================
# Service Option API Container Registry Information
# ===================================================

output "container_registry_service_option_api_name" {
  description = "The name of the service-option-api container registry"
  value       = module.main.container_registry_service_option_api_name
}

output "container_registry_service_option_api_login_server" {
  description = "The login server for the service-option-api container registry"
  value       = module.main.container_registry_service_option_api_login_server
}

# ===================================================
# GitHub Actions OIDC Identity Information
# ===================================================

output "github_oidc_identities" {
  description = "Map of GitHub OIDC managed identities with their details (client_id, principal_id, tenant_id, subscription_id)"
  value       = module.main.github_oidc_identities
}

# Convenient outputs for GitHub Actions pipeline
# These extract values from the OIDC identity for service-options-api-acr configuration
output "azure_client_id" {
  description = "The client ID of the GitHub OIDC managed identity for service-options-api-acr (for GitHub Actions pipeline)"
  value       = try(module.main.github_oidc_identities["service-options-api-acr"].client_id, null)
}

output "azure_tenant_id" {
  description = "The tenant ID for GitHub OIDC authentication (for GitHub Actions pipeline)"
  value       = try(module.main.github_oidc_identities["service-options-api-acr"].tenant_id, null)
}

output "azure_subscription_id" {
  description = "The subscription ID for GitHub OIDC authentication (for GitHub Actions pipeline)"
  value       = try(module.main.github_oidc_identities["service-options-api-acr"].subscription_id, null)
}

# Federated Identity Credential Details for Validation
output "github_oidc_federated_credentials" {
  description = "Federated identity credential details (issuer, subject, audience) for validation - use this to verify the configuration matches Azure Portal"
  value       = module.main.github_oidc_federated_credentials
}

# Convenient output for service-options-api-acr federated credential validation
output "service_options_api_federated_credential" {
  description = "Federated credential details for service-options-api-acr - use this to validate in Azure Portal"
  value = try({
    issuer  = module.main.github_oidc_federated_credentials["service-options-api-acr"].issuer
    subject = module.main.github_oidc_federated_credentials["service-options-api-acr"].subject
    audience = module.main.github_oidc_federated_credentials["service-options-api-acr"].audience
    identity_client_id = module.main.github_oidc_federated_credentials["service-options-api-acr"].identity_client_id
    identity_name = module.main.github_oidc_federated_credentials["service-options-api-acr"].identity_name
  }, null)

}