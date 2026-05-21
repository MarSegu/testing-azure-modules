variable "resource_group_name" {
  type        = string
  description = "Resource group name."
}

variable "location" {
  type        = string
  description = "Azure region."
}

variable "vnet_name" {
  type        = string
  description = "Virtual network name."
}

variable "address_space" {
  type        = list(string)
  description = "VNet address space."
}

variable "container_apps_subnet_name" {
  type        = string
  default     = "snet-container-apps"
}

variable "container_apps_subnet_cidr" {
  type        = string
  description = "Private subnet CIDR for Container Apps Environment."
}

variable "database_subnet_name" {
  type        = string
  default     = "snet-database"
}

variable "database_subnet_cidr" {
  type        = string
  description = "Private subnet CIDR for Azure PostgreSQL Flexible Server."
}

variable "bastion_subnet_name" {
  type        = string
  default     = "AzureBastionSubnet"
}

variable "bastion_subnet_cidr" {
  type        = string
  description = "Public subnet CIDR for Azure Bastion."
}