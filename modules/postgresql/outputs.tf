output "postgresql_server_id" {
  value = azurerm_postgresql_flexible_server.this.id
}

output "postgresql_server_name" {
  value = azurerm_postgresql_flexible_server.this.name
}

output "fqdn" {
  value = azurerm_postgresql_flexible_server.this.fqdn
}

output "server_fqdn" {
  value       = azurerm_postgresql_flexible_server.this.fqdn
  description = "PostgreSQL server FQDN"
}