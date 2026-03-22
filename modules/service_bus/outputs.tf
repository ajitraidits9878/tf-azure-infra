output "service_bus_id" {
  description = "The ID of the Service Bus namespace"
  value       = azurerm_servicebus_namespace.namespace.id
}

output "service_bus_name" {
  description = "The name of the Service Bus namespace"
  value       = azurerm_servicebus_namespace.namespace.name
}

output "primary_send_connection_string" {
  description = "The primary connection string for the Service Bus namespace"
  value       = azurerm_servicebus_namespace_authorization_rule.send_policy.primary_connection_string
  sensitive   = true
}

output "listen_connection_string" {
  description = "The listen-only connection string for the Service Bus namespace"
  value       = azurerm_servicebus_namespace_authorization_rule.listen_policy.primary_connection_string
  sensitive   = true
}

output "queue_listen_connection_strings" {
  description = "Map of queue names to their listen-only connection strings"
  value       = { for k, v in azurerm_servicebus_queue_authorization_rule.queue_listen_auth : k => v.primary_connection_string }
  sensitive   = true
}

output "queue_send_connection_strings" {
  description = "Map of queue names to their send-only connection strings"
  value       = { for k, v in azurerm_servicebus_queue_authorization_rule.queue_send_auth : k => v.primary_connection_string }
  sensitive   = true
}

output "queue_ids" {
  description = "Map of queue names to their IDs"
  value       = { for k, v in azurerm_servicebus_queue.queues : k => v.id }
}

output "queue_names" {
  description = "Map of queue keys to their names"
  value       = { for k, v in azurerm_servicebus_queue.queues : k => v.name }
}

# ===================================================
# Enhanced Feature Outputs
# ===================================================

output "managed_identity_principal_id" {
  description = "The principal ID of the managed identity (if enabled)"
  value       = var.enable_managed_identity ? azurerm_servicebus_namespace.namespace.identity[0].principal_id : null
}

output "managed_identity_tenant_id" {
  description = "The tenant ID of the managed identity (if enabled)"
  value       = var.enable_managed_identity ? azurerm_servicebus_namespace.namespace.identity[0].tenant_id : null
}

output "private_endpoint_id" {
  description = "The ID of the private endpoint (if enabled)"
  value       = var.enable_private_endpoint && var.private_endpoint_subnet_id != null ? azurerm_private_endpoint.service_bus_private_endpoint[0].id : null
}

output "private_endpoint_ip_address" {
  description = "The IP address of the private endpoint (if enabled)"
  value       = var.enable_private_endpoint && var.private_endpoint_subnet_id != null ? azurerm_private_endpoint.service_bus_private_endpoint[0].private_service_connection[0].private_ip_address : null
}

output "shared_access_policy_connection_strings" {
  description = "Map of shared access policy names to their connection strings (if enabled)"
  value       = var.enable_shared_access_policies ? { for k, v in azurerm_servicebus_namespace_authorization_rule.shared_access_policies : k => v.primary_connection_string } : {}
  sensitive   = true
}

output "shared_access_policy_keys" {
  description = "Map of shared access policy names to their primary keys (if enabled)"
  value       = var.enable_shared_access_policies ? { for k, v in azurerm_servicebus_namespace_authorization_rule.shared_access_policies : k => v.primary_key } : {}
  sensitive   = true
} 