# PostgreSQL Module

Deploys an Azure PostgreSQL Flexible Server with configurable security, networking, and monitoring.

## Usage

```terraform
module "postgresql" {
  source = "path/to/modules/data/postgresql"

  server_name         = "my-postgresql"
  resource_group_name = "my-rg"
  location            = "East US"
  
  administrator_login    = "postgres"
  administrator_password = "secure-password"
  
  postgresql_version = "14"
  sku_name          = "B_Standard_B1ms"
  storage_mb        = 32768
  
  # Governance tags
  application_name    = "My Application"
  environment         = "dev"
  entity             = "MyEntity"
  department         = "IT"
  audience           = "Internal"
  technical_contact  = "tech@company.com"
  business_contact   = "business@company.com"
  
  # Security settings
  enable_audit_logging = true
  enable_monitoring    = true
  
  # Additional tags
  tags = {
    "Project" = "MyProject"
  }
}
```

## Required Variables

- `server_name` - Server name
- `resource_group_name` - Resource group name
- `location` - Azure region
- `administrator_login` - Administrator login
- `administrator_password` - Administrator password
- `application_name` - Application name for governance tags
- `environment` - Environment for governance tags
- `entity` - Entity for governance tags
- `department` - Department for governance tags
- `audience` - Audience for governance tags
- `technical_contact` - Technical contact for governance tags
- `business_contact` - Business contact for governance tags

## Optional Variables

- `postgresql_version` - PostgreSQL version (default: "14")
- `sku_name` - SKU name (default: "B_Standard_B1ms")
- `storage_mb` - Storage in MB (default: 32768)
- `public_network_access_enabled` - Enable public network access (default: false)
- `enable_private_endpoint` - Enable private endpoint (default: false)
- `enable_high_availability` - Enable high availability (default: false)
- `enable_audit_logging` - Enable audit logging (default: true)
- `enable_query_store` - Enable query store (default: false)
- `enable_monitoring` - Enable monitoring (default: true)
- `tags` - Additional tags to merge with governance tags

## Outputs

- `id` - Server ID
- `name` - Server name
- `fqdn` - Server FQDN
- `administrator_login` - Administrator login 