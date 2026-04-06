# Monitoring Composition Outputs

# Log Analytics Workspace
output "log_analytics_workspace_id" {
  description = "The ID of the Log Analytics workspace"
  value       = module.monitoring.auto_log_analytics_workspace_id
}

output "log_analytics_workspace_name" {
  description = "The name of the Log Analytics workspace"
  value       = module.monitoring.auto_log_analytics_workspace_name
}

# Function App Application Insights
output "function_insights_id" {
  description = "The Function App Application Insights resource ID"
  value       = module.monitoring.function_insights_id
}

output "function_insights_instrumentation_key" {
  description = "The Function App Application Insights instrumentation key"
  value       = module.monitoring.function_insights_instrumentation_key
  sensitive   = true
}

output "function_insights_connection_string" {
  description = "The Function App Application Insights connection string"
  value       = module.monitoring.function_insights_connection_string
  sensitive   = true
}

# Web App/Container App Application Insights
output "web_insights_id" {
  description = "The Web App/Container App Application Insights resource ID"
  value       = module.monitoring.web_insights_id
}

output "web_insights_instrumentation_key" {
  description = "The Web App/Container App Application Insights instrumentation key"
  value       = module.monitoring.web_insights_instrumentation_key
  sensitive   = true
}

output "web_insights_connection_string" {
  description = "The Web App/Container App Application Insights connection string"
  value       = module.monitoring.web_insights_connection_string
  sensitive   = true
}

# Monitoring configuration for easy consumption by compute modules
output "monitoring_config" {
  description = "Complete monitoring configuration for easy consumption by compute modules"
  value       = module.monitoring.monitoring_config
} 