# Container Registry Module

Deploys an Azure Container Registry with configurable security, networking, and monitoring.

## Usage

```terraform
module "container_registry" {
  source = "path/to/modules/core/container-registry"

  registry_name       = "myregistry"
  resource_group_name = "my-rg"
  location            = "East US"
  sku                 = "Standard"
  
  # Governance tags
  application_name    = "My Application"
  environment         = "dev"
  entity             = "MyEntity"
  department         = "IT"
  audience           = "Internal"
  technical_contact  = "tech@company.com"
  business_contact   = "business@company.com"
  
  # Security settings
  enable_vulnerability_assessment = true
  enable_content_trust           = true
  
  # Additional tags
  tags = {
    "Project" = "MyProject"
  }
}
```

## Required Variables

- `registry_name` - Registry name
- `resource_group_name` - Resource group name
- `location` - Azure region
- `sku` - SKU (Basic, Standard, Premium)
- `application_name` - Application name for governance tags
- `environment` - Environment for governance tags
- `entity` - Entity for governance tags
- `department` - Department for governance tags
- `audience` - Audience for governance tags
- `technical_contact` - Technical contact for governance tags
- `business_contact` - Business contact for governance tags

## Optional Variables

- `admin_enabled` - Enable admin user (default: false)
- `public_network_access_enabled` - Enable public network access (default: true)
- `zone_redundancy_enabled` - Enable zone redundancy (default: false)
- `enable_vulnerability_assessment` - Enable vulnerability assessment (default: true)
- `enable_content_trust` - Enable content trust (default: true)
- `enable_quarantine_policy` - Enable quarantine policy (default: false)
- `enable_geo_replication` - Enable geo replication (default: false)
- `enable_private_endpoint` - Enable private endpoint (default: false)
- `enable_monitoring` - Enable monitoring (default: true)
- `tags` - Additional tags to merge with governance tags

## Outputs

- `id` - Registry ID
- `name` - Registry name
- `login_server` - Registry login server
- `admin_username` - Admin username (if enabled)
- `admin_password` - Admin password (if enabled) 