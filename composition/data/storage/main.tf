# Storage Sub-Composition
# This module manages all storage accounts for the platform

# ===================================================
# Data Sources
# ===================================================

# Get current subscription information
data "azurerm_client_config" "current" {}

# ===================================================
# Data Sources for Virtual Network
# ===================================================

# Reference existing VNet and subnet for storage network rules
data "azurerm_virtual_network" "main_vnet" {
  name                = "acme-sales-nonprod-vnet-01"
  resource_group_name = "acme-sales-nonprod-vnet-rg"
}

data "azurerm_subnet" "main_subnet" {
  name                 = "acme-sales-nonprod-snet-01"
  virtual_network_name = "acme-sales-nonprod-vnet-01"
  resource_group_name  = "acme-sales-nonprod-vnet-rg"
}

# Add Microsoft.Storage service endpoint to the existing subnet (shrunk to /27)
resource "azurerm_subnet" "main_subnet_with_service_endpoint" {
  name                 = data.azurerm_subnet.main_subnet.name
  resource_group_name  = data.azurerm_subnet.main_subnet.resource_group_name
  virtual_network_name = data.azurerm_subnet.main_subnet.virtual_network_name
  address_prefixes     = ["10.201.16.0/27"]  # Shrunk from /24 to /27 (32 addresses)

  service_endpoints = ["Microsoft.Storage"]

  depends_on = [data.azurerm_subnet.main_subnet]
}

# ===================================================
# Storage Accounts for Function Apps - Individual Resources
# ===================================================

module "test_queue_trigger_storage" {
  source = "../../../modules/storage"

  storage_account_name = "testqueuetrigger"
  resource_group_name  = var.resource_group_name
  location             = var.location

  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
  access_tier              = "Hot"

  # Use random suffix for uniqueness
  use_random_suffix = true
  random_suffix_length = 8

  public_network_access_enabled = true

  # Network rules - Allow all traffic with AzureServices bypass
  network_rules = {
    default_action = "Allow"
    bypass                     = ["AzureServices"]
    ip_rules                   = []
    virtual_network_subnet_ids = []
  }

  # Blob properties
  blob_properties = {
    versioning_enabled              = false
    change_feed_enabled             = false
    delete_retention_days           = 7
    container_delete_retention_days = 7
  }

  # Infrastructure encryption
  infrastructure_encryption_enabled = false

  # Containers (none needed for function apps)
  containers = {}

  # Enhanced configuration options
  enable_private_endpoint        = var.enable_private_endpoint
  enable_advanced_threat_protection = var.enable_advanced_threat_protection
  enable_point_in_time_restore   = var.enable_point_in_time_restore
  enable_immutable_storage       = var.enable_immutable_storage
  enable_hierarchical_namespace  = var.enable_hierarchical_namespace
  enable_large_file_shares       = var.enable_large_file_shares
  enable_monitoring              = var.enable_monitoring
  monitoring_action_group_ids    = var.monitoring_action_group_ids

