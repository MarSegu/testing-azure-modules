variable "key_vault_name" {
  type        = string
  description = "Key Vault name. Must be globally unique, 3-24 characters, only alphanumeric and hyphens."
}

variable "resource_group_name" {
  type        = string
}

variable "location" {
  type        = string
}

variable "sku_name" {
  type        = string
  default     = "standard"
}

variable "soft_delete_retention_days" {
  type        = number
  default     = 7
}

variable "purge_protection_enabled" {
  type        = bool
  default     = false
}

variable "enable_rbac_authorization" {
  type        = bool
  default     = true
}

variable "public_network_access_enabled" {
  type        = bool
  default     = true
}

variable "network_default_action" {
  type        = string
  default     = "Allow"
}

variable "network_bypass" {
  type        = string
  default     = "AzureServices"
}

variable "allowed_subnet_ids" {
  type        = list(string)
  default     = []
}

variable "allowed_ip_rules" {
  type        = list(string)
  default     = []
}

variable "secrets_user_principal_ids" {
  type        = list(string)
  default     = []
}

variable "tags" {
  type        = map(string)
  default     = {}
}