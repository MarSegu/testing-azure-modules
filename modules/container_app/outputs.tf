output "id" {
  value = azurerm_container_app.this.id
}

output "name" {
  value = azurerm_container_app.this.name
}

output "fqdn" {
  value = azurerm_container_app.this.latest_revision_fqdn
}

output "principal_id" {
  value = azurerm_container_app.this.identity[0].principal_id
}

output "container_app_fqdn" {
  value = azurerm_container_app.this.latest_revision_fqdn
}

output "container_app_id" {
  value = azurerm_container_app.this.id
}