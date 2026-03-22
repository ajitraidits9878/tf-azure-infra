# Function App Module

This module creates Azure Function Apps with comprehensive configuration options.

## Function App Configuration Block

The module now supports a `function_app_config` block that allows you to configure runtime, scaling, and deployment settings.

### Usage Examples

#### Basic Configuration
```hcl
module "my_function_app" {
  source = "../../../modules/compute/function-app"
  
  # ... other required parameters ...
  
  enable_function_app_config = true
  function_app_config = {
    runtime = {
      name    = "python"
      version = "3.11"
    }
    scale_config = {
      minimum_instance_count = 1
      maximum_instance_count = 10
    }
  }
}
```

#### With Storage Deployment
```hcl
module "my_function_app" {
  source = "../../../modules/compute/function-app"
  
  # ... other required parameters ...
  
  enable_function_app_config = true
  function_app_config = {
    runtime = {
      name    = "python"
      version = "3.11"
    }
    scale_config = {
      minimum_instance_count = 2
      maximum_instance_count = 20
    }
    deployment = {
      storage = {
        type       = "StorageAccountConnectionString"
        value      = azurerm_storage_account.example.primary_connection_string
        mount_path = "/mount/path"
        share_name = "functions"
      }
    }
  }
}
```

#### Node.js Runtime Example
```hcl
module "my_function_app" {
  source = "../../../modules/compute/function-app"
  
  # ... other required parameters ...
  
  enable_function_app_config = true
  function_app_config = {
    runtime = {
      name    = "node"
      version = "18"
    }
    scale_config = {
      minimum_instance_count = 1
      maximum_instance_count = 5
    }
  }
}
```

### Configuration Options

#### Runtime Configuration
- `name`: Runtime name (python, node, java, dotnet, powershell, custom)
- `version`: Runtime version (e.g., "3.11" for Python, "18" for Node.js)

#### Scale Configuration
- `minimum_instance_count`: Minimum number of instances (default: 1)
- `maximum_instance_count`: Maximum number of instances (default: 10)

#### Deployment Storage Configuration
- `type`: Storage type (e.g., "StorageAccountConnectionString")
- `value`: Storage connection string or value
- `mount_path`: Mount path for the storage (optional, default: "/mount/path")
- `share_name`: Share name for the storage (optional, default: "functions")

### Notes

- Set `enable_function_app_config = true` to enable this feature
- The `function_app_config` block is optional and will only be applied when enabled
- All nested objects are optional and have sensible defaults
- This configuration works alongside the existing `site_config` block 