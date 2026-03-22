# Service Bus Namespace
resource "azurerm_servicebus_namespace" "namespace" {
  name                = var.service_bus_name
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = var.sku

  # Managed Identity Configuration
  dynamic "identity" {
    for_each = var.enable_managed_identity ? [1] : []
    content {
      type = "SystemAssigned"
    }
  }

  tags = merge({
    "Application Name"  = var.application_name
    "Environment"       = var.environment
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
}

# Private Endpoint for Service Bus (if enabled)
resource "azurerm_private_endpoint" "service_bus_private_endpoint" {
  count = var.enable_private_endpoint && var.private_endpoint_subnet_id != null ? 1 : 0

  name                = "${var.service_bus_name}-private-endpoint"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.private_endpoint_subnet_id

  private_service_connection {
    name                           = "${var.service_bus_name}-private-connection"
    private_connection_resource_id = azurerm_servicebus_namespace.namespace.id
    subresource_names             = ["namespace"]
    is_manual_connection           = false
  }

  tags = merge({
    "Application Name"  = var.application_name
    "Environment"       = var.environment
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
}

# Service Bus Namespace Listen-Only SAS Policy
resource "azurerm_servicebus_namespace_authorization_rule" "listen_policy" {
  name         = "listen-policy"
  namespace_id = azurerm_servicebus_namespace.namespace.id
  listen       = true
  send         = false
  manage       = false
}

# Service Bus Namespace Send-Only SAS Policy
resource "azurerm_servicebus_namespace_authorization_rule" "send_policy" {
  name         = "send-policy"
  namespace_id = azurerm_servicebus_namespace.namespace.id
  listen       = false
  send         = true
  manage       = false
}

# Service Bus Queues with Enhanced Configuration
resource "azurerm_servicebus_queue" "queues" {
  for_each = var.queues

  name         = each.value.name
  namespace_id = azurerm_servicebus_namespace.namespace.id

  max_size_in_megabytes                   = each.value.max_size_in_megabytes
  default_message_ttl                     = each.value.default_message_ttl
  requires_session                        = var.enable_session_support ? each.value.requires_session : false
  dead_lettering_on_message_expiration    = each.value.dead_lettering_on_message_expiration
  max_delivery_count                      = each.value.max_delivery_count
  lock_duration                           = each.value.lock_duration
  auto_delete_on_idle                     = each.value.auto_delete_on_idle
  duplicate_detection_history_time_window = var.enable_duplicate_detection ? var.duplicate_detection_history_time_window : null
}

# Service Bus Queue Listen-Only Authorization Rules
resource "azurerm_servicebus_queue_authorization_rule" "queue_listen_auth" {
  for_each = var.queues

  name     = "Listen"
  queue_id = azurerm_servicebus_queue.queues[each.key].id

  listen = true
  send   = false
  manage = false
}

# Service Bus Queue Send-Only Authorization Rules
resource "azurerm_servicebus_queue_authorization_rule" "queue_send_auth" {
  for_each = var.queues

  name     = "Send"
  queue_id = azurerm_servicebus_queue.queues[each.key].id

  listen = false
  send   = true
  manage = false
}

# Shared Access Policies (if enabled)
resource "azurerm_servicebus_namespace_authorization_rule" "shared_access_policies" {
  for_each = var.enable_shared_access_policies ? {
    "manage" = { listen = true, send = true, manage = true }
    "send"   = { listen = false, send = true, manage = false }
    "listen" = { listen = true, send = false, manage = false }
  } : {}

  name         = each.key
  namespace_id = azurerm_servicebus_namespace.namespace.id
  listen       = each.value.listen
  send         = each.value.send
  manage       = each.value.manage
}