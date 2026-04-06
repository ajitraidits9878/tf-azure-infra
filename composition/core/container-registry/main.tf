# Container Registry Sub-Composition
# This module manages the Azure Container Registry

# ===================================================
# Container Registry
# ===================================================

module "container_registry" {
  source = "../../../modules/core/container-registry"
  registry_name        = "${var.registry_name_prefix}${var.environment}"
  resource_group_name  = var.resource_group_name
  location             = var.location
  sku                  = var.container_registry_sku
  admin_enabled        = var.admin_enabled
  
  # Enhanced configuration options
  enable_vulnerability_assessment = var.enable_vulnerability_assessment
  enable_content_trust           = var.enable_content_trust
  enable_quarantine_policy       = var.enable_quarantine_policy
  enable_geo_replication         = var.enable_geo_replication
  enable_private_endpoint        = var.enable_private_endpoint
  enable_monitoring              = var.enable_monitoring
  monitoring_action_group_ids    = var.monitoring_action_group_ids
  
  application_name = "Digital Integrations Container Registry"
  audience   = var.audience
  department = var.department
  entity     = var.entity
  environment = var.environment
  technical_contact = var.technical_contact
  business_contact = var.business_contact

  # Additional tags
  tags = var.tags
}

# ===================================================
# Private Endpoint (if enabled)
# ===================================================

module "private_endpoint" {
  source = "../../../modules/foundation/networking"
  count  = var.create_private_endpoint ? 1 : 0

  application_name = "Digital Integrations Container Registry"
  audience   = var.audience
  department = var.department
  entity     = var.entity
  environment = var.environment
  technical_contact = var.technical_contact
  business_contact = var.business_contact

  private_endpoints = {
    container_registry = {
      name                = "${module.container_registry.registry_name}-pe"
      location            = var.location
      resource_group_name = var.resource_group_name
      subnet_id           = var.subnet_id
      
      private_service_connection = {
        name                           = "${module.container_registry.registry_name}-psc"
        resource_id                    = module.container_registry.registry_id
        subresource_names             = ["registry"]
        is_manual_connection           = false
      }
      
      private_dns_zone_ids = var.private_dns_zone_ids
    }
  }
} 