# Deterministic string for storage account name uniqueness
resource "random_string" "storage_suffix" {
  count   = var.use_random_suffix ? 1 : 0
  length  = var.random_suffix_length
  special = false
  upper   = false
  numeric = true
  # Use a deterministic seed based on storage account name and resource group
  keepers = {
    storage_account_name = var.storage_account_name
    resource_group_name  = var.resource_group_name
  }
}

# Storage Account
resource "azurerm_storage_account" "storage_account" {
  name                     = var.use_random_suffix ? "${substr(var.storage_account_name, 0, 12)}${random_string.storage_suffix[0].result}" : substr(var.storage_account_name, 0, 24)
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type
  account_kind             = var.account_kind

  # Network configuration
  public_network_access_enabled = var.public_network_access_enabled
  network_rules {
    default_action             = var.network_rules.default_action
    ip_rules                   = var.network_rules.ip_rules
    virtual_network_subnet_ids = var.network_rules.virtual_network_subnet_ids
    bypass                     = var.network_rules.bypass
  }

  # Security configuration
  min_tls_version = var.min_tls_version

  # Encryption
  infrastructure_encryption_enabled = var.infrastructure_encryption_enabled
  allow_nested_items_to_be_public   = var.allow_nested_items_to_be_public

  # Identity
  identity {
    type = "SystemAssigned"
  }

  tags = var.tags
}

# Storage Containers
resource "azurerm_storage_container" "storage_container" {
  for_each = var.containers

  name                  = each.value.name
  storage_account_id    = azurerm_storage_account.storage_account.id
  container_access_type = each.value.access_type

  metadata = each.value.metadata
}

# Storage Account Access Keys
data "azurerm_storage_account" "storage_data" {
  name                = azurerm_storage_account.storage_account.name
  resource_group_name = var.resource_group_name
}

# Storage Account Management Policy (for lifecycle management)
resource "azurerm_storage_management_policy" "lifecycle_policy" {
  count = var.enable_lifecycle_policy ? 1 : 0

  storage_account_id = azurerm_storage_account.storage_account.id

  dynamic "rule" {
    for_each = var.lifecycle_rules
    content {
      name    = rule.value.name
      enabled = rule.value.enabled

      filters {
        prefix_match = rule.value.prefix_match
        blob_types   = rule.value.blob_types
      }

      actions {
        base_blob {
          tier_to_cool_after_days_since_modification_greater_than    = rule.value.actions.base_blob.tier_to_cool_after_days
          tier_to_archive_after_days_since_modification_greater_than = rule.value.actions.base_blob.tier_to_archive_after_days
          delete_after_days_since_modification_greater_than          = rule.value.actions.base_blob.delete_after_days
        }

        snapshot {
          delete_after_days_since_creation_greater_than = rule.value.actions.snapshot.delete_after_days
        }

        version {
          delete_after_days_since_creation = rule.value.actions.version.delete_after_days
        }
      }
    }
  }
} 