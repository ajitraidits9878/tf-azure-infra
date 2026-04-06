# Function Apps Sub-Composition
# This module manages all function apps for the platform

# ===================================================
# Data Sources
# ===================================================

data "azurerm_client_config" "current" {}

data "azurerm_resource_group" "main" {
  name = var.resource_group_name
}

# ===================================================
# Identity for Function Apps
# ===================================================

module "test_queue_trigger_identity" {
  source = "../../../modules/foundation/identity"

  identity_name       = "test-queue-trigger-function-dev-identity"
  resource_group_name = var.resource_group_name
  location            = var.location
  tags = merge({
    "Application Name"  = "Test Queue Trigger Function App"
    "Environment"       = var.environment
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)

  federated_credentials = {
    "github-actions" = {
      name     = "github-actions"
      issuer   = "https://token.actions.githubusercontent.com"
      audience = ["api://AzureADTokenExchange"]
      subject  = "repo:ACME-Marketing/test-queue-trigger-dev-function:environment:dev"
    }
  }

  role_assignments = {
    "function_app_contributor" = {
      scope                = "/subscriptions/${var.subscription_id}/resourceGroups/${var.resource_group_name}"
      role_definition_name = "Contributor"
    }
    "storage_account_contributor" = {
      scope                = var.test_queue_trigger_storage.storage_account_id
      role_definition_name = "Contributor"
    }
    "service_bus_data_receiver" = {
      scope                = var.service_bus_namespace_id
      role_definition_name = "Azure Service Bus Data Receiver"
    }
  }
}

module "azure_test_identity" {
  source = "../../../modules/foundation/identity"

  identity_name       = "azure-test-function-identity"
  resource_group_name = var.resource_group_name
  location            = var.location
  tags = merge({
    "Application Name"  = "Azure Test Function App"
    "Environment"       = var.environment
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)

  federated_credentials = {
    "github-actions" = {
      name     = "github-actions"
      issuer   = "https://token.actions.githubusercontent.com"
      audience = ["api://AzureADTokenExchange"]
      subject  = "repo:ACME-Marketing/azure-test-function:ref:refs/heads/master"
    }
  }

  role_assignments = {
    "function_app_contributor" = {
      scope                = "/subscriptions/${var.subscription_id}/resourceGroups/${var.resource_group_name}"
      role_definition_name = "Contributor"
    }
    "storage_account_contributor" = {
      scope                = var.azure_test_storage.storage_account_id
      role_definition_name = "Contributor"
    }
    "service_bus_data_receiver" = {
      scope                = var.service_bus_namespace_id
      role_definition_name = "Azure Service Bus Data Receiver"
    }
  }
}

# ===================================================
# Monitoring for Function Apps - COMMENTED OUT TO USE GLOBAL MONITORING
# ===================================================

# module "test_queue_trigger_monitoring" {
#   source = "../../../modules/foundation/monitoring"
# 
#   log_analytics_workspace_id = var.log_analytics_workspace_id
#   enable_auto_monitoring     = var.enable_monitoring_alerts
#   create_auto_workspace      = false  # Global workspace is provided
#   environment                = var.environment
#   location                   = var.location
#   resource_group_name        = var.resource_group_name
#   tags = merge({
#     "Application Name"  = "Test Queue Trigger Function App"
#     "Entity"            = var.entity
#     "Department"        = var.department
#     "Audience"          = var.audience
#     "Technical Contact" = var.technical_contact
#     "Business Contact"  = var.business_contact
#   }, var.tags)
# 
#   create_function_insights   = true
#   create_web_insights        = false
#   enable_auto_alerts         = var.enable_monitoring_alerts
#   auto_alert_action_group_ids = var.monitoring_action_group_ids
# }
# 
# module "azure_test_monitoring" {
#   source = "../../../modules/foundation/monitoring"
# 
#   log_analytics_workspace_id = var.log_analytics_workspace_id
#   enable_auto_monitoring     = var.enable_monitoring_alerts
#   create_auto_workspace      = false  # Global workspace is provided
#   environment                = var.environment
#   location                   = var.location
#   resource_group_name        = var.resource_group_name
#   tags = merge({
#     "Application Name"  = "Azure Test Function App"
#     "Entity"            = var.entity
#     "Department"        = var.department
#     "Audience"          = var.audience
#     "Technical Contact" = var.technical_contact
#     "Business Contact"  = var.business_contact
#   }, var.tags)
# 
#   create_function_insights   = true
#   create_web_insights        = false
#   enable_auto_alerts         = var.enable_monitoring_alerts
#   auto_alert_action_group_ids = var.monitoring_action_group_ids
# }

# ===================================================
# Function Apps - Individual Resources
# ===================================================

module "test_queue_trigger_function" {
  source = "../../../modules/compute/function-app"

  function_app_name   = "test-queue-trigger-dev-function"
  resource_group_name = var.resource_group_name
  storage_resource_group_name = "digital-integrations-${var.environment}-rg"
  location            = var.location

  # Runtime configuration
  # runtime_stack   = "python"
  os_type        = "Linux"
  sku_name       = "Y1"
  python_version = "3.11"
  
  # Trigger configuration
  trigger_type                = "servicebus_queue"
  service_bus_connection      = var.service_bus_listen_connection_string
  service_bus_connection_name = var.service_bus_connection_name
  queue_name                  = "test-queue-2"

  # Storage account from main composition
  storage_account_name = var.test_queue_trigger_storage.name
  storage_account_access_key = null

