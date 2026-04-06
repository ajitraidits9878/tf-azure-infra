# Storage Sub-Composition Outputs

output "function_storage_accounts" {
  description = "Storage account information for function apps"
  value = {
    "test-queue-trigger" = {
      name               = module.test_queue_trigger_storage.storage_account_name
      primary_access_key = module.test_queue_trigger_storage.primary_access_key
      connection_string  = module.test_queue_trigger_storage.primary_connection_string
      storage_account_id = module.test_queue_trigger_storage.storage_account_id
      blob_endpoint      = module.test_queue_trigger_storage.primary_blob_endpoint
    }
    "azure-test" = {
      name               = module.azure_test_storage.storage_account_name
      primary_access_key = module.azure_test_storage.primary_access_key
      connection_string  = module.azure_test_storage.primary_connection_string
      storage_account_id = module.azure_test_storage.storage_account_id
      blob_endpoint      = module.azure_test_storage.primary_blob_endpoint
    }
  }
  sensitive = true
} 