resource "azurerm_container_app_environment" "this" {
  name                           = var.container_app_environment_name
  location                       = var.location
  resource_group_name            = var.resource_group_name
  infrastructure_subnet_id       = var.subnet_id
  internal_load_balancer_enabled = false
  log_analytics_workspace_id     = var.log_analytics_workspace_id != "" ? var.log_analytics_workspace_id : null

  lifecycle {
    ignore_changes = [infrastructure_subnet_id]
  }

  timeouts {
    create = "45m"
    update = "45m"
  }
}

resource "azurerm_container_app" "this" {
  name                         = var.container_app_name
  container_app_environment_id = azurerm_container_app_environment.this.id
  resource_group_name          = var.resource_group_name
  revision_mode                = "Single"

  depends_on = [azurerm_container_app_environment.this]

  identity {
    type = "SystemAssigned"
  }

  template {
    container {
      name   = var.container_app_name
      image  = var.image
      cpu    = var.cpu
      memory = var.memory

      # Authentication variables
      dynamic "env" {
        for_each = var.azure_ad_tenant_id != "" ? [1] : []
        content {
          name  = "AZURE_AD_TENANT_ID"
          value = var.azure_ad_tenant_id
        }
      }

      dynamic "env" {
        for_each = var.azure_ad_client_id != "" ? [1] : []
        content {
          name  = "AZURE_AD_CLIENT_ID"
          value = var.azure_ad_client_id
        }
      }

      dynamic "env" {
        for_each = var.azure_ad_tenant_id != "" ? [1] : []
        content {
          name  = "JWT_ISSUER"
          value = "https://login.microsoftonline.com/${var.azure_ad_tenant_id}/v2.0"
        }
      }

      dynamic "env" {
        for_each = var.azure_ad_client_id != "" ? [1] : []
        content {
          name  = "JWT_AUDIENCE"
          value = var.azure_ad_client_id
        }
      }

      dynamic "env" {
        for_each = var.jwt_secret != "" ? [1] : []
        content {
          name        = "JWT_SECRET"
          secret_name = "jwt-secret"
        }
      }

      # Database variables
      dynamic "env" {
        for_each = var.database_host != "" ? [1] : []
        content {
          name  = "DATABASE_HOST"
          value = var.database_host
        }
      }

      dynamic "env" {
        for_each = var.database_password != "" ? [1] : []
        content {
          name        = "DATABASE_PASSWORD"
          secret_name = "database-password"
        }
      }
    }

    min_replicas = 0
    max_replicas = 1
  }

  ingress {
    external_enabled = true
    target_port      = 8080

    traffic_weight {
      percentage      = 100
      latest_revision = true
    }
  }

  dynamic "secret" {
    for_each = var.registry_password != "" ? [1] : []
    content {
      name  = "registry-password"
      value = var.registry_password
    }
  }

  dynamic "secret" {
    for_each = var.jwt_secret != "" ? [1] : []
    content {
      name  = "jwt-secret"
      value = var.jwt_secret
    }
  }

  dynamic "secret" {
    for_each = var.database_password != "" ? [1] : []
    content {
      name  = "database-password"
      value = var.database_password
    }
  }

  dynamic "registry" {
    for_each = var.registry_username != "" ? [1] : []
    content {
      server               = var.registry_server
      username             = var.registry_username
      password_secret_name = "registry-password"
    }
  }

  timeouts {
    create = "45m"
    update = "45m"
  }
}