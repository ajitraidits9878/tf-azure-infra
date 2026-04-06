# Service Bus Sub-Composition
# This module manages the Service Bus namespace and queues

# ===================================================
# Service Bus Namespace
# ===================================================

module "service_bus" {
  source = "../../../modules/service_bus"

  service_bus_name    = "digital-integrations-${var.environment}-service-bus"
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = var.service_bus_sku

  # Create individual queues
  queues = {
    "test-queue" = {
      name                                = "test-queue"
      max_size_in_megabytes              = 1024
      default_message_ttl                = "P14D"
      requires_session                   = false
      dead_lettering_on_message_expiration = true
      max_delivery_count                 = 10
    }
    "test-queue-2" = {
      name                                = "test-queue-2"
      max_size_in_megabytes              = 1024
      default_message_ttl                = "P14D"
      requires_session                   = false
      dead_lettering_on_message_expiration = true
      max_delivery_count                 = 10
    }
  }

  # Enhanced configuration options
  enable_private_endpoint        = var.enable_private_endpoint
  enable_partitioning            = var.enable_partitioning
  enable_session_support         = var.enable_session_support
  enable_duplicate_detection     = var.enable_duplicate_detection
  enable_monitoring              = var.enable_monitoring
  enable_managed_identity        = var.enable_managed_identity
  enable_shared_access_policies  = var.enable_shared_access_policies
  enable_network_rules           = var.enable_network_rules
  monitoring_action_group_ids    = var.monitoring_action_group_ids

  # Use centralized tagging
  application_name    = var.application_name
  entity              = var.entity
  department          = var.department
  audience            = var.audience
  technical_contact   = var.technical_contact
  business_contact    = var.business_contact
  environment         = var.environment

  # Additional tags
  tags = var.tags
} 