#  variable "subscription_id" {
#   description = "The Subscription ID for the Azure resources."
#   type        = string

# }
variable "key_vault_name" {
  description = "The name of the Key Vault."
  type        = string
}
variable "rg_name" {
  description = "The name of the Resource Group."
  type        = string
}
variable "loc_name" {
  description = "The location for the Resource Group."
  type        = string

}
# variable "service_principal_name" {
#     type = string
# }

# variable "service_principal_object_id" {}
# variable "service_principal_tenant_id" {}