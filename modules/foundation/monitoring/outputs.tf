output "log_analytics_workspace_ids" {
  description = "Map of Log Analytics workspace IDs"
  value       = { for k, v in azurerm_log_analytics_workspace.log_analytics_workspace_manual : k => v.id }
}

output "log_analytics_workspace_names" {
  description = "Map of Log Analytics workspace names"
  value       = { for k, v in azurerm_log_analytics_workspace.log_analytics_workspace_manual : k => v.name }
}

output "application_insights_ids" {
  description = "Map of Application Insights IDs"
  value       = { for k, v in azurerm_application_insights.application_insights_manual : k => v.id }
}

output "application_insights_names" {
  description = "Map of Application Insights names"
  value       = { for k, v in azurerm_application_insights.application_insights_manual : k => v.name }
}

output "application_insights_instrumentation_keys" {
  description = "Map of Application Insights instrumentation keys"
  value       = { for k, v in azurerm_application_insights.application_insights_manual : k => v.instrumentation_key }
  sensitive   = true
}

output "application_insights_connection_strings" {
  description = "Map of Application Insights connection strings"
  value       = { for k, v in azurerm_application_insights.application_insights_manual : k => v.connection_string }
  sensitive   = true
}

output "metric_alert_ids" {
  description = "Map of metric alert IDs"
  value       = { for k, v in azurerm_monitor_metric_alert.monitor_metric_alert : k => v.id }
}

output "action_group_ids" {
  description = "Map of action group IDs"
  value       = { for k, v in azurerm_monitor_action_group.monitor_action_group : k => v.id }
}

output "action_group_names" {
  description = "Map of action group names"
  value       = { for k, v in azurerm_monitor_action_group.monitor_action_group : k => v.name }
}

# Auto-monitoring outputs
output "auto_log_analytics_workspace_id" {
  description = "Auto-created Log Analytics workspace ID"
  value       = var.enable_auto_monitoring && var.create_auto_workspace && length(azurerm_log_analytics_workspace.log_analytics_workspace_auto) > 0 ? azurerm_log_analytics_workspace.log_analytics_workspace_auto[0].id : null
}

output "auto_log_analytics_workspace_name" {
  description = "Auto-created Log Analytics workspace name"
  value       = var.enable_auto_monitoring && var.create_auto_workspace && length(azurerm_log_analytics_workspace.log_analytics_workspace_auto) > 0 ? azurerm_log_analytics_workspace.log_analytics_workspace_auto[0].name : null
}

output "function_insights_id" {
  description = "Function App Application Insights ID"
  value       = var.enable_auto_monitoring && var.create_function_insights ? azurerm_application_insights.application_insights_function[0].id : null
}

output "function_insights_instrumentation_key" {
  description = "Function App Application Insights instrumentation key"
  value       = var.enable_auto_monitoring && var.create_function_insights ? azurerm_application_insights.application_insights_function[0].instrumentation_key : null
  sensitive   = true
}

output "function_insights_connection_string" {
  description = "Function App Application Insights connection string"
  value       = var.enable_auto_monitoring && var.create_function_insights ? azurerm_application_insights.application_insights_function[0].connection_string : null
  sensitive   = true
}

output "web_insights_id" {
  description = "Web App/Container App Application Insights ID"
  value       = var.enable_auto_monitoring && var.create_web_insights ? azurerm_application_insights.application_insights_web[0].id : null
}

output "web_insights_instrumentation_key" {
  description = "Web App/Container App Application Insights instrumentation key"
  value       = var.enable_auto_monitoring && var.create_web_insights ? azurerm_application_insights.application_insights_web[0].instrumentation_key : null
  sensitive   = true
}

output "web_insights_connection_string" {
  description = "Web App/Container App Application Insights connection string"
  value       = var.enable_auto_monitoring && var.create_web_insights ? azurerm_application_insights.application_insights_web[0].connection_string : null
  sensitive   = true
}

# Monitoring integration helper
output "monitoring_config" {
  description = "Complete monitoring configuration for easy consumption by compute modules"
  value = var.enable_auto_monitoring ? {
    log_analytics_workspace_id = local.effective_log_analytics_workspace_id
    log_analytics_workspace_name = var.create_auto_workspace && length(azurerm_log_analytics_workspace.log_analytics_workspace_auto) > 0 ? azurerm_log_analytics_workspace.log_analytics_workspace_auto[0].name : null
    
    function_app_monitoring = var.create_function_insights ? {
      application_insights_id               = azurerm_application_insights.application_insights_function[0].id
      application_insights_name             = azurerm_application_insights.application_insights_function[0].name
      application_insights_instrumentation_key = azurerm_application_insights.application_insights_function[0].instrumentation_key
      application_insights_connection_string   = azurerm_application_insights.application_insights_function[0].connection_string
    } : null
    
    web_app_monitoring = var.create_web_insights ? {
      application_insights_id               = azurerm_application_insights.application_insights_web[0].id
      application_insights_name             = azurerm_application_insights.application_insights_web[0].name  
      application_insights_instrumentation_key = azurerm_application_insights.application_insights_web[0].instrumentation_key
      application_insights_connection_string   = azurerm_application_insights.application_insights_web[0].connection_string
    } : null
  } : null
  sensitive = true
}

# Tags output
output "tags" {
  description = "Final merged tags applied to all resources"
  value       = var.tags
} 