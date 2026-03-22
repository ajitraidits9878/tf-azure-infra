output "identity_id" {
  value = azurerm_user_assigned_identity.user_assigned_identity.id
}

output "identity_principal_id" {
  value = azurerm_user_assigned_identity.user_assigned_identity.principal_id
}

output "identity_client_id" {
  value = azurerm_user_assigned_identity.user_assigned_identity.client_id
}

output "identity_tenant_id" {
  value = azurerm_user_assigned_identity.user_assigned_identity.tenant_id
}

output "identity_name" {
  value = azurerm_user_assigned_identity.user_assigned_identity.name
}

output "federated_credential_ids" {
  value = { for k, v in azurerm_federated_identity_credential.federated_identity_credential : k => v.id }
}

output "role_assignment_ids" {
  value = { for k, v in azurerm_role_assignment.role_assignment : k => v.id }
} 