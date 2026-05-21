# resource group 
resource "azurerm_resource_group" "main" {
  name     = "rg-${var.project_name}-${var.environment}"
  location = var.location

  tags = {
    environment = var.environment
    managed_by  = "terraform"
  }
}

# Current client configuration
data "azurerm_client_config" "current" {}

# Generate a random JWT secret for internal use
resource "random_password" "jwt_secret" {
  length  = 32
  special = true
}

# networking
module "networking" {
  source = "./modules/networking"

  resource_group_name = azurerm_resource_group.main.name
  location            = var.location

  vnet_name     = var.vnet_name
  address_space = var.vnet_address_space

  container_apps_subnet_cidr = var.container_apps_subnet_cidr
  database_subnet_cidr       = var.database_subnet_cidr
  bastion_subnet_cidr        = var.bastion_subnet_cidr
}

#container registry
resource "azurerm_container_registry" "this" {
  name                = var.container_registry_name
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  sku                 = "Basic"
  admin_enabled       = true
}

# Log Analytics Workspace
module "log_analytics" {
  source = "./modules/log_analytics"

  resource_group_name           = azurerm_resource_group.main.name
  location                      = var.location
  log_analytics_workspace_name  = "log-${var.project_name}-${var.environment}"
  application_insights_name     = "appi-${var.project_name}-${var.environment}"
  retention_in_days             = 30
  enable_container_registry_diagnostics = true
  container_registry_id                 = azurerm_container_registry.this.id


  tags = {
    environment = var.environment
    managed_by  = "terraform"
  }

  depends_on = [azurerm_resource_group.main]
}

# Entra External ID
module "entra_external_id" {
  source = "./modules/entra_external_id"

  api_app_display_name    = "companion-rest-api-${var.environment}"
  client_app_display_name = "smart-dial-client-${var.environment}"
  api_identifier_name     = "companion-rest-api-${var.environment}"

  client_redirect_uris = [
    "http://localhost:3000/auth/callback",
    "https://${var.public_dns_zone_name}/auth/callback"
  ]
}
# container app
module "container_app" {
  source = "./modules/container_app"

  container_app_name             = var.container_app_name
  container_app_environment_name = var.container_app_environment_name
  resource_group_name            = azurerm_resource_group.main.name
  location                       = var.location
  image                          = var.container_image
  registry_server                = azurerm_container_registry.this.login_server
  registry_username              = azurerm_container_registry.this.admin_username
  registry_password              = azurerm_container_registry.this.admin_password
  subnet_id                      = module.networking.container_apps_subnet_id
  log_analytics_workspace_id     = module.log_analytics.log_analytics_workspace_id

  # Authentication from Entra External ID
  azure_ad_tenant_id  = module.entra_external_id.tenant_id
  azure_ad_client_id  = module.entra_external_id.api_client_id
  jwt_secret          = random_password.jwt_secret.result

  # Database connection
  database_host     = module.postgresql.server_fqdn
  database_password = var.postgresql_admin_password

  depends_on = [module.networking, azurerm_container_registry.this, module.log_analytics, module.entra_external_id]
}

resource "azurerm_role_assignment" "container_app_acr_pull" {
  scope                = azurerm_container_registry.this.id
  role_definition_name = "AcrPull"
  principal_id         = module.container_app.principal_id

  depends_on = [module.container_app]
}

#postgreSQL
module "postgresql" {
  source = "./modules/postgresql"

  resource_group_name = azurerm_resource_group.main.name
  location            = var.location

  server_name = var.postgresql_server_name

  administrator_login    = var.postgresql_admin_username
  administrator_password = var.postgresql_admin_password

  subnet_id = module.networking.database_subnet_id
  vnet_id   = module.networking.vnet_id
}

#DNS
module "dns" {
  source = "./modules/dns"

  resource_group_name = azurerm_resource_group.main.name
  environment         = var.environment

  vnet_id = module.networking.vnet_id

  public_dns_zone_name       = var.public_dns_zone_name
  container_app_subdomain    = "tracking"
  container_app_fqdn         = module.container_app.container_app_fqdn
  create_public_dns_zone     = true
  create_postgres_private_dns_zone = false  # Ya está creado en módulo PostgreSQL

  depends_on = [module.container_app]
}

#Key_Vault
module "key_vault" {
  source = "./modules/key_vault"

  key_vault_name      = var.key_vault_name
  resource_group_name = var.resource_group_name
  location            = var.location

  allowed_subnet_ids = [
    module.networking.container_apps_subnet_id
  ]

  tags = var.tags

  depends_on = [
    module.networking
  ]
}

# Key Vault Access Policy for Container App
resource "azurerm_key_vault_access_policy" "container_app" {
  key_vault_id = module.key_vault.key_vault_id
  tenant_id    = data.azurerm_client_config.current.tenant_id
  object_id    = module.container_app.principal_id

  secret_permissions = [
    "Get",
    "List"
  ]

  depends_on = [module.container_app, module.key_vault]
}

# Store JWT Secret in Key Vault
resource "azurerm_key_vault_secret" "jwt_secret" {
  name         = "jwt-secret"
  value        = random_password.jwt_secret.result
  key_vault_id = module.key_vault.key_vault_id

  depends_on = [module.key_vault, azurerm_key_vault_access_policy.container_app]
}

# Store PostgreSQL Password in Key Vault
resource "azurerm_key_vault_secret" "postgresql_password" {
  name         = "postgresql-admin-password"
  value        = var.postgresql_admin_password
  key_vault_id = module.key_vault.key_vault_id

  depends_on = [module.key_vault, azurerm_key_vault_access_policy.container_app]
}

# Store Application Insights Connection String in Key Vault
resource "azurerm_key_vault_secret" "app_insights_connection_string" {
  name         = "app-insights-connection-string"
  value        = module.log_analytics.application_insights_connection_string
  key_vault_id = module.key_vault.key_vault_id

  depends_on = [module.key_vault, azurerm_key_vault_access_policy.container_app]
}

#Storage Account
module "storage_account" {
  source = "./modules/storage_account"

  storage_account_name = var.storage_account_name

  resource_group_name = var.resource_group_name
  location            = var.location

  allowed_subnet_ids = [
    module.networking.container_apps_subnet_id
  ]

  tags = var.tags

  depends_on = [
    module.networking
  ]
}

#monitor_alerts
module "monitor_alerts" {
  source = "./modules/monitor_alerts"

  resource_group_name            = azurerm_resource_group.main.name
  location                       = var.location
  container_app_id               = module.container_app.container_app_id
  postgresql_server_id           = module.postgresql.postgresql_server_id
  log_analytics_workspace_id     = module.log_analytics.log_analytics_workspace_id

  action_group_name       = var.monitor_action_group_name
  action_group_short_name = var.monitor_action_group_short_name
  email_receivers         = var.monitor_email_receivers

  tags = var.tags

  depends_on = [module.log_analytics, module.container_app, module.postgresql]
}