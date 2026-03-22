# Log Analytics Module Outputs

output "id" {
  description = "The Log Analytics workspace ID"
  value       = azurerm_log_analytics_workspace.main.id
}

output "name" {
  description = "The Log Analytics workspace name"
  value       = azurerm_log_analytics_workspace.main.name
}

output "workspace_id" {
  description = "The Log Analytics workspace ID (alias for id)"
  value       = azurerm_log_analytics_workspace.main.id
}

output "primary_shared_key" {
  description = "The Primary shared key for the Log Analytics workspace"
  value       = azurerm_log_analytics_workspace.main.primary_shared_key
  sensitive   = true
}

output "secondary_shared_key" {
  description = "The Secondary shared key for the Log Analytics workspace"
  value       = azurerm_log_analytics_workspace.main.secondary_shared_key
  sensitive   = true
}



output "sku" {
  description = "The SKU of the Log Analytics workspace"
  value       = azurerm_log_analytics_workspace.main.sku
}

output "retention_in_days" {
  description = "The workspace data retention in days"
  value       = azurerm_log_analytics_workspace.main.retention_in_days
} 