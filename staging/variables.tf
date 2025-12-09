
variable "subscription_id" {
  description = "The Subscription ID for the Azure resources."
  type        = string
}
variable "rg_name" {
  description = "The name of the Resource Group."
  type        = string
  default     = "aks-resource-group-stage"
}
variable "loc_name" {
  description = "The location for the Resource Group."
  type        = string
  default     = "East Asia"
}
variable "key_vault_name" {
  description = "The name of the Key Vault to be created."
  type        = string
  default     = "tflakshya553stage"
}