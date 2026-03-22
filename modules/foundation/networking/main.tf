resource "azurerm_private_endpoint" "private_endpoint" {
  for_each = var.private_endpoints

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  subnet_id           = each.value.subnet_id

  private_service_connection {
    name                           = each.value.private_service_connection.name
    private_connection_resource_id = each.value.private_service_connection.resource_id
    subresource_names             = each.value.private_service_connection.subresource_names
    is_manual_connection           = each.value.private_service_connection.is_manual_connection
  }

  dynamic "private_dns_zone_group" {
    for_each = each.value.private_dns_zone_ids != null ? [1] : []
    content {
      name                 = each.value.dns_zone_group_name
      private_dns_zone_ids = each.value.private_dns_zone_ids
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

resource "azurerm_private_dns_zone" "private_dns_zone" {
  for_each = var.private_dns_zones

  name                = each.value.name
  resource_group_name = each.value.resource_group_name

  tags = merge({
    "Audience"          = var.audience
    "Department"        = var.department
    "Entity"            = var.entity
    "Environment"       = var.environment
    # "Technical Contact" = var.technical_contact
    # "Business Contact"  = var.business_contact
  }, var.tags)
}

resource "azurerm_private_dns_zone_virtual_network_link" "private_dns_zone_vnet_link" {
  for_each = var.dns_zone_vnet_links

  name                  = each.value.name
  resource_group_name   = each.value.resource_group_name
  private_dns_zone_name = each.value.private_dns_zone_name
  virtual_network_id    = each.value.virtual_network_id
  registration_enabled  = each.value.registration_enabled

  depends_on = [azurerm_private_dns_zone.private_dns_zone]

  tags = merge({
    "Audience"          = var.audience
    "Department"        = var.department
    "Entity"            = var.entity
    "Environment"       = var.environment
    # "Technical Contact" = var.technical_contact
    # "Business Contact"  = var.business_contact
  }, var.tags)
}

# Network Security Groups
resource "azurerm_network_security_group" "network_security_group" {
  for_each = var.network_security_groups

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  dynamic "security_rule" {
    for_each = each.value.security_rules
    content {
      name                       = security_rule.value.name
      priority                   = security_rule.value.priority
      direction                  = security_rule.value.direction
      access                     = security_rule.value.access
      protocol                   = security_rule.value.protocol
      source_port_range          = security_rule.value.source_port_range
      destination_port_range     = security_rule.value.destination_port_range
      source_address_prefix      = security_rule.value.source_address_prefix
      destination_address_prefix = security_rule.value.destination_address_prefix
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