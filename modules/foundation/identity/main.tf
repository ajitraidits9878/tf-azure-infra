resource "azurerm_user_assigned_identity" "user_assigned_identity" {
  name                = var.identity_name
  resource_group_name = var.resource_group_name
  location            = var.location

  tags = var.tags
}

resource "azurerm_federated_identity_credential" "federated_identity_credential" {
  for_each = var.federated_credentials

  resource_group_name = var.resource_group_name
  parent_id           = azurerm_user_assigned_identity.user_assigned_identity.id
  name                = each.value.name
  issuer              = each.value.issuer
  audience            = each.value.audience
  subject             = each.value.subject
}

resource "azurerm_role_assignment" "role_assignment" {
  for_each = var.role_assignments

  scope                = each.value.scope
  role_definition_name = each.value.role_definition_name
  principal_id         = azurerm_user_assigned_identity.user_assigned_identity.principal_id
  depends_on           = [azurerm_user_assigned_identity.user_assigned_identity]
} 