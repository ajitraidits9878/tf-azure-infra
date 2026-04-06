# Container Apps Sub-Composition
# This module manages all container apps and the container app environment for the platform

# ===================================================
# Container Apps Environment
# ===================================================

module "container_app_environment" {
  source = "../../../modules/compute/container-app-environment"

  name                       = "digital-integrations-${var.environment}-env"
  resource_group_name        = var.resource_group_name
  location                   = var.location
  log_analytics_workspace_id = var.log_analytics_workspace_id

  application_name           = "Digital Integrations Container Apps"
  environment                = var.environment
  entity                     = var.entity
  department                 = var.department
  audience                   = var.audience
  technical_contact          = var.technical_contact
  business_contact           = var.business_contact
}

# ===================================================
# Identity for Container Apps
# ===================================================

module "container_app_identity" {
  source = "../../../modules/foundation/identity"

  identity_name       = "queue-wrapper-api-identity"
  resource_group_name = var.resource_group_name
  location            = var.location
  tags = {
    "Application Name"  = "Queue Wrapper API"
    "Environment"       = var.environment
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }

  federated_credentials = {
    "github-actions" = {
      name     = "github-actions"
      issuer   = "https://token.actions.githubusercontent.com"
      audience = ["api://AzureADTokenExchange"]
      subject  = "repo:GoodSamEnterprises/queue-wrapper-api:environment:dev"
    }
  }

role_assignments = merge(
    # ACR role assignments (only if registry is provided)
    var.container_registry_id != null && var.container_registry_id != "" ? {
      "acr_pull" = {
        scope                = var.container_registry_id
        role_definition_name = "AcrPull"
      },
      "acr_push" = {
        scope                = var.container_registry_id
        role_definition_name = "AcrPush"
      }
    } : {},
    # Always required role assignments
    {
      "container_apps_environment_contributor" = {
        scope                = module.container_app_environment.id
        role_definition_name = "Contributor"
      },
      "key_vault_secrets_officer" = {
        scope                = var.key_vault_id
        role_definition_name = "Key Vault Secrets Officer"
      }
    }
  )
}

# ===================================================
# Monitoring for Container Apps
# ===================================================

module "container_app_monitoring" {
  source = "../../../modules/foundation/monitoring"

  log_analytics_workspace_id = var.log_analytics_workspace_id
  enable_auto_monitoring     = var.enable_monitoring_alerts
  create_auto_workspace      = false  # Global workspace is provided
  environment                = var.environment
  location                   = var.location
  resource_group_name        = var.resource_group_name
  tags = merge({
    "Application Name"  = "Queue Wrapper API"
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)

  create_function_insights   = false
  create_web_insights        = true
  enable_auto_alerts         = var.enable_monitoring_alerts
  auto_alert_action_group_ids = var.monitoring_action_group_ids
}

# ===================================================
# Container Apps - Individual Resources
# ===================================================

module "queue_wrapper_api" {
  source = "../../../modules/compute/container-app"

  name                         = "queue-wrapper-api-dev"
  resource_group_name          = var.resource_group_name
  location                     = var.location
  container_app_environment_id = module.container_app_environment.id

  # If registry is not available, use public fallback image to avoid pulling from non-existent ACR
  # Otherwise, use the provided image
  image  = var.container_registry_login_server != null && var.container_registry_login_server != "" ? var.queue_wrapper_api_image : "mcr.microsoft.com/azuredocs/containerapps-helloworld:latest"

  cpu    = 0.25
  memory = "0.5Gi"

  # Registry configuration (only set if registry is provided)
  registry_server = var.container_registry_login_server != null && var.container_registry_login_server != "" ? var.container_registry_login_server : null
  registry_identity_id = var.container_registry_login_server != null && var.container_registry_login_server != "" ? module.container_app_identity.identity_id : null

  # Identity configuration
  identity_ids = [module.container_app_identity.identity_id]

  # Ingress configuration
  ingress_enabled          = true
  ingress_external_enabled = true
  target_port              = 8000

  # Scaling configuration
  min_replicas = 0
  max_replicas = 5

  # Environment variables with monitoring integration
  environment_variables = merge(
    var.environment_variables,
    var.queue_wrapper_environment_variables,
    var.enable_monitoring_alerts ? {
      "APPLICATIONINSIGHTS_CONNECTION_STRING" = module.container_app_monitoring.web_insights_connection_string
      "APPINSIGHTS_INSTRUMENTATIONKEY"       = module.container_app_monitoring.web_insights_instrumentation_key
    } : {}
  )

  # Use specific tag variables
  entity              = var.entity
  department          = var.department
  audience            = var.audience
  technical_contact   = var.technical_contact
  business_contact    = var.business_contact
  environment         = var.environment
  application_name    = "Queue Wrapper API"

  # New configuration options
  enable_monitoring              = var.enable_monitoring
  enable_logging                 = var.enable_logging
  enable_metrics                 = var.enable_metrics
  enable_security_scanning       = var.enable_security_scanning
  enable_vulnerability_assessment = var.enable_vulnerability_assessment
  enable_auto_scaling            = var.enable_auto_scaling
  monitoring_action_group_ids    = var.monitoring_action_group_ids

  # Additional tags
  tags = var.tags

  depends_on = [module.container_app_environment, module.container_app_identity, module.container_app_monitoring]
} 