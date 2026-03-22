module "key_vault" {
  source  = "app.terraform.io/ACME/keyvault/azurerm"
  version = "1.0.0"

  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  tenant_id           = var.tenant_id

  # Security
  sku_name                        = var.sku_name
  enabled_for_disk_encryption     = var.enabled_for_disk_encryption
  enabled_for_deployment          = var.enabled_for_deployment
  enabled_for_template_deployment = var.enabled_for_template_deployment
  soft_delete_retention_days      = var.soft_delete_retention_days
  purge_protection_enabled        = var.purge_protection_enabled

  # Network ACLs (passed cleanly now)
  network_acls = var.network_acls

  # Tags
  entity            = var.entity
  department        = var.department
  audience          = var.audience
  environment       = var.environment
  application_name  = var.application_name
  technical_contact = var.technical_contact
  business_contact  = var.business_contact
  iac               = var.iac
  is_public         = var.is_public
  tags              = var.tags
}

# Access Policies for Key Vault
# Created as separate resources since the private module doesn't support access_policies parameter
resource "azurerm_key_vault_access_policy" "access_policy" {
  for_each = {
    for idx, policy in var.access_policies : idx => policy
  }

  key_vault_id = module.key_vault.key_vault_id
  tenant_id    = each.value.tenant_id
  object_id    = each.value.object_id

  # Capitalize permissions to match Azure's case-sensitive requirements
  key_permissions         = [for perm in each.value.permissions.keys : title(perm)]
  secret_permissions      = [for perm in each.value.permissions.secrets : title(perm)]
  certificate_permissions = [for perm in each.value.permissions.certificates : title(perm)]

  depends_on = [module.key_vault]
}

