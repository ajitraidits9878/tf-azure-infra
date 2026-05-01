# CW RV Sales Non-Production Infrastructure

This repository contains the implementation of the CW RV Sales non-production infrastructure using external Terraform modules from the [terraform-azurerm-rvsales-infra](https://github.com/your-org/terraform-azurerm-rvsales-infra) repository.

## 🏗️ Architecture Overview

The infrastructure uses a modular architecture with external modules providing:

- **Foundation Layer**: Tags, Identity, Networking, Monitoring
- **Data Layer**: PostgreSQL, MySQL, SQL Server databases
- **Core Layer**: Key Vault, Container Registry  
- **Compute Layer**: Function Apps, Container Apps
- **Infrastructure Layer**: Storage, Service Bus
- **Security Layer**: RBAC

## 🚀 Quick Start

### Prerequisites

1. Azure CLI authenticated
2. Terraform >= 1.0
3. Access to the infrastructure modules repository

### Setup

1. Clone this repository
2. Copy the example configuration:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```
3. Edit `terraform.tfvars` with your configuration:
   ```hcl
   # Azure Configuration
   subscription_id = "your-subscription-id"
   tenant_id      = "your-tenant-id"
   location       = "Central US"
   
   # Database Configuration
   postgresql_database_password = "your-secure-password"
   
   # Infrastructure Modules Repository
   infra_modules_repo_url = "git::https://github.com/your-org/terraform-azurerm-rvsales-infra.git"
   infra_modules_ref = "main"  # or specific version like "v1.0.0"
   ```

4. Initialize and apply:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

## 📁 File Structure

```
cw_rvsales_nonprod/
├── main.tf                              # Main infrastructure resources
├── variables.tf                         # Input variables
├── outputs.tf                          # Output values
├── providers.tf                        # Provider configurations
├── data.tf                             # Data sources
├── tags.tf                             # Centralized tagging strategy
├── database.tf                         # PostgreSQL database
├── function_apps.tf                    # Function Apps and storage
├── service_bus.tf                      # Service Bus queues
├── container-apps-shared.tf            # Shared container app config
├── container-apps-queue-wrapper-api.tf # Queue Wrapper API
├── container-apps-template.tf          # Container app template
├── vpn-gateway.tf                      # VPN Gateway configuration
└── terraform.tfvars.example            # Example configuration
```

## 🏷️ Tagging Strategy

The infrastructure uses a centralized tagging strategy with multiple tag modules:

### Common Tags
Applied to all resources:
- Application Name: "Digital Integrations"
- Environment: "Development"
- Department: "IT"
- Business Contact: "business@company.com"
- Technical Contact: "devops@company.com"

### Resource-Specific Tags
- **Database Tags**: Include database engine, backup policy, maintenance window
- **Compute Tags**: Include auto-shutdown, monitoring level
- **Storage Tags**: Include access tier, retention policy

## 🔧 Configuration

### External Module Repository

The infrastructure modules are sourced from an external Git repository. Configure the repository URL and reference:

```hcl
# Repository URL (can be HTTPS or SSH)
infra_modules_repo_url = "git::https://github.com/your-org/terraform-azurerm-rvsales-infra.git"

# Git reference (branch, tag, or commit)
infra_modules_ref = "main"           # Latest from main branch
infra_modules_ref = "v1.0.0"         # Specific version tag
infra_modules_ref = "feature/update" # Feature branch
```

### Module Source Paths

The `main.tf` file defines local values for clean module source paths:

```hcl
locals {
  modules = {
    # Foundation modules
    identity    = "${local.infra_modules_base}/foundation/identity?ref=${var.infra_modules_ref}"
    
    # Data modules
    postgresql  = "${local.infra_modules_base}/data/postgresql?ref=${var.infra_modules_ref}"
    
    # Compute modules
    function_app    = "${local.infra_modules_base}/compute/function-app?ref=${var.infra_modules_ref}"
    container_app   = "${local.infra_modules_base}/compute/container-app?ref=${var.infra_modules_ref}"
    
    # Infrastructure modules
    storage     = "${local.infra_modules_base}/storage?ref=${var.infra_modules_ref}"
    service_bus = "${local.infra_modules_base}/service_bus?ref=${var.infra_modules_ref}"
  }
}
```

## 🗄️ Database Configuration

The PostgreSQL database is configured using the external data module:

```hcl
module "postgresql_database" {
  source = local.modules.postgresql
  
  server_name          = "postgresql-server-${random_string.db_server_suffix.result}"
  resource_group_name  = azurerm_resource_group.dev-rg.name
  location            = var.location
  administrator_login  = "dbadmin"
  administrator_password = var.postgresql_database_password
  
  postgresql_version = "14"
  sku_name = "B_Standard_B1ms"
  
  databases = {
    app_db = {
      name      = "app_database"
      collation = "en_US.utf8"
      charset   = "utf8"
    }
    analytics_db = {
      name      = "analytics_database"
      collation = "en_US.utf8"
      charset   = "utf8"
    }
  }
  
  tags = module.database_tags.tags
}
```

## ⚡ Function Apps

Function Apps are configured with dedicated storage accounts and Service Bus triggers:

```hcl
# Storage Account
module "test-queue-trigger-storage" {
  source = local.modules.storage
  
  storage_account_name = "test-queue-trigger-storage"
  use_random_suffix    = true
  resource_group_name  = azurerm_resource_group.dev-rg.name
  location            = var.location
  
  tags = module.storage_tags.tags
}

# Function App
module "test-queue-trigger-dev-function" {
  source = local.modules.function_app
  
  function_app_name    = "test-queue-trigger-dev-function"
  resource_group_name  = azurerm_resource_group.dev-rg.name
  location            = var.location
  
  trigger_type        = "servicebus_queue"
  service_bus_id      = module.service_bus.service_bus_id
  queue_name          = "test-queue-2"
  
  tags = module.compute_tags.tags
}
```

## 🚌 Service Bus

Service Bus is configured with multiple queues for different applications:

```hcl
module "service_bus" {
  source = local.modules.service_bus
  
  service_bus_name    = "digital-integrations-dev"
  resource_group_name = azurerm_resource_group.dev-rg.name
  location           = var.location
  sku                = "Standard"
  
  queues = {
    test_queue = {
      name = "test-queue"
    }
    test_queue_2 = {
      name = "test-queue-2"
    }
  }
  
  tags = module.common_tags.tags
}
```

## 📦 Container Apps

Container Apps are configured with the external module and Service Bus access control:

```hcl
module "queue_wrapper_api_dev" {
  source = local.modules.container_app
  
  name                        = "queue-wrapper-api-dev"
  resource_group_name         = azurerm_resource_group.dev-rg.name
  location                    = var.location
  container_app_environment_id = azurerm_container_app_environment.dev-env.id
  
  image                       = var.queue_wrapper_api_dev_image
  cpu                         = 0.25
  memory                      = "0.5Gi"
  target_port                 = 8080
  
  tags = module.compute_tags.tags
}

# Service Bus access control (external module)
module "queue_wrapper_api_dev_sb_access" {
  source = local.modules.service_bus_access
  
  managed_identity_id = module.queue_wrapper_api_dev.managed_identity_principal_id
  service_bus_namespace_id = module.service_bus.service_bus_id
  queue_ids = module.service_bus.queue_ids
  
  namespace_access = true
}
```

## 🔄 Version Management

### Production Deployments
For production environments, pin to specific versions:

```hcl
infra_modules_ref = "v1.2.0"  # Specific stable version
```

### Development Deployments
For development, you can use the latest:

```hcl
infra_modules_ref = "main"  # Latest from main branch
```

### Testing New Features
For testing new module features:

```hcl
infra_modules_ref = "feature/new-feature"  # Feature branch
```

## 🔐 Security Considerations

1. **Secrets Management**: Use Key Vault for sensitive values
2. **Network Security**: Consider private endpoints for production
3. **Access Control**: Implement proper RBAC through the security modules
4. **Version Pinning**: Pin to specific module versions for stability

## 📊 Monitoring

The infrastructure includes Application Insights for monitoring:
- Function App performance
- Container App metrics
- Database performance
- Service Bus queue metrics

## 🛠️ Troubleshooting

### Module Not Found
If you get module not found errors:
1. Check the `infra_modules_repo_url` variable
2. Verify access to the repository
3. Ensure the git reference exists

### Authentication Issues
If you get authentication errors:
1. Check Azure CLI login: `az login`
2. Verify subscription access: `az account show`
3. Check service principal permissions

### Version Conflicts
If you encounter version conflicts:
1. Pin to a specific stable version
2. Update local modules to match external interfaces
3. Check the module documentation for breaking changes

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.