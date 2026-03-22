# Centralized tagging using foundation module
# module "tags" {
#   source = "../tags"
# 
#   tags = var.tags
# }

# Auto-create Log Analytics workspace only if explicitly requested
resource "azurerm_log_analytics_workspace" "log_analytics_workspace_auto" {
  count = var.create_auto_workspace && var.enable_auto_monitoring ? 1 : 0

  name                = var.auto_workspace_name != null ? var.auto_workspace_name : "${var.environment}-log-analytics"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = var.auto_workspace_sku
  retention_in_days   = var.auto_retention_days

  tags = merge({
    "Application Name"  = var.application_name
    "Environment"       = var.environment
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
}

# Helper local to select the workspace ID (global or auto)
locals {
  effective_log_analytics_workspace_id = var.log_analytics_workspace_id != null ? var.log_analytics_workspace_id : (
    var.create_auto_workspace && var.enable_auto_monitoring && length(azurerm_log_analytics_workspace.log_analytics_workspace_auto) > 0 ? 
    azurerm_log_analytics_workspace.log_analytics_workspace_auto[0].id : null
  )
}

# Use the effective workspace ID everywhere below
resource "azurerm_application_insights" "application_insights_function" {
  count = var.enable_auto_monitoring && var.create_function_insights ? 1 : 0

  name                = var.function_insights_name != null ? var.function_insights_name : "${var.environment}-func-insights"
  location            = var.location
  resource_group_name = var.resource_group_name
  workspace_id        = local.effective_log_analytics_workspace_id
  application_type    = "web"

  tags = merge({
    "Application Name"  = var.application_name
    "Environment"       = var.environment
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
}

resource "azurerm_application_insights" "application_insights_web" {
  count = var.enable_auto_monitoring && var.create_web_insights ? 1 : 0

  name                = var.web_insights_name != null ? var.web_insights_name : "${var.environment}-web-insights"
  location            = var.location
  resource_group_name = var.resource_group_name
  workspace_id        = local.effective_log_analytics_workspace_id
  application_type    = "web"

  tags = merge({
    "Application Name"  = var.application_name
    "Environment"       = var.environment
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
}

# Manual Log Analytics workspaces (backward compatibility)
resource "azurerm_log_analytics_workspace" "log_analytics_workspace_manual" {
  for_each = var.log_analytics_workspaces

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  sku                 = each.value.sku
  retention_in_days   = each.value.retention_in_days

  tags = merge({
    "Application Name"  = var.application_name
    "Environment"       = var.environment
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
}

# Manual Application Insights (backward compatibility)
resource "azurerm_application_insights" "application_insights_manual" {
  for_each = var.application_insights

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  workspace_id        = (
    each.value.workspace_id != null ? each.value.workspace_id :
    each.value.workspace_key != null ? azurerm_log_analytics_workspace.log_analytics_workspace_manual[each.value.workspace_key].id :
    null
  )
  application_type    = each.value.application_type

  tags = merge({
    "Application Name"  = var.application_name
    "Environment"       = var.environment
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
}

# Alert rules for monitoring
resource "azurerm_monitor_metric_alert" "monitor_metric_alert" {
  for_each = var.metric_alerts

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  scopes              = each.value.scopes
  description         = each.value.description
  severity            = each.value.severity
  frequency           = each.value.frequency
  window_size         = each.value.window_size

  criteria {
    metric_namespace = each.value.criteria.metric_namespace
    metric_name      = each.value.criteria.metric_name
    aggregation      = each.value.criteria.aggregation
    operator         = each.value.criteria.operator
    threshold        = each.value.criteria.threshold
  }

  dynamic "action" {
    for_each = each.value.actions
    content {
      action_group_id = action.value.action_group_id
    }
  }

  tags = merge({
    "Application Name"  = var.application_name
    "Environment"       = var.environment
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
}

# Action groups for alert notifications
resource "azurerm_monitor_action_group" "monitor_action_group" {
  for_each = var.action_groups

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  short_name          = each.value.short_name

  dynamic "email_receiver" {
    for_each = each.value.email_receivers
    content {
      name          = email_receiver.value.name
      email_address = email_receiver.value.email_address
    }
  }

  dynamic "webhook_receiver" {
    for_each = each.value.webhook_receivers
    content {
      name        = webhook_receiver.value.name
      service_uri = webhook_receiver.value.service_uri
    }
  }

  tags = merge({
    "Application Name"  = var.application_name
    "Environment"       = var.environment
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
}

# Auto-configure diagnostics for App Service Plans (Function Apps)
# NOTE: This diagnostic setting has been removed due to dependency issues
# with resource attributes that cannot be determined until apply.
# Consider configuring diagnostics manually or through a separate module.

# Auto-create basic alerting for critical metrics
resource "azurerm_monitor_metric_alert" "monitor_metric_alert_function_errors" {
  count = var.enable_auto_monitoring && var.create_function_insights && var.enable_auto_alerts ? 1 : 0

  name                = "${var.environment}-function-errors"
  resource_group_name = var.resource_group_name
  scopes              = [azurerm_application_insights.application_insights_function[0].id]
  description         = "Alert when function app error rate is high"
  severity            = 2
  frequency           = "PT1M"
  window_size         = "PT5M"
  enabled             = true

  criteria {
    metric_namespace = "Microsoft.Insights/components"
    metric_name      = "exceptions/count"
    aggregation      = "Count"
    operator         = "GreaterThan"
    threshold        = var.function_error_threshold
  }

  dynamic "action" {
    for_each = var.auto_alert_action_group_ids
    content {
      action_group_id = action.value
    }
  }

  tags = merge({
    "Application Name"  = var.application_name
    "Environment"       = var.environment
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
}

resource "azurerm_monitor_metric_alert" "monitor_metric_alert_function_response_time" {
  count = var.enable_auto_monitoring && var.create_function_insights && var.enable_auto_alerts ? 1 : 0

  name                = "${var.environment}-function-response-time"
  resource_group_name = var.resource_group_name
  scopes              = [azurerm_application_insights.application_insights_function[0].id]
  description         = "Alert when function app response time is high"
  severity            = 3
  frequency           = "PT5M"
  window_size         = "PT15M"
  enabled             = true

  criteria {
    metric_namespace = "Microsoft.Insights/components"
    metric_name      = "requests/duration"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = var.function_response_time_threshold
  }

  dynamic "action" {
    for_each = var.auto_alert_action_group_ids
    content {
      action_group_id = action.value
    }
  }

  tags = merge({
    "Application Name"  = var.application_name
    "Environment"       = var.environment
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
} 