  # Tags
  tags = merge({
    "Application Name"  = "Test Queue Trigger Function App"
    "Environment"       = var.environment
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
}

module "azure_test_storage" {
  source = "../../../modules/storage"

  storage_account_name = "azureteststor"
  resource_group_name  = var.resource_group_name
  location             = var.location

  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
  access_tier              = "Hot"

  # Use random suffix for uniqueness
  use_random_suffix = true
  random_suffix_length = 8

  public_network_access_enabled = true

  # Network rules - Allow all traffic with AzureServices bypass
  network_rules = {
    default_action = "Allow"
    bypass                     = ["AzureServices"]
    ip_rules                   = []
    virtual_network_subnet_ids = []
  }

  # Blob properties
  blob_properties = {
    versioning_enabled              = false
    change_feed_enabled             = false
    delete_retention_days           = 7
    container_delete_retention_days = 7
  }

  # Infrastructure encryption
  infrastructure_encryption_enabled = false

  # Containers (none needed for function apps)
  containers = {}

  # Enhanced configuration options
  enable_private_endpoint        = var.enable_private_endpoint
  enable_advanced_threat_protection = var.enable_advanced_threat_protection
  enable_point_in_time_restore   = var.enable_point_in_time_restore
  enable_immutable_storage       = var.enable_immutable_storage
  enable_hierarchical_namespace  = var.enable_hierarchical_namespace
  enable_large_file_shares       = var.enable_large_file_shares
  enable_monitoring              = var.enable_monitoring
  monitoring_action_group_ids    = var.monitoring_action_group_ids

  # Tags
  tags = merge({
    "Application Name"  = "Azure Test Storage Function App"
    "Environment"       = var.environment
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
}

# ===================================================
# Private Endpoints for Storage Accounts
# ===================================================

module "storage_networking" {
  source = "../../../modules/foundation/networking"

  application_name = "Storage Private Endpoints"
  environment      = var.environment
  
  # Governance tags
  entity            = var.entity
  department        = var.department
  audience          = var.audience
  technical_contact = var.technical_contact
  business_contact  = var.business_contact

  # Private DNS zones for storage
  private_dns_zones = {
    "storage-blob" = {
      name                = "privatelink.blob.core.windows.net"
      resource_group_name = var.resource_group_name
    }
    "storage-file" = {
      name                = "privatelink.file.core.windows.net"
      resource_group_name = var.resource_group_name
    }
    "storage-queue" = {
      name                = "privatelink.queue.core.windows.net"
      resource_group_name = var.resource_group_name
    }
    "storage-table" = {
      name                = "privatelink.table.core.windows.net"
      resource_group_name = var.resource_group_name
    }
  }

  # DNS zone VNET links
  dns_zone_vnet_links = {
    "storage-blob-link" = {
      name                  = "storage-blob-link"
      resource_group_name   = var.resource_group_name
      private_dns_zone_name = "privatelink.blob.core.windows.net"
      virtual_network_id    = data.azurerm_virtual_network.main_vnet.id
      registration_enabled  = false
    }
    "storage-file-link" = {
      name                  = "storage-file-link"
      resource_group_name   = var.resource_group_name
      private_dns_zone_name = "privatelink.file.core.windows.net"
      virtual_network_id    = data.azurerm_virtual_network.main_vnet.id
      registration_enabled  = false
    }
    "storage-queue-link" = {
      name                  = "storage-queue-link"
      resource_group_name   = var.resource_group_name
      private_dns_zone_name = "privatelink.queue.core.windows.net"
      virtual_network_id    = data.azurerm_virtual_network.main_vnet.id
      registration_enabled  = false
    }
    "storage-table-link" = {
      name                  = "storage-table-link"
      resource_group_name   = var.resource_group_name
      private_dns_zone_name = "privatelink.table.core.windows.net"
      virtual_network_id    = data.azurerm_virtual_network.main_vnet.id
      registration_enabled  = false
    }
  }

  # Private endpoints for storage accounts
  private_endpoints = {
  #   "test-queue-trigger-storage-blob" = {
  #     name                = "test-queue-trigger-storage-blob-pe"
  #     location            = var.location
  #     resource_group_name = var.resource_group_name
  #     subnet_id           = azurerm_subnet.main_subnet_with_service_endpoint.id
  #     private_service_connection = {
  #       name                           = "test-queue-trigger-storage-blob-psc"
  #       resource_id                    = module.test_queue_trigger_storage.storage_account_id
  #       subresource_names             = ["blob"]
  #       is_manual_connection           = false
  #     }
  #     private_dns_zone_ids = ["/subscriptions/${data.azurerm_client_config.current.subscription_id}/resourceGroups/${var.resource_group_name}/providers/Microsoft.Network/privateDnsZones/privatelink.blob.core.windows.net"]
  #   }
  #   "test-queue-trigger-storage-file" = {
  #     name                = "test-queue-trigger-storage-file-pe"
  #     location            = var.location
  #     resource_group_name = var.resource_group_name
  #     subnet_id           = azurerm_subnet.main_subnet_with_service_endpoint.id
  #     private_service_connection = {
  #       name                           = "test-queue-trigger-storage-file-psc"
  #       resource_id                    = module.test_queue_trigger_storage.storage_account_id
  #       subresource_names             = ["file"]
  #       is_manual_connection           = false
  #     }
  #     private_dns_zone_ids = ["/subscriptions/${data.azurerm_client_config.current.subscription_id}/resourceGroups/${var.resource_group_name}/providers/Microsoft.Network/privateDnsZones/privatelink.file.core.windows.net"]
  #   }
  #   "azure-test-storage-blob" = {
  #     name                = "azure-test-storage-blob-pe"
  #     location            = var.location
  #     resource_group_name = var.resource_group_name
  #     subnet_id           = azurerm_subnet.main_subnet_with_service_endpoint.id
  #     private_service_connection = {
  #       name                           = "azure-test-storage-blob-psc"
  #       resource_id                    = module.azure_test_storage.storage_account_id
  #       subresource_names             = ["blob"]
  #       is_manual_connection           = false
  #     }
  #     private_dns_zone_ids = ["/subscriptions/${data.azurerm_client_config.current.subscription_id}/resourceGroups/${var.resource_group_name}/providers/Microsoft.Network/privateDnsZones/privatelink.blob.core.windows.net"]
  #   }
  #   "azure-test-storage-file" = {
  #     name                = "azure-test-storage-file-pe"
  #     location            = var.location
  #     resource_group_name = var.resource_group_name
  #     subnet_id           = azurerm_subnet.main_subnet_with_service_endpoint.id
  #     private_service_connection = {
  #       name                           = "azure-test-storage-file-psc"
  #       resource_id                    = module.azure_test_storage.storage_account_id
  #       subresource_names             = ["file"]
  #       is_manual_connection           = false
  #     }
  #     private_dns_zone_ids = ["/subscriptions/${data.azurerm_client_config.current.subscription_id}/resourceGroups/${var.resource_group_name}/providers/Microsoft.Network/privateDnsZones/privatelink.file.core.windows.net"]
  #   }
  }

  # Additional tags
  tags = var.tags
} 
