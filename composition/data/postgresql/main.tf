# PostgreSQL Sub-Composition
# This module manages the PostgreSQL database server and databases

# ===================================================
# Data Sources for Existing Network
# ===================================================

# Reference existing VNet and subnet for private endpoint
data "azurerm_virtual_network" "database_vnet" {
  name                = "acme-sales-nonprod-vnet-01"
  resource_group_name = "acme-sales-nonprod-vnet-rg"
}

data "azurerm_subnet" "database_subnet" {
  name                 = "acme-sales-nonprod-snet-01"
  virtual_network_name = "acme-sales-nonprod-vnet-01"
  resource_group_name  = "acme-sales-nonprod-vnet-rg"
}

# ===================================================
# Private DNS Zone for PostgreSQL
# ===================================================

module "postgresql_dns" {
  count = var.enable_postgresql && var.existing_postgresql_private_dns_zone_id == null ? 1 : 0
  source = "../../../modules/foundation/networking"

  application_name = var.application_name
  audience   = var.audience
  department = var.department
  entity     = var.entity
  environment = var.environment
  technical_contact = var.technical_contact
  business_contact = var.business_contact

  # PostgreSQL DNS Zone
  private_dns_zones = {
    postgresql = {
      name                = "postgres.database.azure.com"
      resource_group_name = var.resource_group_name
    }
  }

  # DNS Zone VNet Link
  dns_zone_vnet_links = var.skip_postgresql_dns_vnet_link || var.existing_postgresql_private_dns_zone_id != null ? {} : {
    postgresql = {
      name                  = "postgresql-dns-link"
      resource_group_name   = var.resource_group_name
      private_dns_zone_name = "postgres.database.azure.com"
      virtual_network_id    = data.azurerm_virtual_network.database_vnet.id
      registration_enabled  = false
    }
  }
}

# ===================================================
# PostgreSQL Database
# ===================================================

module "postgresql" {
  count = var.enable_postgresql ? 1 : 0
  source = "../../../modules/data/postgresql"

  server_name         = coalesce(var.server_name, "digital-integrations-${var.environment}-psql")
  resource_group_name = var.resource_group_name
  location            = var.location

  administrator_login    = "postgres"
  administrator_password = var.postgresql_admin_password

  # Note: Application users should be created manually for better security
  # See documentation for manual user creation steps
  users = {}

  postgresql_version = var.postgresql_version
  sku_name    = var.postgresql_sku
  storage_mb  = var.postgresql_storage_mb

  # Security configuration - disable public access, enable private endpoint
  public_network_access_enabled = var.postgresql_public_access

  # Database configuration
  databases = coalesce(var.databases, {
    "digitalintegrations" = {
      name      = "digitalintegrations"
      charset   = "UTF8"
      collation = "en_US.utf8"
    }
  })

  # Enhanced configuration options
  enable_private_endpoint        = var.enable_private_endpoint
  enable_high_availability       = var.enable_high_availability
  enable_audit_logging           = var.enable_audit_logging
  enable_query_store             = var.enable_query_store
  enable_monitoring              = var.enable_monitoring
  monitoring_action_group_ids    = var.monitoring_action_group_ids

  # Pass individual tag variables
  application_name = var.application_name
  audience   = var.audience
  department = var.department
  entity     = var.entity
  environment = var.environment
  technical_contact = var.technical_contact
  business_contact = var.business_contact

  # Additional tags
  tags = var.tags
}

# ===================================================
# Private Endpoint (if public access is disabled)
# ===================================================

locals {
  postgresql_dns_zone_id = var.enable_postgresql ? (
    var.existing_postgresql_private_dns_zone_id != null
      ? var.existing_postgresql_private_dns_zone_id
      : module.postgresql_dns[0].private_dns_zone_ids["postgresql"]
  ) : null
}

module "private_endpoint" {
  source = "../../../modules/foundation/networking"
  count  = var.enable_postgresql && !var.postgresql_public_access ? 1 : 0

  application_name = var.application_name
  audience   = var.audience
  department = var.department
  entity     = var.entity
  environment = var.environment
  technical_contact = var.technical_contact
  business_contact = var.business_contact

  private_endpoints = {
    postgresql = {
      name                = "${module.postgresql[0].server_name}-pe"
      location            = var.location
      resource_group_name = var.resource_group_name
      subnet_id           = data.azurerm_subnet.database_subnet.id
      
      private_service_connection = {
        name                           = "${module.postgresql[0].server_name}-psc"
        resource_id                    = module.postgresql[0].server_id
        subresource_names             = ["postgresqlServer"]
        is_manual_connection           = false
      }
      
      private_dns_zone_ids = [local.postgresql_dns_zone_id]
    }
  }
} 
