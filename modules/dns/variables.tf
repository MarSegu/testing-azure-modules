variable "resource_group_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "vnet_id" {
  type = string
}

variable "create_public_dns_zone" {
  type    = bool
  default = true
}

variable "public_dns_zone_name" {
  type = string
}

variable "create_postgres_private_dns_zone" {
  type    = bool
  default = true
}

variable "postgres_private_dns_zone_name" {
  type    = string
  default = "privatelink.postgres.database.azure.com"
}

variable "container_app_subdomain" {
  type        = string
  default     = "tracking"
  description = "Subdomain for Container App (e.g., tracking.yourdomain.com)"
}

variable "container_app_fqdn" {
  type        = string
  default     = ""
  description = "FQDN of the Container App to point DNS record to"
}