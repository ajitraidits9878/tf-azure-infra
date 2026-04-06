# Container Registry Sub-Composition Outputs

output "container_registry_name" {
  description = "The name of the container registry"
  value       = module.container_registry.registry_name
}

output "container_registry_login_server" {
  description = "The login server for the container registry"
  value       = module.container_registry.login_server
}

output "container_registry_id" {
  description = "The ID of the container registry"
  value       = module.container_registry.registry_id
}

output "private_endpoint_id" {
  description = "The ID of the private endpoint (if created)"
  value       = var.create_private_endpoint ? module.private_endpoint[0].private_endpoint_ids["container_registry"] : null
} 