# PostgreSQL Sub-Composition Outputs

output "postgresql_server_name" {
  description = "The name of the PostgreSQL server"
  value       = var.enable_postgresql ? module.postgresql[0].server_name : null
}

output "postgresql_server_id" {
  description = "The ID of the PostgreSQL server"
  value       = var.enable_postgresql ? module.postgresql[0].server_id : null
}

output "postgresql_fqdn" {
  description = "The FQDN of the PostgreSQL server"
  value       = var.enable_postgresql ? module.postgresql[0].server_fqdn : null
}

output "postgresql_admin_connection_string" {
  description = "PostgreSQL admin connection string"
  value       = var.enable_postgresql ? "postgresql://postgres:${var.postgresql_admin_password}@${module.postgresql[0].server_fqdn}:5432/postgres" : null
  sensitive   = true
}

output "postgresql_private_endpoint_id" {
  description = "The ID of the PostgreSQL private endpoint"
  value       = var.enable_postgresql && !var.postgresql_public_access ? module.private_endpoint[0].private_endpoint_ids["postgresql"] : null
}

output "postgresql_dns_zone_ids" {
  description = "The IDs of the PostgreSQL DNS zones"
  value       = var.enable_postgresql ? module.postgresql_dns[0].private_dns_zone_ids : null
}

output "postgresql_datagrip_connection_info" {
  description = "DataGrip connection information for PostgreSQL"
  value = var.enable_postgresql ? {
    host     = module.postgresql[0].server_fqdn
    port     = 5432
    database = "digitalintegrations"
    username = "postgres"
    ssl_mode = "require"
    note     = "Connect from resources in the same VNet or via VPN/ExpressRoute"
  } : null
}

# Note: digital-integrations connection string should be constructed manually
# after creating the user and storing credentials in Key Vault
# See docs/MANUAL_USER_SETUP.md for instructions 