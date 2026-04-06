# Monitoring Composition
# This module manages all monitoring resources using the foundation monitoring module

# ===================================================
# Comprehensive Monitoring Setup
# ===================================================

module "monitoring" {
  source = "../../modules/foundation/monitoring"
  
  # Enable comprehensive monitoring
  enable_auto_monitoring = true
  create_auto_workspace = true      # Single shared Log Analytics workspace
  create_function_insights = true  # Temporarily disabled due to state issues
  create_web_insights = true       # Temporarily disabled due to state issues
  
  # Organizational tags
  application_name = var.application_name
  entity = var.entity
  department = var.department
  audience = var.audience
  technical_contact = var.technical_contact
  business_contact = var.business_contact
  environment = var.environment
  
  # Required settings
  location = var.location
  resource_group_name = var.resource_group_name
  
  # Optional: Enable auto-alerts
  enable_auto_alerts = var.enable_auto_alerts

  # Additional tags
  tags = var.tags
} 