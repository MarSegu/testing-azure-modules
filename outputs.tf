output "resource_group_name" {
  value = azurerm_resource_group.main.name
}

output "resource_group_location" {
  value = azurerm_resource_group.main.location
}

output "container_app_fqdn" {
  value       = module.container_app.container_app_fqdn
  description = "FQDN del Container App"
}

output "container_app_public_url" {
  value       = module.dns.container_app_public_url
  description = "Public URL for accessing the Container App (tracking.testing-study.com)"
}

output "dns_zone_name_servers" {
  value       = module.dns.public_dns_zone_name_servers
  description = "Name servers for the public DNS zone - Configure these in your domain registrar"
}

output "postgresql_server_fqdn" {
  value       = module.postgresql.server_fqdn
  description = "PostgreSQL server FQDN"
}

output "container_registry_login_server" {
  value       = azurerm_container_registry.this.login_server
  description = "Container Registry login server"
}

output "log_analytics_workspace_id" {
  value       = module.log_analytics.log_analytics_workspace_id
  description = "Log Analytics Workspace resource ID"
}

output "log_analytics_workspace_name" {
  value       = module.log_analytics.log_analytics_workspace_name
  description = "Log Analytics Workspace name"
}

output "application_insights_connection_string" {
  value       = module.log_analytics.application_insights_connection_string
  description = "Application Insights connection string (use in your app)"
  sensitive   = true
}

output "application_insights_instrumentation_key" {
  value       = module.log_analytics.application_insights_instrumentation_key
  description = "Application Insights instrumentation key (use in your app)"
  sensitive   = true
}

# Entra External ID outputs
output "azure_ad_tenant_id" {
  value       = module.entra_external_id.tenant_id
  description = "Azure AD Tenant ID for authentication"
}

output "api_client_id" {
  value       = module.entra_external_id.api_client_id
  description = "API Application Client ID"
}

output "client_app_client_id" {
  value       = module.entra_external_id.client_client_id
  description = "Smart Dial Client Application ID"
}

output "api_scope" {
  value       = module.entra_external_id.api_scope
  description = "API OAuth2 Scope for client applications"
}

output "auth_endpoint" {
  value       = "https://login.microsoftonline.com/${module.entra_external_id.tenant_id}/oauth2/v2.0/authorize"
  description = "OAuth2 Authorization Endpoint"
}

output "token_endpoint" {
  value       = "https://login.microsoftonline.com/${module.entra_external_id.tenant_id}/oauth2/v2.0/token"
  description = "OAuth2 Token Endpoint"
}

# Key Vault outputs
output "key_vault_id" {
  value       = module.key_vault.key_vault_id
  description = "Key Vault resource ID"
}

output "key_vault_uri" {
  value       = module.key_vault.key_vault_uri
  description = "Key Vault URI"
}
