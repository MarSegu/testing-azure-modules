variable "location" {
  type = string
}

variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

# Container Registry variables
variable "container_registry_name" {
  type = string
}

# Container App variables
variable "container_app_name" {
  type = string
}

variable "container_app_environment_name" {
  type = string
}

variable "container_image" {
  type = string
}

variable "name" {
  type = string
}

# resource group variables
variable "resource_group_name" {
  type = string
}
variable "sku" {
  type = string
}

# Application Gateway variables
variable "vnet_name" {
  type = string
}

#networking

variable "vnet_address_space" {
  type = list(string)
}

variable "container_apps_subnet_cidr" {
  type = string
}

variable "database_subnet_cidr" {
  type = string
}

variable "bastion_subnet_cidr" {
  type = string
}

#PostgreSQL variables
variable "postgresql_server_name" {
  type = string
}

variable "postgresql_admin_username" {
  type = string
}

variable "postgresql_admin_password" {
  type      = string
  sensitive = true
}

#DNS 
variable "public_dns_zone_name" {
  type = string
}

#Key Vault variables
variable "key_vault_name" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}

#Storage Account variables
variable "storage_account_name" {
  type = string
}

#monitor_alerts variables
variable "monitor_action_group_name" {
  type    = string
  default = "ag-monitor-alerts"
}

variable "monitor_action_group_short_name" {
  type    = string
  default = "monag"
}

variable "monitor_email_receivers" {
  type = list(object({
    name          = string
    email_address = string
  }))
  default = []
}