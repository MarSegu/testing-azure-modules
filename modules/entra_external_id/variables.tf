variable "api_app_display_name" {
  description = "Display name for the Companion REST API app registration."
  type        = string
}

variable "client_app_display_name" {
  description = "Display name for the Smart Dial client app registration."
  type        = string
}

variable "api_identifier_name" {
  description = "Unique identifier name for the API URI. Example: companion-api-dev"
  type        = string
}

variable "api_scope_name" {
  description = "OAuth2 delegated permission scope exposed by the API."
  type        = string
  default     = "access_as_user"
}

variable "sign_in_audience" {
  description = "Who can sign in to the application."
  type        = string
  default     = "AzureADandPersonalMicrosoftAccount"
}

variable "client_redirect_uris" {
  description = "Redirect URIs for the Smart Dial client."
  type        = list(string)
  default     = []
}

variable "api_redirect_uris" {
  description = "Redirect URIs for the API app if needed."
  type        = list(string)
  default     = []
}