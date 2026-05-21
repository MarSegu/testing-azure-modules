variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "server_name" {
  type = string
}

variable "administrator_login" {
  type = string
}

variable "administrator_password" {
  type      = string
  sensitive = true
}

variable "sku_name" {
  type    = string
  default = "B_Standard_B1ms"
}

variable "postgresql_version" {
  type    = string
  default = "16"
}

variable "storage_mb" {
  type    = number
  default = 32768
}

variable "subnet_id" {
  type = string
}

variable "vnet_id" {
  type = string
}

variable "private_dns_zone_name" {
  type    = string
  default = "privatelink.postgres.database.azure.com"
}