data "azuread_client_config" "current" {}

resource "random_uuid" "api_scope_id" {}

resource "azuread_application" "api" {
  display_name     = var.api_app_display_name
  sign_in_audience = var.sign_in_audience

  owners = [
    data.azuread_client_config.current.object_id
  ]

  identifier_uris = [
    "api://${var.api_identifier_name}"
  ]

  api {
    requested_access_token_version = 2

    oauth2_permission_scope {
      admin_consent_description  = "Allow the application to access ${var.api_app_display_name} on behalf of the signed-in user."
      admin_consent_display_name = "Access ${var.api_app_display_name}"
      enabled                    = true
      id                         = random_uuid.api_scope_id.result
      type                       = "User"
      user_consent_description   = "Allow this application to access ${var.api_app_display_name} on your behalf."
      user_consent_display_name  = "Access ${var.api_app_display_name}"
      value                      = var.api_scope_name
    }
  }

  web {
    redirect_uris = var.api_redirect_uris
  }
}

resource "azuread_service_principal" "api" {
  client_id = azuread_application.api.client_id

  owners = [
    data.azuread_client_config.current.object_id
  ]
}

resource "azuread_application" "client" {
  display_name     = var.client_app_display_name
  sign_in_audience = var.sign_in_audience

  owners = [
    data.azuread_client_config.current.object_id
  ]
  
    api {
    requested_access_token_version = 2
  }

  single_page_application {
    redirect_uris = var.client_redirect_uris
  }

  required_resource_access {
    resource_app_id = azuread_application.api.client_id

    resource_access {
      id   = random_uuid.api_scope_id.result
      type = "Scope"
    }
  }
}

resource "azuread_service_principal" "client" {
  client_id = azuread_application.client.client_id

  owners = [
    data.azuread_client_config.current.object_id
  ]
}