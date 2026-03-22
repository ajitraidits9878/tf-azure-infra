output "registry_id" {
  description = "The ID of the Container Registry"
  value       = azurerm_container_registry.container_registry.id
}

output "registry_name" {
  description = "The name of the Container Registry"
  value       = azurerm_container_registry.container_registry.name
}

output "login_server" {
  description = "The login server of the Container Registry"
  value       = azurerm_container_registry.container_registry.login_server
}

output "admin_username" {
  description = "The admin username of the Container Registry"
  value       = azurerm_container_registry.container_registry.admin_username
}

output "admin_password" {
  description = "The admin password of the Container Registry"
  value       = azurerm_container_registry.container_registry.admin_password
  sensitive   = true
}

output "identity_principal_id" {
  description = "The principal ID of the system assigned identity"
  value       = try(azurerm_container_registry.container_registry.identity[0].principal_id, null)
}

output "identity_tenant_id" {
  description = "The tenant ID of the system assigned identity"
  value       = try(azurerm_container_registry.container_registry.identity[0].tenant_id, null)
}

output "scope_map_ids" {
  description = "Map of scope map IDs"
  value       = { for k, v in azurerm_container_registry_scope_map.scope_maps : k => v.id }
}

output "token_ids" {
  description = "Map of token IDs"
  value       = { for k, v in azurerm_container_registry_token.tokens : k => v.id }
}

 