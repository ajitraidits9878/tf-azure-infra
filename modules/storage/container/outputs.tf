output "container_id" {
  description = "ID of the storage container"
  value       = azurerm_storage_container.container.id
}

output "container_name" {
  description = "Name of the storage container"
  value       = azurerm_storage_container.container.name
}

output "container_url" {
  description = "URL of the storage container"
  value       = "https://${split("/", azurerm_storage_container.container.storage_account_id)[8]}.blob.core.windows.net/${azurerm_storage_container.container.name}"
} 