output "container_app_id" {
  description = "The ID of the container app"
  value       = azurerm_container_app.this.id
}

output "container_app_name" {
  description = "The name of the container app"
  value       = azurerm_container_app.this.name
}

output "container_app_fqdn" {
  description = "The FQDN of the container app"
  value       = try(azurerm_container_app.this.ingress[0].fqdn, null)
}

output "container_app_url" {
  description = "The URL of the container app"
  value       = var.ingress_enabled ? "https://${azurerm_container_app.this.ingress[0].fqdn}" : null
}

output "latest_revision_name" {
  description = "The name of the latest revision"
  value       = azurerm_container_app.this.latest_revision_name
}

output "latest_revision_fqdn" {
  description = "The FQDN of the latest revision"
  value       = azurerm_container_app.this.latest_revision_fqdn
}

output "outbound_ip_addresses" {
  description = "List of outbound IP addresses"
  value       = azurerm_container_app.this.outbound_ip_addresses
}

