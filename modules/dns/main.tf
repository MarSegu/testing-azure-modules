resource "azurerm_dns_zone" "public" {
  count = var.create_public_dns_zone ? 1 : 0

  name                = var.public_dns_zone_name
  resource_group_name = var.resource_group_name
}

# CNAME record pointing to Container App
resource "azurerm_dns_cname_record" "container_app" {
  count = var.create_public_dns_zone ? 1 : 0

  name                = var.container_app_subdomain
  zone_name           = azurerm_dns_zone.public[0].name
  resource_group_name = var.resource_group_name
  ttl                 = 300
  record              = var.container_app_fqdn

  depends_on = [azurerm_dns_zone.public]

  lifecycle {
    ignore_changes = [record]
  }
}

resource "azurerm_private_dns_zone" "postgres" {
  count = var.create_postgres_private_dns_zone ? 1 : 0

  name                = var.postgres_private_dns_zone_name
  resource_group_name = var.resource_group_name
}

resource "azurerm_private_dns_zone_virtual_network_link" "postgres" {
  count = var.create_postgres_private_dns_zone ? 1 : 0

  name                  = "${var.environment}-postgres-link"
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.postgres[0].name

  virtual_network_id = var.vnet_id

  registration_enabled = false

  depends_on = [azurerm_private_dns_zone.postgres]
}