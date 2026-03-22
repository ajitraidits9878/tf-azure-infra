

# Generate unique suffix for function app name
resource "random_string" "function_suffix" {
  length  = var.name_suffix_length
  special = false
  upper   = false
}

# Data source to get storage account details
data "azurerm_storage_account" "function_storage" {
  name                = var.storage_account_name
  resource_group_name = var.storage_resource_group_name
}

# Linux App Service Plan
resource "azurerm_service_plan" "app_service_plan" {
  name                = "${var.function_app_name}${random_string.function_suffix.result}-plan"
  resource_group_name = var.resource_group_name
  location            = var.location
  sku_name           = var.sku_name
  os_type            = var.os_type

  tags = merge({
    "Application Name"  = var.application_name
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Environment"       = var.environment
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
}

# Linux Function App
resource "azurerm_linux_function_app" "linux_function_app" {
  name                       = "${var.function_app_name}${random_string.function_suffix.result}"
  resource_group_name        = var.resource_group_name
  location                   = var.location
  service_plan_id           = azurerm_service_plan.app_service_plan.id
  storage_account_name       = var.storage_account_name
  storage_uses_managed_identity = var.enable_managed_identity
  storage_account_access_key = var.storage_account_access_key

  dynamic "identity" {
    for_each = var.enable_managed_identity ? [1] : []
    content {
      type         = "UserAssigned"
      identity_ids = var.identity_ids
    }
  }

  site_config {
    application_stack {
      python_version = var.python_version
    }
    application_insights_connection_string = var.application_insights_connection_string
    application_insights_key                = var.application_insights_key
  }

  app_settings = var.additional_app_settings

  dynamic "connection_string" {
    for_each = var.connection_strings
    content {
      name  = connection_string.value.name
      value = connection_string.value.value
      type  = connection_string.value.type
    }
  }

  lifecycle {
    ignore_changes = [
      site_config[0].application_insights_key,
      storage_account_access_key
      # app_settings["WEBSITE_RUN_FROM_PACKAGE"]
    ]
  }

  tags = merge({
    "Application Name"  = var.application_name
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Environment"       = var.environment
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
}
