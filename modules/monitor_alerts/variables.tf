variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "action_group_name" {
  type    = string
  default = "ag-monitor-alerts"
}

variable "action_group_short_name" {
  type    = string
  default = "monag"
}

variable "email_receivers" {
  type = list(object({
    name          = string
    email_address = string
  }))
  default = []
}

variable "container_app_id" {
  type        = string
  description = "Azure Container App resource ID"
}

variable "postgresql_server_id" {
  type        = string
  description = "Azure PostgreSQL Flexible Server resource ID"
}

variable "log_analytics_workspace_id" {
  type        = string
  description = "Log Analytics Workspace resource ID"
}

variable "tags" {
  type    = map(string)
  default = {}
}