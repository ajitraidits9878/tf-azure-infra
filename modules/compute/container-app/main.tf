

# Container App
resource "azurerm_container_app" "this" {
  name                         = var.name
  resource_group_name          = var.resource_group_name
  container_app_environment_id = var.container_app_environment_id
  revision_mode                = var.revision_mode

  identity {
    type         = "UserAssigned"
    identity_ids = var.identity_ids
  }

  dynamic "registry" {
    for_each = var.registry_server != null && var.registry_server != "" ? [1] : []
    content {
      server   = var.registry_server
      identity = var.registry_identity_id
    }
  }

  template {
    container {
      name   = var.name
      image  = var.image
      cpu    = var.cpu
      memory = var.memory

      dynamic "env" {
        for_each = var.environment_variables
        content {
          name  = env.key
          value = env.value
        }
      }

      dynamic "env" {
        for_each = var.secret_environment_variables
        content {
          name        = env.key
          secret_name = env.value
        }
      }


    }

    min_replicas = var.min_replicas
    max_replicas = var.max_replicas

    dynamic "volume" {
      for_each = var.volumes
      content {
        name         = volume.value.name
        storage_type = volume.value.storage_type
        storage_name = volume.value.storage_name
      }
    }
  }

  dynamic "ingress" {
    for_each = var.ingress_enabled ? [1] : []
    content {
      external_enabled   = var.ingress_external_enabled
      target_port        = var.target_port
      transport          = var.ingress_transport
      allow_insecure_connections = var.allow_insecure_connections

      traffic_weight {
        percentage      = 100
        latest_revision = true
      }

      dynamic "custom_domain" {
        for_each = var.custom_domains
        content {
          name           = custom_domain.value.name
          certificate_id = custom_domain.value.certificate_id
        }
      }
    }
  }

  dynamic "secret" {
    for_each = var.secrets
    content {
      name  = secret.value.name
      value = secret.value.value
    }
  }

  dynamic "dapr" {
    for_each = var.dapr_enabled ? [1] : []
    content {
      app_id       = var.dapr_app_id
      app_port     = var.dapr_app_port
      app_protocol = var.dapr_app_protocol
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