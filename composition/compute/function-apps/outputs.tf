# Function Apps Sub-Composition Outputs

output "function_app_names" {
  description = "Names of all function apps"
  value = {
    "test-queue-trigger" = module.test_queue_trigger_function.function_app_name
    "azure-test"         = module.azure_test_function.function_app_name
  }
}

output "function_app_ids" {
  description = "IDs of all function apps"
  value = {
    "test-queue-trigger" = module.test_queue_trigger_function.function_app_id
    "azure-test"         = module.azure_test_function.function_app_id
  }
}

output "function_app_hostnames" {
  description = "Hostnames of all function apps"
  value = {
    "test-queue-trigger" = module.test_queue_trigger_function.function_app_hostname
    "azure-test"         = module.azure_test_function.function_app_hostname
  }
}

output "function_app_urls" {
  description = "URLs of all function apps"
  value = {
    "test-queue-trigger" = "https://${module.test_queue_trigger_function.function_app_hostname}"
    "azure-test"         = "https://${module.azure_test_function.function_app_hostname}"
  }
} 