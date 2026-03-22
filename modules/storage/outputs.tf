# Storage Account outputs
output "storage_account_id" {
  description = "The ID of the storage account"
  value       = azurerm_storage_account.storage_account.id
}

output "storage_account_name" {
  description = "The name of the storage account"
  value       = azurerm_storage_account.storage_account.name
}

output "storage_account_primary_location" {
  description = "The primary location of the storage account"
  value       = azurerm_storage_account.storage_account.primary_location
}

output "storage_account_secondary_location" {
  description = "The secondary location of the storage account"
  value       = azurerm_storage_account.storage_account.secondary_location
}

# Connection strings
output "primary_connection_string" {
  description = "The primary connection string for the storage account"
  value       = azurerm_storage_account.storage_account.primary_connection_string
  sensitive   = true
}

output "secondary_connection_string" {
  description = "The secondary connection string for the storage account"
  value       = azurerm_storage_account.storage_account.secondary_connection_string
  sensitive   = true
}

# Access keys
output "primary_access_key" {
  description = "The primary access key for the storage account"
  value       = azurerm_storage_account.storage_account.primary_access_key
  sensitive   = true
}

output "secondary_access_key" {
  description = "The secondary access key for the storage account"
  value       = azurerm_storage_account.storage_account.secondary_access_key
  sensitive   = true
}

# Blob service endpoints
output "primary_blob_endpoint" {
  description = "The primary blob service endpoint"
  value       = azurerm_storage_account.storage_account.primary_blob_endpoint
}

output "secondary_blob_endpoint" {
  description = "The secondary blob service endpoint"
  value       = azurerm_storage_account.storage_account.secondary_blob_endpoint
}

# Container outputs
output "container_ids" {
  description = "Map of container names to their IDs"
  value       = { for k, v in azurerm_storage_container.storage_container : k => v.id }
}

output "container_names" {
  description = "Map of container keys to their names"
  value       = { for k, v in azurerm_storage_container.storage_container : k => v.name }
}



# Lifecycle policy outputs
output "lifecycle_policy_id" {
  description = "The ID(s) of the lifecycle management policy (if enabled)"
  value       = [for v in azurerm_storage_management_policy.lifecycle_policy : v.id]
}