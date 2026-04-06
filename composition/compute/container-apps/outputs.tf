# Container Apps Sub-Composition Outputs

output "container_app_environment_id" {
  description = "The ID of the Container App environment"
  value       = module.container_app_environment.id
}

output "container_app_names" {
  description = "Names of all container apps"
  value = {
    "queue-wrapper-api" = module.queue_wrapper_api.container_app_name
  }
}

output "container_app_urls" {
  description = "URLs of all container apps"
  value = {
    "queue-wrapper-api" = module.queue_wrapper_api.container_app_url
  }
}

output "container_app_ids" {
  description = "IDs of all container apps"
  value = {
    "queue-wrapper-api" = module.queue_wrapper_api.container_app_id
  }
} 