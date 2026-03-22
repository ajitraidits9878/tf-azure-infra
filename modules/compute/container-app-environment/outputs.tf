# Container Apps Environment Module Outputs

output "id" {
  description = "The Container Apps Environment ID"
  value       = azurerm_container_app_environment.main.id
}

output "name" {
  description = "The Container Apps Environment name"
  value       = azurerm_container_app_environment.main.name
}

output "default_domain" {
  description = "The default domain of the Container Apps Environment"
  value       = azurerm_container_app_environment.main.default_domain
}

output "static_ip_address" {
  description = "The static IP address of the Container Apps Environment"
  value       = azurerm_container_app_environment.main.static_ip_address
} 