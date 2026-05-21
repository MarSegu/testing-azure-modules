variable "resource_group_name" {
  type        = string
  description = "Resource group name"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "log_analytics_workspace_name" {
  type        = string
  description = "Name of the Log Analytics Workspace"
}

variable "application_insights_name" {
  type        = string
  description = "Name of the Application Insights instance"
}

variable "sku" {
  type        = string
  default     = "PerGB2018"
  description = "SKU for Log Analytics Workspace"
  validation {
    condition     = contains(["Free", "PerGB2018", "PerNode", "Premium", "Standalone", "Unlimited"], var.sku)
    error_message = "SKU must be one of: Free, PerGB2018, PerNode, Premium, Standalone, Unlimited"
  }
}

variable "retention_in_days" {
  type        = number
  default     = 30
  description = "Log retention in days (30-730)"
  validation {
    condition     = var.retention_in_days >= 30 && var.retention_in_days <= 730
    error_message = "Retention must be between 30 and 730 days"
  }
}

variable "application_type" {
  type        = string
  default     = "web"
  description = "Application type for Application Insights"
  validation {
    condition     = contains(["web", "other", "java", "Node.JS"], var.application_type)
    error_message = "Application type must be one of: web, other, java, Node.JS"
  }
}

# Container Registry diagnostic settings (optional)
variable "container_registry_id" {
  type        = string
  default     = ""
  description = "Container Registry resource ID for diagnostic settings"
}

variable "acr_log_categories" {
  type        = list(string)
  default     = ["ContainerRegistryRepositoryEvents", "ContainerRegistryLoginEvents"]
  description = "Log categories to enable for Container Registry"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to apply to resources"
}

variable "enable_container_registry_diagnostics" {
  type    = bool
  default = false
}