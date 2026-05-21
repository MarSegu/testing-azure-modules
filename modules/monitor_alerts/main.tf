resource "azurerm_monitor_action_group" "this" {
  name                = var.action_group_name
  resource_group_name = var.resource_group_name
  short_name          = var.action_group_short_name
  tags                = var.tags

  dynamic "email_receiver" {
    for_each = var.email_receivers

    content {
      name                    = email_receiver.value.name
      email_address           = email_receiver.value.email_address
      use_common_alert_schema = true
    }
  }
}

resource "azurerm_monitor_metric_alert" "container_app_cpu_high" {
  name                = "alert-container-app-cpu-high"
  resource_group_name = var.resource_group_name
  scopes              = [var.container_app_id]
  description         = "CPU usage is high on the Container App."
  severity            = 2
  frequency           = "PT5M"
  window_size         = "PT15M"
  enabled             = true
  tags                = var.tags

  criteria {
    metric_namespace = "Microsoft.App/containerApps"
    metric_name      = "CpuPercentage"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 80
  }

  action {
    action_group_id = azurerm_monitor_action_group.this.id
  }
}

resource "azurerm_monitor_metric_alert" "container_app_memory_high" {
  name                = "alert-container-app-memory-high"
  resource_group_name = var.resource_group_name
  scopes              = [var.container_app_id]
  description         = "Memory usage is high on the Container App."
  severity            = 2
  frequency           = "PT5M"
  window_size         = "PT15M"
  enabled             = true
  tags                = var.tags

  criteria {
    metric_namespace = "Microsoft.App/containerApps"
    metric_name      = "MemoryPercentage"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 80
  }

  action {
    action_group_id = azurerm_monitor_action_group.this.id
  }
}

resource "azurerm_monitor_metric_alert" "postgres_cpu_high" {
  name                = "alert-postgresql-cpu-high"
  resource_group_name = var.resource_group_name
  scopes              = [var.postgresql_server_id]
  description         = "CPU usage is high on PostgreSQL Flexible Server."
  severity            = 2
  frequency           = "PT5M"
  window_size         = "PT15M"
  enabled             = true
  tags                = var.tags

  criteria {
    metric_namespace = "Microsoft.DBforPostgreSQL/flexibleServers"
    metric_name      = "cpu_percent"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 80
  }

  action {
    action_group_id = azurerm_monitor_action_group.this.id
  }
}

resource "azurerm_monitor_metric_alert" "postgres_storage_high" {
  name                = "alert-postgresql-storage-high"
  resource_group_name = var.resource_group_name
  scopes              = [var.postgresql_server_id]
  description         = "Storage usage is high on PostgreSQL Flexible Server."
  severity            = 2
  frequency           = "PT5M"
  window_size         = "PT15M"
  enabled             = true
  tags                = var.tags

  criteria {
    metric_namespace = "Microsoft.DBforPostgreSQL/flexibleServers"
    metric_name      = "storage_percent"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 80
  }

  action {
    action_group_id = azurerm_monitor_action_group.this.id
  }
}

# Diagnostic Settings for Container App - Send logs to Log Analytics
resource "azurerm_monitor_diagnostic_setting" "container_app" {
  name                       = "diag-container-app-logs"
  target_resource_id         = var.container_app_id
  log_analytics_workspace_id = var.log_analytics_workspace_id

  enabled_log {
    category = "ContainerAppConsoleLogs"
  }

  enabled_log {
    category = "ContainerAppSystemLogs"
  }
}

# Diagnostic Settings for PostgreSQL - Send logs to Log Analytics
resource "azurerm_monitor_diagnostic_setting" "postgresql" {
  name                       = "diag-postgresql-logs"
  target_resource_id         = var.postgresql_server_id
  log_analytics_workspace_id = var.log_analytics_workspace_id

  enabled_log {
    category = "PostgreSQLLogs"
  }
}