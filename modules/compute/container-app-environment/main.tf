# Container Apps Environment Module
# This module manages Azure Container Apps Environments

resource "azurerm_container_app_environment" "main" {
  name                       = var.name
  resource_group_name        = var.resource_group_name
  location                   = var.location
  log_analytics_workspace_id = var.log_analytics_workspace_id

  tags = merge({
    "Application Name"  = var.application_name
    "Environment"       = var.environment
    "Entity"            = var.entity
    "Department"        = var.department
    "Audience"          = var.audience
    "Technical Contact" = var.technical_contact
    "Business Contact"  = var.business_contact
  }, var.tags)
  
  lifecycle {
    create_before_destroy = true
  }
} 