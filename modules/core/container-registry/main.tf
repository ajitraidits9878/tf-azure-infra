# Container Registry
resource "azurerm_container_registry" "container_registry" {
  name                = var.registry_name
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = var.sku
  admin_enabled       = var.admin_enabled
  public_network_access_enabled = var.public_network_access_enabled
  zone_redundancy_enabled       = var.zone_redundancy_enabled

  dynamic "georeplications" {
    for_each = var.georeplications
    content {
      location                  = georeplications.value.location
      zone_redundancy_enabled   = georeplications.value.zone_redundancy_enabled
      regional_endpoint_enabled = georeplications.value.regional_endpoint_enabled
      tags                      = georeplications.value.tags
    }
  }

  dynamic "network_rule_set" {
    for_each = var.network_rule_set != null ? [var.network_rule_set] : []
    content {
      default_action = network_rule_set.value.default_action
      dynamic "ip_rule" {
        for_each = network_rule_set.value.ip_rules
        content {
          action   = ip_rule.value.action
          ip_range = ip_rule.value.ip_range
        }
      }
    }
  }

  dynamic "identity" {
    for_each = var.identity != null ? [var.identity] : []
    content {
      type         = identity.value.type
      identity_ids = identity.value.identity_ids
    }
  }

  dynamic "encryption" {
    for_each = var.encryption != null ? [var.encryption] : []
    content {
      key_vault_key_id   = encryption.value.key_vault_key_id
      identity_client_id = encryption.value.identity_client_id
    }
  }

  tags = merge({
    "Application Name"  = var.application_name
    "Audience"          = var.audience
    "Department"        = var.department
    "Entity"            = var.entity
    "Environment"       = var.environment
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
}

# Registry Scope Maps
resource "azurerm_container_registry_scope_map" "scope_maps" {
  for_each = var.scope_maps

  name                    = each.value.name
  container_registry_name = azurerm_container_registry.container_registry.name
  resource_group_name     = var.resource_group_name
  actions                 = each.value.actions
  description             = each.value.description
}

# Registry Tokens
resource "azurerm_container_registry_token" "tokens" {
  for_each = var.tokens

  name                    = each.value.name
  container_registry_name = azurerm_container_registry.container_registry.name
  resource_group_name     = var.resource_group_name
  scope_map_id            = azurerm_container_registry_scope_map.scope_maps[each.value.scope_map_key].id
  enabled                 = each.value.enabled
} 