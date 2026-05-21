variable "container_app_name" {
  description = "Container App name"
  type        = string
}

variable "container_app_environment_name" {
  description = "Container App Environment name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "image" {
  description = "Container image"
  type        = string
}

variable "cpu" {
  description = "CPU allocation"
  type        = number
  default     = 0.25
}

variable "memory" {
  description = "Memory allocation"
  type        = string
  default     = "0.5Gi"
}

variable "registry_server" {
  description = "Azure Container Registry login server"
  type        = string
}

variable "registry_username" {
  description = "Azure Container Registry admin username"
  type        = string
  default     = ""
}

variable "registry_password" {
  description = "Azure Container Registry admin password"
  type        = string
  default     = ""
  sensitive   = true
}

variable "subnet_id" {
  description = "Subnet ID for Container App Environment"
  type        = string
}

variable "log_analytics_workspace_id" {
  description = "Log Analytics Workspace ID for Container App Environment"
  type        = string
  default     = ""
}

variable "azure_ad_tenant_id" {
  type        = string
  default     = ""
  description = "Azure AD Tenant ID for JWT validation"
}

variable "azure_ad_client_id" {
  type        = string
  default     = ""
  description = "Azure AD Client ID for JWT validation"
}

variable "jwt_secret" {
  type        = string
  default     = ""
  sensitive   = true
  description = "JWT secret for validation"
}

variable "database_host" {
  type        = string
  default     = ""
  description = "PostgreSQL database host"
}

variable "database_password" {
  type        = string
  default     = ""
  sensitive   = true
  description = "PostgreSQL database password"
}