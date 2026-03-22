# Log Analytics Module

Deploys an Azure Log Analytics workspace for centralized logging and monitoring.

## Usage

```terraform
module "log_analytics" {
  source = "path/to/modules/monitoring/log-analytics"

  name                = "my-workspace"
  resource_group_name = "my-rg"
  location            = "East US"
  
  # Governance tags
  entity            = "MyEntity"
  department        = "IT"
  audience          = "Internal"
  technical_contact = "tech@company.com"
  business_contact  = "business@company.com"
  
  # Additional tags
  tags = {
    "Project" = "MyProject"
  }
}
```

## Required Variables

- `name` - Workspace name
- `resource_group_name` - Resource group name
- `location` - Azure region
- `entity` - Entity for governance tags
- `department` - Department for governance tags
- `audience` - Audience for governance tags
- `technical_contact` - Technical contact for governance tags
- `business_contact` - Business contact for governance tags

## Optional Variables

- `sku` - SKU (default: "PerGB2018")
- `retention_in_days` - Retention in days (default: 30)
- `tags` - Additional tags to merge with governance tags

## Outputs

- `id` - Workspace ID
- `name` - Workspace name
- `workspace_id` - Workspace ID
- `primary_shared_key` - Primary shared key 