# Log Analytics Workspace - Central hub for logs
resource "azurerm_log_analytics_workspace" "this" {
  name                = var.log_analytics_workspace_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = var.sku
  retention_in_days   = var.retention_in_days
  
  tags = var.tags
}

# Application Insights - Application telemetry
resource "azurerm_application_insights" "this" {
  name                = var.application_insights_name
  location            = var.location
  resource_group_name = var.resource_group_name
  workspace_id        = azurerm_log_analytics_workspace.this.id
  application_type    = var.application_type
  
  tags = var.tags
}

# Optional: Diagnostic Settings for Container Registry
resource "azurerm_monitor_diagnostic_setting" "container_registry" {
count = var.enable_container_registry_diagnostics ? 1 : 0

  name                       = "diag-acr-logs"
  target_resource_id         = var.container_registry_id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.this.id

  dynamic "enabled_log" {
    for_each = var.acr_log_categories
    content {
      category = enabled_log.value
    }
  }

  depends_on = [azurerm_log_analytics_workspace.this]
}
