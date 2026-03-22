# PostgreSQL Flexible Server
resource "azurerm_postgresql_flexible_server" "postgresql_server" {
  name                   = var.server_name
  resource_group_name    = var.resource_group_name
  location              = var.location
  version               = var.postgresql_version
  administrator_login    = var.administrator_login
  administrator_password = var.administrator_password
  storage_mb            = var.storage_mb
  sku_name              = var.sku_name
  zone                  = var.zone

  backup_retention_days        = var.backup_retention_days
  geo_redundant_backup_enabled = var.geo_redundant_backup_enabled
  public_network_access_enabled = var.public_network_access_enabled

  # High Availability Configuration
  dynamic "high_availability" {
    for_each = var.enable_high_availability ? [1] : []
    content {
      mode                      = "ZoneRedundant"
      standby_availability_zone = var.standby_availability_zone
    }
  }

  # Maintenance Window Configuration
  dynamic "maintenance_window" {
    for_each = var.maintenance_window != null ? [var.maintenance_window] : []
    content {
      day_of_week  = maintenance_window.value.day_of_week
      start_hour   = maintenance_window.value.start_hour
      start_minute = maintenance_window.value.start_minute
    }
  }

  tags = merge({
    "Application Name"  = var.application_name
    "Audience"          = var.audience
    "Department"        = var.department
    "Entity"            = var.entity
    "Environment"       = var.environment
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
}

# Private Endpoint for PostgreSQL (if enabled)
resource "azurerm_private_endpoint" "postgresql_private_endpoint" {
  count = var.enable_private_endpoint && var.private_endpoint_subnet_id != null ? 1 : 0

  name                = "${var.server_name}-private-endpoint"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.private_endpoint_subnet_id

  private_service_connection {
    name                           = "${var.server_name}-private-connection"
    private_connection_resource_id = azurerm_postgresql_flexible_server.postgresql_server.id
    subresource_names             = ["postgresqlServer"]
    is_manual_connection           = false
  }

  dynamic "private_dns_zone_group" {
    for_each = length(var.private_dns_zone_ids) > 0 ? [1] : []
    content {
      name = "default"
      private_dns_zone_ids = var.private_dns_zone_ids
    }
  }

  tags = merge({
    "Application Name"  = var.application_name
    "Audience"          = var.audience
    "Department"        = var.department
    "Entity"            = var.entity
    "Environment"       = var.environment
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
}

# PostgreSQL Databases
resource "azurerm_postgresql_flexible_server_database" "postgresql_database" {
  for_each = var.databases

  name      = each.value.name
  server_id = azurerm_postgresql_flexible_server.postgresql_server.id
  collation = each.value.collation
  charset   = each.value.charset
}

# PostgreSQL Firewall Rules
resource "azurerm_postgresql_flexible_server_firewall_rule" "postgresql_firewall_rule" {
  for_each = var.firewall_rules

  name             = each.value.name
  server_id        = azurerm_postgresql_flexible_server.postgresql_server.id
  start_ip_address = each.value.start_ip_address
  end_ip_address   = each.value.end_ip_address
}

# PostgreSQL Configuration Parameters
resource "azurerm_postgresql_flexible_server_configuration" "postgresql_configuration" {
  for_each = var.configurations

  name      = each.key
  server_id = azurerm_postgresql_flexible_server.postgresql_server.id
  value     = each.value
}

# PostgreSQL Audit Logging Configuration
resource "azurerm_postgresql_flexible_server_configuration" "audit_logging" {
  count = var.enable_audit_logging ? 1 : 0

  name      = "log_statement"
  server_id = azurerm_postgresql_flexible_server.postgresql_server.id
  value     = "all"
}

# Note: log_retention_days is not supported in PostgreSQL 14
# Audit log retention is managed through Azure Monitor and Log Analytics

# PostgreSQL Query Store Configuration
resource "azurerm_postgresql_flexible_server_configuration" "query_store" {
  count = var.enable_query_store ? 1 : 0

  name      = "shared_preload_libraries"
  server_id = azurerm_postgresql_flexible_server.postgresql_server.id
  value     = "pg_stat_statements"
}

# PostgreSQL Auto Scaling Configuration
# Note: auto_scaling_enabled is not a valid PostgreSQL configuration parameter
# Auto scaling is managed through Azure PostgreSQL Flexible Server scaling settings 