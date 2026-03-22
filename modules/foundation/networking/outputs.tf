output "private_endpoint_ids" {
  description = "Map of private endpoint IDs"
  value       = { for k, v in azurerm_private_endpoint.private_endpoint : k => v.id }
}

output "private_endpoint_ip_configurations" {
  description = "Map of private endpoint IP configurations"
  value       = { for k, v in azurerm_private_endpoint.private_endpoint : k => v.private_service_connection }
}

output "private_dns_zone_ids" {
  description = "Map of private DNS zone IDs"
  value       = { for k, v in azurerm_private_dns_zone.private_dns_zone : k => v.id }
}

output "private_dns_zone_names" {
  description = "Map of private DNS zone names"
  value       = { for k, v in azurerm_private_dns_zone.private_dns_zone : k => v.name }
}

output "dns_zone_vnet_link_ids" {
  description = "Map of DNS zone virtual network link IDs"
  value       = { for k, v in azurerm_private_dns_zone_virtual_network_link.private_dns_zone_vnet_link : k => v.id }
}

output "network_security_group_ids" {
  description = "Map of network security group IDs"
  value       = { for k, v in azurerm_network_security_group.network_security_group : k => v.id }
}

output "network_security_group_names" {
  description = "Map of network security group names"
  value       = { for k, v in azurerm_network_security_group.network_security_group : k => v.name }
} 