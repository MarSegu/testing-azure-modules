resource "azurerm_storage_account" "this" {
  name                     = var.storage_account_name
  resource_group_name      = var.resource_group_name
  location                 = var.location

  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type

  account_kind = var.account_kind

  access_tier = var.access_tier

  public_network_access_enabled   = var.public_network_access_enabled
  allow_nested_items_to_be_public = false

  min_tls_version = "TLS1_2"

  shared_access_key_enabled = true

  infrastructure_encryption_enabled = false

  network_rules {
    default_action             = var.network_default_action
    bypass                     = var.network_bypass
    virtual_network_subnet_ids = var.allowed_subnet_ids
    ip_rules                   = var.allowed_ip_rules
  }

  blob_properties {
    versioning_enabled = true

    delete_retention_policy {
      days = 7
    }

    container_delete_retention_policy {
      days = 7
    }
  }

  tags = var.tags
}

resource "azurerm_storage_container" "containers" {
  for_each = toset(var.storage_containers)

  name                  = each.value
  storage_account_id    = azurerm_storage_account.this.id
  container_access_type = "private"

  depends_on = [azurerm_storage_account.this]
}