output "action_group_id" {
  value = azurerm_monitor_action_group.this.id
}

output "container_app_cpu_alert_id" {
  value = azurerm_monitor_metric_alert.container_app_cpu_high.id
}

output "container_app_memory_alert_id" {
  value = azurerm_monitor_metric_alert.container_app_memory_high.id
}

output "postgres_cpu_alert_id" {
  value = azurerm_monitor_metric_alert.postgres_cpu_high.id
}

output "postgres_storage_alert_id" {
  value = azurerm_monitor_metric_alert.postgres_storage_high.id
}