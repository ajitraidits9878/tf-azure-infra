# Monitoring Module

Deploys Azure monitoring resources including Log Analytics workspaces, Application Insights, and alert rules.

## Usage

```terraform
module "monitoring" {
  source = "path/to/modules/foundation/monitoring"

  application_name = "My Application"
  environment      = "dev"
  location         = "East US"
  resource_group_name = "my-rg"
  
  # Governance tags
  entity            = "MyEntity"
  department        = "IT"
  audience          = "Internal"
  technical_contact = "tech@company.com"
  business_contact  = "business@company.com"
  
  # Monitoring settings
  enable_auto_monitoring = true
  create_function_insights = true
  create_web_insights = true
  enable_auto_alerts = true
  
  # Additional tags
  tags = {
    "Project" = "MyProject"
  }
}
```

## Required Variables

- `application_name` - Application name
- `environment` - Environment name
- `location` - Azure region
- `resource_group_name` - Resource group name
- `entity` - Entity for governance tags
- `department` - Department for governance tags
- `audience` - Audience for governance tags
- `technical_contact` - Technical contact for governance tags
- `business_contact` - Business contact for governance tags

## Optional Variables

- `enable_auto_monitoring` - Enable auto monitoring (default: true)
- `create_auto_workspace` - Create auto workspace (default: true)
- `create_function_insights` - Create function insights (default: true)
- `create_web_insights` - Create web insights (default: true)
- `enable_auto_alerts` - Enable auto alerts (default: false)
- `log_analytics_workspace_id` - Existing Log Analytics workspace ID
- `tags` - Additional tags to merge with governance tags

## Outputs

- `log_analytics_workspace_id` - Log Analytics workspace ID
- `function_insights_instrumentation_key` - Function insights instrumentation key
- `web_insights_instrumentation_key` - Web insights instrumentation key 