# Storage Module

Deploys an Azure Storage Account with configurable containers, security, and monitoring.

## Usage

```terraform
module "storage" {
  source = "path/to/modules/storage"

  storage_account_name = "mystorageaccount"
  resource_group_name  = "my-rg"
  location             = "East US"
  
  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
  
  # Containers
  containers = {
    "my-container" = {
      name         = "my-container"
      access_type  = "private"
      metadata     = {}
    }
  }
  
  # Network rules
  network_rules = {
    default_action             = "Deny"
    bypass                     = ["AzureServices"]
    ip_rules                   = []
    virtual_network_subnet_ids = []
  }
  
  # Additional tags
  tags = {
    "Project" = "MyProject"
  }
}
```

## Required Variables

- `storage_account_name` - Storage account name
- `resource_group_name` - Resource group name
- `location` - Azure region
- `account_tier` - Account tier (Standard, Premium)
- `account_replication_type` - Replication type (LRS, GRS, RAGRS, ZRS)
- `account_kind` - Account kind (StorageV2, BlobStorage, FileStorage)

## Optional Variables

- `access_tier` - Access tier (Hot, Cool) (default: "Hot")
- `use_random_suffix` - Use random suffix (default: false)
- `random_suffix_length` - Random suffix length (default: 8)
- `network_rules` - Network rules configuration
- `blob_properties` - Blob properties configuration
- `infrastructure_encryption_enabled` - Enable infrastructure encryption (default: false)
- `allow_nested_items_to_be_public` - Allow nested items to be public (default: false)
- `containers` - Map of container configurations
- `enable_lifecycle_policy` - Enable lifecycle policy (default: false)
- `lifecycle_rules` - Lifecycle rules configuration
- `tags` - Additional tags to merge with governance tags

## Outputs

- `id` - Storage account ID
- `name` - Storage account name
- `primary_access_key` - Primary access key
- `primary_connection_string` - Primary connection string
- `primary_blob_endpoint` - Primary blob endpoint 