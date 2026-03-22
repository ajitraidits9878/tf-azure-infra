# Service Bus Module

Deploys an Azure Service Bus namespace with configurable queues, security, and monitoring.

## Usage

```terraform
module "service_bus" {
  source = "path/to/modules/service_bus"

  service_bus_name    = "my-service-bus"
  resource_group_name = "my-rg"
  location            = "East US"
  sku                 = "Standard"
  
  # Queues
  queues = {
    "my-queue" = {
      name                                = "my-queue"
      max_size_in_megabytes              = 1024
      default_message_ttl                = "P14D"
      requires_session                   = false
      dead_lettering_on_message_expiration = true
      max_delivery_count                 = 10
    }
  }
  
  # Governance tags
  application_name    = "My Application"
  environment         = "dev"
  entity             = "MyEntity"
  department         = "IT"
  audience           = "Internal"
  technical_contact  = "tech@company.com"
  business_contact   = "business@company.com"
  
  # Security settings
  enable_managed_identity = true
  enable_monitoring      = true
  
  # Additional tags
  tags = {
    "Project" = "MyProject"
  }
}
```

## Required Variables

- `service_bus_name` - Service Bus namespace name
- `resource_group_name` - Resource group name
- `location` - Azure region
- `sku` - SKU (Basic, Standard, Premium)
- `queues` - Map of queue configurations
- `application_name` - Application name for governance tags
- `environment` - Environment for governance tags
- `entity` - Entity for governance tags
- `department` - Department for governance tags
- `audience` - Audience for governance tags
- `technical_contact` - Technical contact for governance tags
- `business_contact` - Business contact for governance tags

## Optional Variables

- `enable_private_endpoint` - Enable private endpoint (default: false)
- `enable_partitioning` - Enable partitioning (default: false)
- `enable_session_support` - Enable session support (default: false)
- `enable_duplicate_detection` - Enable duplicate detection (default: false)
- `enable_monitoring` - Enable monitoring (default: true)
- `enable_managed_identity` - Enable managed identity (default: true)
- `enable_shared_access_policies` - Enable shared access policies (default: false)
- `enable_network_rules` - Enable network rules (default: false)
- `tags` - Additional tags to merge with governance tags

## Outputs

- `id` - Service Bus namespace ID
- `name` - Service Bus namespace name
- `primary_connection_string` - Primary connection string
- `listen_connection_string` - Listen connection string
- `send_connection_string` - Send connection string 