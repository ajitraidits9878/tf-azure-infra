# Container App Module

Deploys an Azure Container App with configurable settings for scaling, networking, and monitoring.

## Usage

```terraform
module "container_app" {
  source = "path/to/modules/compute/container-app"

  name                         = "my-app"
  resource_group_name          = "my-rg"
  location                     = "East US"
  container_app_environment_id = "environment-id"
  
  image = "nginx:latest"
  cpu   = 0.5
  memory = "1Gi"
  
  min_replicas = 0
  max_replicas = 10
  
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

- `name` - Container app name
- `resource_group_name` - Resource group name
- `location` - Azure region
- `container_app_environment_id` - Container app environment ID
- `image` - Container image
- `application_name` - Application name for governance tags
- `environment` - Environment for governance tags
- `entity` - Entity for governance tags
- `department` - Department for governance tags
- `audience` - Audience for governance tags
- `technical_contact` - Technical contact for governance tags
- `business_contact` - Business contact for governance tags

## Optional Variables

- `cpu` - CPU allocation (default: 0.25)
- `memory` - Memory allocation (default: "0.5Gi")
- `min_replicas` - Minimum replicas (default: 0)
- `max_replicas` - Maximum replicas (default: 5)
- `ingress_enabled` - Enable ingress (default: false)
- `target_port` - Target port for ingress (default: 80)
- `environment_variables` - Environment variables map
- `enable_monitoring` - Enable monitoring (default: true)
- `enable_security_scanning` - Enable security scanning (default: true)
- `tags` - Additional tags to merge with governance tags

## Outputs

- `id` - Container app ID
- `name` - Container app name
- `url` - Container app URL (if ingress enabled) 