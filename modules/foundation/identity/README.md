# Identity Module

Deploys Azure User-Assigned Managed Identity with configurable role assignments and federated credentials.

## Usage

```terraform
module "identity" {
  source = "path/to/modules/foundation/identity"

  identity_name       = "my-identity"
  resource_group_name = "my-rg"
  location            = "East US"
  
  # Role assignments
  role_assignments = {
    "acr_pull" = {
      scope                = "subscription-id"
      role_definition_name = "AcrPull"
    }
  }
  
  # Federated credentials
  federated_credentials = {
    "github-actions" = {
      name     = "github-actions"
      issuer   = "https://token.actions.githubusercontent.com"
      audience = ["api://AzureADTokenExchange"]
      subject  = "repo:owner/repo:ref:refs/heads/main"
    }
  }
  
  # Additional tags
  tags = {
    "Project" = "MyProject"
  }
}
```

## Required Variables

- `identity_name` - Identity name
- `resource_group_name` - Resource group name
- `location` - Azure region

## Optional Variables

- `role_assignments` - Map of role assignments
- `federated_credentials` - Map of federated credentials
- `tags` - Additional tags to merge with governance tags

## Outputs

- `id` - Identity ID
- `name` - Identity name
- `principal_id` - Principal ID
- `client_id` - Client ID 