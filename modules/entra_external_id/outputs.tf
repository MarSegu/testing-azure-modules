output "api_application_id" {
  value = azuread_application.api.id
}

output "api_client_id" {
  value = azuread_application.api.client_id
}

output "api_service_principal_id" {
  value = azuread_service_principal.api.id
}

output "api_scope_id" {
  value = random_uuid.api_scope_id.result
}

output "api_scope" {
  value = "api://${var.api_identifier_name}/${var.api_scope_name}"
}

output "api_audience" {
  value = azuread_application.api.client_id
}

output "client_application_id" {
  value = azuread_application.client.id
}

output "client_client_id" {
  value = azuread_application.client.client_id
}

output "client_service_principal_id" {
  value = azuread_service_principal.client.id
}

output "tenant_id" {
  value = data.azuread_client_config.current.tenant_id
}

output "issuer_v2" {
  value = "https://login.microsoftonline.com/${data.azuread_client_config.current.tenant_id}/v2.0"
}