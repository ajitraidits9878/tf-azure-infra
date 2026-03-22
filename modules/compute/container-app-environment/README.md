# Container App Environment Module

Deploys an Azure Container Apps Environment for hosting container applications.

## Usage

```terraform
module "container_app_environment" {
  source = "path/to/modules/compute/container-app-environment"

  name                       = "my-environment"
  resource_group_name        = "my-rg"
  location                   = "East US"
  log_analytics_workspace_id = "workspace-id"
  
  # Governance tags
  application_name    = "My Application"
  environment         = "dev"
  entity             = "MyEntity"
  department         = "IT"
  audience           = "Internal"
  technical_contact  = "tech@company.com"
  business_contact   = "business@company.com"
  
  # Additional tags
  tags = {
    "Project" = "MyProject"
  }
}
```

## Required Variables

- `name` - Environment name
- `resource_group_name` - Resource group name
- `location` - Azure region
- `log_analytics_workspace_id` - Log Analytics workspace ID
- `application_name` - Application name for governance tags
- `environment` - Environment for governance tags
- `entity` - Entity for governance tags
- `department` - Department for governance tags
- `audience` - Audience for governance tags
- `technical_contact` - Technical contact for governance tags
- `business_contact` - Business contact for governance tags

## Optional Variables

- `tags` - Additional tags to merge with governance tags

## Outputs

- `id` - Environment ID
- `name` - Environment name 