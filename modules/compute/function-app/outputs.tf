output "function_app_id" {
  description = "The ID of the Function App"
  value       = azurerm_linux_function_app.linux_function_app.id
}

output "function_app_name" {
  description = "The name of the Function App"
  value       = azurerm_linux_function_app.linux_function_app.name
}

output "function_app_hostname" {
  description = "The hostname of the Function App"
  value       = azurerm_linux_function_app.linux_function_app.default_hostname
}



output "service_plan_id" {
  description = "The ID of the Service Plan"
  value       = azurerm_service_plan.app_service_plan.id
}

output "service_plan_name" {
  description = "The name of the Service Plan"
  value       = azurerm_service_plan.app_service_plan.name
}

output "outbound_ip_addresses" {
  description = "List of outbound IP addresses"
  value       = azurerm_linux_function_app.linux_function_app.outbound_ip_addresses
}

output "possible_outbound_ip_addresses" {
  description = "List of possible outbound IP addresses"
  value       = azurerm_linux_function_app.linux_function_app.possible_outbound_ip_addresses
}



# Tags output
output "tags" {
  description = "Final merged tags applied to all resources"
  value = {
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Environment"       = var.environment
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }
} 