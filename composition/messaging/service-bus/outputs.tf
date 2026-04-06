# Service Bus Sub-Composition Outputs

output "service_bus_namespace_name" {
  description = "The name of the Service Bus namespace"
  value       = module.service_bus.service_bus_name
}

output "service_bus_namespace_id" {
  description = "The ID of the Service Bus namespace"
  value       = module.service_bus.service_bus_id
}

output "service_bus_connection_strings" {
  description = "Service Bus connection strings"
  value = {
    primary_send   = module.service_bus.primary_send_connection_string
    primary_listen = module.service_bus.listen_connection_string
    queue_specific = module.service_bus.queue_listen_connection_strings
  }
  sensitive = true
}

output "listen_connection_string" {
  description = "Service Bus listen connection string"
  value       = module.service_bus.listen_connection_string
  sensitive   = true
} 