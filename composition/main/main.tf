data "azurerm_client_config" "current" {}

# Digital Integrations Platform - Main Composition Module
# This module composes all the necessary infrastructure for the Digital Integrations platform



# ===================================================
# Random Resources
# ===================================================

# Random suffix for unique resource names
resource "random_string" "suffix" {
  length  = 8
  special = false
  upper   = false
}

# PostgreSQL admin password provided externally for better security
# Generate this externally and pass via terraform.tfvars
# This keeps passwords out of Terraform-generated resources

# ===================================================
# Resource Group
# ===================================================

module "resource_group" {
  source  = "app.terraform.io/ACME/resource-group/azurerm"
  version = "1.1.1"

  resource_group_name = "digital-integrations-${var.environment}-rg"
  location           = var.location
  lock               = var.resource_group_lock
  lock_level         = var.resource_group_lock_level
  tags = merge({
    "Application Name"  = "Digital Integrations"
    "Environment"       = var.environment
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
}

# Additional Resource Group for service-option-api
module "resource_group_service_option_api" {
  source  = "app.terraform.io/ACME/resource-group/azurerm"
  version = "1.1.1"
  resource_group_name = "digital-integrations-service-option-api-${var.environment}-rg"
  location           = var.location
  lock               = var.resource_group_lock
  lock_level         = var.resource_group_lock_level
  tags = merge({
    "Application Name"  = "service-option-api"
    "Environment"       = var.environment
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
}

# ===================================================
# Data Sources for Resource Groups
# ===================================================

# Get the VNet resource group
data "azurerm_resource_group" "vnet_rg" {
  name = var.vnet_resource_group_name
}

# Get the main subnet for private endpoints
data "azurerm_subnet" "main_subnet" {
  name                 = "acme-sales-nonprod-snet-01"
  virtual_network_name = "acme-sales-nonprod-vnet-01"
  resource_group_name  = "acme-sales-nonprod-vnet-rg"
}

# ===================================================
# Role Assignments for VNet Integration
# ===================================================

# Add Network Contributor role to current user for VNet integration permissions
resource "azurerm_role_assignment" "vnet_network_contributor" {
  scope                = data.azurerm_resource_group.vnet_rg.id
  role_definition_name = "Network Contributor"
  principal_id         = data.azurerm_client_config.current.object_id
}

# Add Contributor role to current user for function apps resource group
resource "azurerm_role_assignment" "function_apps_contributor" {
  scope                = module.resource_group.resource_group_id
  role_definition_name = "Contributor"
  principal_id         = data.azurerm_client_config.current.object_id
}

# ===================================================
# Sub-Compositions
# ===================================================

# Key Vault for service-option-api
module "key_vault_service_option_api" {
  source = "../keyvault"

  key_vault_name      = substr("serviceoption-api-${var.environment}-kv", 0, 24)
  resource_group_name = module.resource_group_service_option_api.resource_group_name
  location            = var.location
  tenant_id           = var.tenant_id

  sku_name                        = "standard"
  enabled_for_disk_encryption     = true
  enabled_for_deployment          = true
  enabled_for_template_deployment = true
  soft_delete_retention_days      = 7
  purge_protection_enabled        = true

  #FINAL WORKING NETWORK ACLS
  network_acls = {
    default_action             = "Allow"         # Allow portal UI
    bypass                     = "AzureServices" # Trusted Microsoft services
    ip_rules                   = []
    virtual_network_subnet_ids = []
  }

  # Access Policies for Key Vault
  access_policies = [
    {
      tenant_id = data.azurerm_client_config.current.tenant_id
      object_id = data.azurerm_client_config.current.object_id
      permissions = {
        secrets      = ["get", "list", "set", "delete"]
        keys         = []
        certificates = []
      }
    }
  ]

  application_name  = "service-option-api Key Vault"
  entity            = var.entity
  department        = var.department
  audience          = var.audience
  environment       = var.environment
  technical_contact = var.technical_contact
  business_contact  = var.business_contact
  iac               = "Terraform"
  is_public         = "false"

  tags = var.tags
}


# Container Registry
module "container_registry" {
  source = "../core/container-registry"

  application_name = "Digital Integrations Container Registry"
  environment      = var.environment
  resource_group_name = module.resource_group.resource_group_name
  location         = var.location

  container_registry_sku = var.container_registry_sku
  registry_name_prefix  = "digitalintegrations"

  entity           = var.entity
  department       = var.department
  audience         = var.audience
  technical_contact = var.technical_contact
  business_contact  = var.business_contact

  # New configuration options
  enable_vulnerability_assessment = true  # Enabled for security (new default)
  enable_content_trust           = true  # Enabled for security (new default)
  enable_quarantine_policy       = false  # Disabled for dev environment
  enable_geo_replication         = false  # Disabled for dev environment
  enable_private_endpoint        = false  # Disabled for dev environment (enable for production)
  enable_monitoring              = true   # Enabled for dev environment
  monitoring_action_group_ids    = []

  # Additional tags
  tags = var.tags
}

# Container Registry for service-option-api
module "container_registry_service_option_api" {
  source = "../core/container-registry"

  application_name = "Service Option Api Container Registry"
  environment      = var.environment
  resource_group_name = module.resource_group_service_option_api.resource_group_name
  location         = var.location

  container_registry_sku = var.container_registry_sku
  registry_name_prefix  = "serviceoptionapi"
  admin_enabled         = true  # Enable admin credentials for pipeline authentication

  entity           = var.entity
  department       = var.department
  audience         = var.audience
  technical_contact = var.technical_contact
  business_contact  = var.business_contact

  # New configuration options
  enable_vulnerability_assessment = true  # Enabled for security (new default)
  enable_content_trust           = true  # Enabled for security (new default)
  enable_quarantine_policy       = false  # Disabled for dev environment
  enable_geo_replication         = false  # Disabled for dev environment
  enable_private_endpoint        = false  # Disabled for dev environment (enable for production)
  enable_monitoring              = true   # Enabled for dev environment
  monitoring_action_group_ids    = []

  # Additional tags
  tags = var.tags
}

# ===================================================
# GitHub Actions OIDC Authentication
# Flexible configuration for any Azure resource (ACR, Key Vault, Storage, etc.)
# ===================================================

# Local values to merge user-provided configurations with default configurations
locals {
  # Default OIDC configurations that reference module outputs
  # These are automatically enabled. Override in terraform.tfvars if needed.
  default_oidc_configurations = {
    # Configuration for service-options-api repository → container_registry_service_option_api
    "service-options-api-acr" = {
      github_repository   = "ACMEEnterprises/service-options-api"
      github_branch       = "master"  # Specific branch - Azure federated credentials require exact match or specific patterns
      github_environment  = ""  # Empty = all environments
      target_resource_id  = module.container_registry_service_option_api.container_registry_id
      target_resource_name = module.container_registry_service_option_api.container_registry_name
      roles               = ["AcrPull", "AcrPush"]
      resource_group_name = module.resource_group_service_option_api.resource_group_name
    }
  }
  
  # Merge user-provided configurations with defaults
  # User configurations override defaults if they have the same key
  github_oidc_configurations = merge(
    local.default_oidc_configurations,
    var.github_oidc_configurations
  )
}

# User-assigned managed identities for GitHub Actions (one per configuration)
resource "azurerm_user_assigned_identity" "github_oidc" {
  for_each = local.github_oidc_configurations

  name                = "github-oidc-${replace(each.value.target_resource_name, " ", "-")}-${var.environment}-identity"
  resource_group_name = each.value.resource_group_name
  location            = var.location

  tags = merge({
    "Application Name"  = "GitHub Actions OIDC Identity"
    "Environment"       = var.environment
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
    "Purpose"           = "GitHub Actions OIDC Authentication"
    "Target Resource"   = each.value.target_resource_name
    "GitHub Repository" = each.value.github_repository
  }, var.tags)
}

# Local values to construct GitHub OIDC subject claims
locals {
  # Construct subject claim for each configuration
  # Azure federated identity credentials support wildcards (*) for flexible matching
  github_oidc_subjects = {
    for key, config in local.github_oidc_configurations : key => (
      config.github_environment != "" && config.github_branch != "" ? "repo:${config.github_repository}:environment:${config.github_environment}:ref:refs/heads/${config.github_branch}" :
      config.github_environment != "" && config.github_branch == "" ? "repo:${config.github_repository}:environment:${config.github_environment}:ref:refs/heads/*" :
      config.github_environment == "" && config.github_branch != "" ? "repo:${config.github_repository}:ref:refs/heads/${config.github_branch}" :
      "repo:${config.github_repository}:ref:refs/heads/*"
    )
  }
}

# Federated identity credentials for GitHub OIDC
resource "azurerm_federated_identity_credential" "github_oidc" {
  for_each = local.github_oidc_configurations

  name                = "github-oidc-${replace(replace(each.value.github_repository, "/", "-"), "_", "-")}"
  resource_group_name  = each.value.resource_group_name
  parent_id            = azurerm_user_assigned_identity.github_oidc[each.key].id
  issuer               = "https://token.actions.githubusercontent.com"
  audience             = ["api://AzureADTokenExchange"]
  subject              = local.github_oidc_subjects[each.key]
}

# Role assignments for each configuration
resource "azurerm_role_assignment" "github_oidc" {
  for_each = {
    for pair in flatten([
      for config_key, config in local.github_oidc_configurations : [
        for role in config.roles : {
          key              = "${config_key}-${role}"
          config_key       = config_key
          role             = role
          scope            = config.target_resource_id
          principal_id     = azurerm_user_assigned_identity.github_oidc[config_key].principal_id
        }
      ]
    ]) : pair.key => pair
  }

  scope                = each.value.scope
  role_definition_name = each.value.role
  principal_id         = each.value.principal_id
  # Explicit dependency to ensure managed identity is fully created before role assignment
  depends_on = [
    azurerm_user_assigned_identity.github_oidc,
    azurerm_federated_identity_credential.github_oidc
  ]
}




# Monitoring (Consolidated)
module "monitoring" {
  source = "../monitoring"

  application_name = "Digital Integrations Monitoring"
  environment      = var.environment
  resource_group_name = module.resource_group.resource_group_name
  location         = var.location
  entity           = var.entity
  department       = var.department
  audience         = var.audience
  technical_contact = var.technical_contact
  business_contact  = var.business_contact

  enable_auto_alerts = var.enable_auto_alerts

  # Additional tags
  tags = var.tags
}

# Service Bus
module "service_bus" {
  source = "../messaging/service-bus"

  resource_group_name = module.resource_group.resource_group_name
  location         = var.location

  service_bus_sku = var.service_bus_sku

  application_name = "Digital Integrations Service Bus"
  entity = var.entity
  environment      = var.environment
  department = var.department
  audience = var.audience
  technical_contact = var.technical_contact
  business_contact = var.business_contact

  # New configuration options
  enable_private_endpoint        = false  # Disabled for dev environment (enable for production)
  enable_partitioning            = false  # Disabled for dev environment
  enable_session_support         = false  # Disabled for dev environment
  enable_duplicate_detection     = false  # Disabled for dev environment
  enable_monitoring              = true   # Enabled for dev environment
  enable_managed_identity        = true   # Enabled for dev environment
  enable_shared_access_policies  = false  # Disabled for dev environment
  enable_network_rules           = false  # Disabled for dev environment
  monitoring_action_group_ids    = []

  # Additional tags
  tags = var.tags
}

# Storage Accounts
module "storage" {
  source = "../data/storage"

  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  # Governance tags
  entity            = var.entity
  department        = var.department
  audience          = var.audience
  environment       = var.environment
  technical_contact = var.technical_contact
  business_contact  = var.business_contact



  # New configuration options
  enable_private_endpoint        = true   # Enabled now that we use local DNS zones
  enable_advanced_threat_protection = true  # Enabled for security (new default)
  enable_point_in_time_restore   = false  # Disabled for dev environment
  enable_immutable_storage       = false  # Disabled for dev environment
  enable_hierarchical_namespace  = false  # Disabled for dev environment
  enable_large_file_shares       = false  # Disabled for dev environment
  enable_monitoring              = true   # Enabled for dev environment
  monitoring_action_group_ids    = []

  # Additional tags
  tags = var.tags
}

# PostgreSQL Database
module "postgresql" {
  source = "../data/postgresql"

  resource_group_name = module.resource_group.resource_group_name
  location         = var.location
  
  application_name = "Digital Integrations PostgreSQL"
  audience   = var.audience
  department = var.department
  entity     = var.entity
  environment      = var.environment
  business_contact = var.business_contact
  technical_contact = var.technical_contact

  enable_postgresql        = var.enable_postgresql
  postgresql_sku           = var.postgresql_sku
  postgresql_storage_mb    = var.postgresql_storage_mb
  postgresql_public_access = var.postgresql_public_access
  postgresql_version       = var.postgresql_version

  postgresql_admin_password      = var.postgresql_admin_password

  # New configuration options
  enable_private_endpoint        = false  # Disabled for dev environment (enable for production)
  enable_high_availability       = false  # Disabled for dev environment (enable for production)
  enable_audit_logging           = true   # Enabled for security (new default)
  enable_query_store             = false  # Disabled for dev environment
  enable_monitoring              = true   # Enabled for dev environment
  monitoring_action_group_ids    = []

  # Name overrides
  server_name = "digital-integrations-${var.environment}-psql"
  databases = {
    "digitalintegrations" = {
      name      = "digitalintegrations"
      charset   = "UTF8"
      collation = "en_US.utf8"
    }
  }

  # Additional tags
  tags = var.tags
}

# PostgreSQL Database for service-option-api
module "postgresql_service_option_api" {
  source = "../data/postgresql"
  resource_group_name = module.resource_group_service_option_api.resource_group_name
  location         = var.location
  application_name = "service-option-api"
  audience   = var.audience
  department = var.department
  entity     = var.entity
  environment      = var.environment
  business_contact = var.business_contact
  technical_contact = var.technical_contact
  enable_postgresql        = var.enable_postgresql
  postgresql_sku           = var.postgresql_sku
  postgresql_storage_mb    = var.postgresql_storage_mb
  postgresql_public_access = var.postgresql_public_access
  postgresql_version       = var.postgresql_version
  postgresql_admin_password      = var.postgresql_admin_password
  # Private endpoint and features (match existing posture)
  enable_private_endpoint        = false
  enable_high_availability       = false
  enable_audit_logging           = true
  enable_query_store             = false
  enable_monitoring              = true
  monitoring_action_group_ids    = []
  # Name overrides
  server_name = "digital-integrations-service-option-api-${var.environment}-psql"
  databases = {
    "digitalintegrations" = {
      name      = "digitalintegrations"
      charset   = "UTF8"
      collation = "en_US.utf8"
    }
  }
  # Additional tags
  tags = var.tags
}

# Container Apps - COMMENTED OUT
# module "container_apps" {
#   source = "../compute/container-apps"
#
#   application_name = "Digital Integrations Container Apps"
#   environment      = var.environment
#   department       = var.department
#   audience         = var.audience
#   technical_contact = var.technical_contact
#   business_contact  = var.business_contact
#   entity           = var.entity
#   resource_group_name = module.resource_group.resource_group_name
#   location         = var.location
#   subscription_id  = var.subscription_id
#
#   log_analytics_workspace_id     = module.monitoring.log_analytics_workspace_id
#   container_registry_login_server = try(module.container_registry.container_registry_login_server, null)
#   container_registry_id          = try(module.container_registry.container_registry_id, null)
#   key_vault_id                   = module.key_vault.key_vault_id
#
#   enable_auto_monitoring     = true
#   enable_monitoring_alerts   = var.enable_auto_alerts
#   monitoring_action_group_ids = []
#
#   # New configuration options
#   enable_monitoring              = true   # Enabled for dev environment
#   enable_logging                 = true   # Enabled for dev environment
#   enable_metrics                 = true   # Enabled for dev environment
#   enable_security_scanning       = true   # Enabled for security (new default)
#   enable_vulnerability_assessment = true   # Enabled for security (new default)
#   enable_auto_scaling            = true   # Enabled for dev environment
#
#   # Additional tags
#   tags = var.tags
#
#   # Application-specific environment variables
#   queue_wrapper_environment_variables = {
#     "API_KEY" = var.queue_wrapper_secrets["api_key"],
#     "AZURE_SERVICE_BUS_CONNECTION_STRING" = module.service_bus.service_bus_connection_strings.primary_send,
#     "QUEUE_PROVIDER_TYPE" = var.queue_wrapper_env_vars["queue_provider_type"],
#     "LOG_LEVEL" = var.queue_wrapper_env_vars["log_level"]
#   }
#
#   # Container image configuration
#   queue_wrapper_api_image = var.queue_wrapper_api_image
#
#   # Explicit dependency to ensure container registry is created/updated before container apps
#   depends_on = [module.container_registry]
#
# }

# Function Apps
module "function_apps" {
  source = "../compute/function-apps"

  resource_group_name = module.resource_group.resource_group_name
  location            = var.location
  environment         = var.environment
  subscription_id     = var.subscription_id

  # Governance tags
  entity            = var.entity
  department        = var.department
  audience          = var.audience
  technical_contact = var.technical_contact
  business_contact  = var.business_contact

  service_bus_listen_connection_string = module.service_bus.listen_connection_string
  service_bus_connection_name          = var.service_bus_connection_name
  service_bus_namespace_id             = module.service_bus.service_bus_namespace_id
  container_registry_id                = module.container_registry.container_registry_id

  enable_auto_monitoring     = true
  enable_monitoring_alerts   = var.enable_auto_alerts
  monitoring_action_group_ids = []

  application_insights_key = module.monitoring.function_insights_instrumentation_key

  # Storage account information
  test_queue_trigger_storage = module.storage.function_storage_accounts["test-queue-trigger"]
  azure_test_storage         = module.storage.function_storage_accounts["azure-test"]

  log_analytics_workspace_id = module.monitoring.log_analytics_workspace_id

  # Function app environment variables from GitHub Actions
  test_queue_trigger_function_env_vars = var.test_queue_trigger_function_env_vars

  depends_on = [module.storage, module.service_bus]

  # Additional tags
  tags = var.tags

  # adding comment to trigger a build
} 
