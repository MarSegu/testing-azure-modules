output "public_dns_zone_id" {
  value = try(azurerm_dns_zone.public[0].id, null)
}

output "public_dns_zone_name_servers" {
  value = try(azurerm_dns_zone.public[0].name_servers, null)
}

output "postgres_private_dns_zone_id" {
  value = try(azurerm_private_dns_zone.postgres[0].id, null)
}

output "container_app_public_url" {
  value       = var.create_public_dns_zone && var.container_app_fqdn != "" ? "${var.container_app_subdomain}.${var.public_dns_zone_name}" : null
  description = "Public URL for the Container App"
}