  # Identity configuration - ENABLE MANAGED IDENTITY
  enable_managed_identity = true
  identity_ids = [module.test_queue_trigger_identity.identity_id]

  # Application Insights configuration - Using global monitoring
  application_insights_key = var.application_insights_key
  application_insights_connection_string = null

  application_name = "Test Queue Trigger Function App"
  entity = var.entity
  department = var.department
  audience = var.audience
  technical_contact = var.technical_contact
  business_contact = var.business_contact
  environment = var.environment

  additional_app_settings = {
    # Storage settings
    "AzureWebJobsStorage" = "DefaultEndpointsProtocol=https;AccountName=${var.test_queue_trigger_storage.name};AccountKey=${var.test_queue_trigger_storage.primary_access_key};EndpointSuffix=core.windows.net"
    "AzureWebJobsStorage__accountName" = var.test_queue_trigger_storage.name
    "AzureWebJobsStorage__blobServiceUri" = "https://${var.test_queue_trigger_storage.name}.blob.core.windows.net/"
    "AzureWebJobsStorage__queueServiceUri" = "https://${var.test_queue_trigger_storage.name}.queue.core.windows.net/"
    "AzureWebJobsStorage__tableServiceUri" = "https://${var.test_queue_trigger_storage.name}.table.core.windows.net/"
    "AzureWebJobsStorage__useManagedIdentity" = "true"
    
    # Service Bus settings
    "QueueName" = "test-queue-2"
    "${var.service_bus_connection_name}" = var.service_bus_listen_connection_string
    
    # Function runtime settings
    # "FUNCTIONS_EXTENSION_VERSION" = "~4"
    "WEBSITE_RUN_FROM_PACKAGE" = lookup(var.test_queue_trigger_function_env_vars, "WEBSITE_RUN_FROM_PACKAGE", "") != "" ? lookup(var.test_queue_trigger_function_env_vars, "WEBSITE_RUN_FROM_PACKAGE", "") : "1"
    "SCM_DO_BUILD_DURING_DEPLOYMENT" = "true"
    "ENABLE_ORYX_BUILD" = "true"
    
    # Python V2 Programming Model settings
    "AzureFunctionsJobHost__extensionBundle__version" = "[4.*, 5.0.0)"
    "PYTHON_ISOLATE_WORKER_DEPENDENCIES" = "1"
    "PYTHON_ENABLE_WORKER_EXTENSIONS" = "1"
  }

  # Additional tags
  tags = var.tags

  depends_on = [module.test_queue_trigger_identity]
}

module "azure_test_function" {
  source = "../../../modules/compute/function-app"

  function_app_name   = "azure-test-function"
  resource_group_name = var.resource_group_name
  storage_resource_group_name = "digital-integrations-${var.environment}-rg"
  location            = var.location

  # Runtime configuration
  # runtime_stack   = "python"
  os_type        = "Linux"
  sku_name       = "Y1"
  python_version = "3.11"
  
  # Trigger configuration
  trigger_type                = "servicebus_queue"
  service_bus_connection      = var.service_bus_listen_connection_string
  service_bus_connection_name = var.service_bus_connection_name
  queue_name                  = "test-queue"

  # Storage account from main composition
  storage_account_name = var.azure_test_storage.name
  storage_account_access_key = null

  # Identity configuration - ENABLE MANAGED IDENTITY
  enable_managed_identity = true
  identity_ids = [module.azure_test_identity.identity_id]

  # Application Insights configuration - Using global monitoring
  application_insights_key = var.application_insights_key
  application_insights_connection_string = null

  application_name = "Azure Test Function App"
  entity = var.entity
  department = var.department
  audience = var.audience
  technical_contact = var.technical_contact
  business_contact = var.business_contact
  environment = var.environment

  additional_app_settings = {
    # Storage settings
    "AzureWebJobsStorage" = "DefaultEndpointsProtocol=https;AccountName=${var.azure_test_storage.name};AccountKey=${var.azure_test_storage.primary_access_key};EndpointSuffix=core.windows.net"
    "AzureWebJobsStorage__accountName" = var.azure_test_storage.name
    "AzureWebJobsStorage__blobServiceUri" = "https://${var.azure_test_storage.name}.blob.core.windows.net/"
    "AzureWebJobsStorage__queueServiceUri" = "https://${var.azure_test_storage.name}.queue.core.windows.net/"
    "AzureWebJobsStorage__tableServiceUri" = "https://${var.azure_test_storage.name}.table.core.windows.net/"
    "AzureWebJobsStorage__useManagedIdentity" = "true"
    
    # Service Bus settings
    "QueueName" = "test-queue"
    "${var.service_bus_connection_name}" = var.service_bus_listen_connection_string
    
    # Function runtime settings
    # "FUNCTIONS_EXTENSION_VERSION" = "~4"
    "WEBSITE_RUN_FROM_PACKAGE" = "1"
    "SCM_DO_BUILD_DURING_DEPLOYMENT" = "true"
    "ENABLE_ORYX_BUILD" = "true"
    
    # Python V2 Programming Model settings
    "AzureFunctionsJobHost__extensionBundle__version" = "[4.*, 5.0.0)"
    "PYTHON_ISOLATE_WORKER_DEPENDENCIES" = "1"
    "PYTHON_ENABLE_WORKER_EXTENSIONS" = "1"
  }

  # Additional tags
  tags = var.tags

  depends_on = [module.azure_test_identity]
} 
