module "key_vault" {
  source = "../../modules/keyvault"

  name                = var.key_vault_name
  resource_group_name = var.resource_group_name
  location            = var.location
  tenant_id           = var.tenant_id

  sku_name                        = var.sku_name
  enabled_for_disk_encryption     = var.enabled_for_disk_encryption
  enabled_for_deployment          = var.enabled_for_deployment
  enabled_for_template_deployment = var.enabled_for_template_deployment
  soft_delete_retention_days      = var.soft_delete_retention_days
  purge_protection_enabled        = var.purge_protection_enabled

  # FIXED ACL FORMAT
  network_acls = {
    default_action             = var.network_acls.default_action
    bypass                     = var.network_acls.bypass
    ip_rules                   = var.network_acls.ip_rules
    virtual_network_subnet_ids = var.network_acls.virtual_network_subnet_ids
  }

  # Access Policies
  access_policies = var.access_policies

  application_name  = var.application_name
  entity            = var.entity
  department        = var.department
  audience          = var.audience
  environment       = var.environment
  technical_contact = var.technical_contact
  business_contact  = var.business_contact
  iac               = var.iac
  is_public         = var.is_public
  tags              = var.tags
}
