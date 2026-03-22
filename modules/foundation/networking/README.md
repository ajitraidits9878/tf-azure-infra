# Networking Module

Deploys Azure networking resources including private endpoints, private DNS zones, and network security groups.

## Usage

```terraform
module "networking" {
  source = "path/to/modules/foundation/networking"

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
  
  # Private endpoints
  private_endpoints = {
    storage = {
      name                = "storage-pe"
      location            = "East US"
      resource_group_name = "my-rg"
      subnet_id           = "subnet-id"
      
      private_service_connection = {
        name                           = "storage-psc"
        resource_id                    = "storage-account-id"
        subresource_names             = ["blob"]
        is_manual_connection           = false
      }
    }
  }
  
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

- `private_endpoints` - Map of private endpoints
- `private_dns_zones` - Map of private DNS zones
- `dns_zone_vnet_links` - Map of DNS zone VNET links
- `network_security_groups` - Map of network security groups
- `tags` - Additional tags to merge with governance tags

## Outputs

- `private_endpoint_ids` - Private endpoint IDs
- `private_dns_zone_ids` - Private DNS zone IDs
- `network_security_group_ids` - Network security group IDs 