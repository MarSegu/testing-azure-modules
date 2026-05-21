variable "storage_account_name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "account_tier" {
  type    = string
  default = "Standard"
}

variable "account_replication_type" {
  type    = string
  default = "LRS"
}

variable "account_kind" {
  type    = string
  default = "StorageV2"
}

variable "access_tier" {
  type    = string
  default = "Hot"
}

variable "public_network_access_enabled" {
  type    = bool
  default = true
}

variable "network_default_action" {
  type    = string
  default = "Allow"
}

variable "network_bypass" {
  type    = list(string)
  default = ["AzureServices"]
}

variable "allowed_subnet_ids" {
  type    = list(string)
  default = []
}

variable "allowed_ip_rules" {
  type    = list(string)
  default = []
}

variable "storage_containers" {
  type = list(string)

  default = [
    "tracking",
    "artifacts",
    "logs"
  ]
}

variable "tags" {
  type    = map(string)
  default = {}
}