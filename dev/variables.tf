variable "subscription_id" {
  description = "The Subscription ID for the Azure resources."
  type        = string
}
variable "rg_name" {
  description = "The name of the Resource Group."
  type        = string
  default     = "aks-resource-group-dev"
}
variable "loc_name" {
  description = "The location for the Resource Group."
  type        = string
  default     = "East Asia"
}
variable "key_vault_name" {
  description = "The name of the Key Vault to be created."
  type        = string
  default     = "tflakshya553dev"
}
variable "client_id" {
  description = "The Client ID of the Service Principal."
  type        = string
}
variable "client_secret" {
  description = "The Client Secret of the Service Principal."
  type        = string
}