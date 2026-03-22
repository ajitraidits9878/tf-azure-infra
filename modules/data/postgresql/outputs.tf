output "server_id" {
  value = azurerm_postgresql_flexible_server.postgresql_server.id
}

output "server_name" {
  value = azurerm_postgresql_flexible_server.postgresql_server.name
}

output "server_fqdn" {
  value = azurerm_postgresql_flexible_server.postgresql_server.fqdn
}

output "administrator_login" {
  value = azurerm_postgresql_flexible_server.postgresql_server.administrator_login
}

output "database_ids" {
  value = { for k, v in azurerm_postgresql_flexible_server_database.postgresql_database : k => v.id }
}

output "database_names" {
  value = { for k, v in azurerm_postgresql_flexible_server_database.postgresql_database : k => v.name }
}

output "firewall_rule_ids" {
  value = { for k, v in azurerm_postgresql_flexible_server_firewall_rule.postgresql_firewall_rule : k => v.id }
}

output "configuration_ids" {
  value = { for k, v in azurerm_postgresql_flexible_server_configuration.postgresql_configuration : k => v.id }
}



output "connection_string" {
  value = "postgresql://${azurerm_postgresql_flexible_server.postgresql_server.administrator_login}:${var.administrator_password}@${azurerm_postgresql_flexible_server.postgresql_server.fqdn}:5432"
}

output "user_connection_strings" {
  value = { for k, v in var.users : k => "postgresql://${v.name}:${v.password}@${azurerm_postgresql_flexible_server.postgresql_server.fqdn}:5432" }
} 