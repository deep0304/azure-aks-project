data "azuread_client_config" "current" {
}
resource "azurerm_key_vault" "main" {
  name                        = var.key_vault_name
  location                    = var.loc_name
  resource_group_name         = var.rg_name
  enabled_for_disk_encryption = true
  # subscription_id = var.subscription_id
  tenant_id                   = data.azuread_client_config.current.tenant_id
  soft_delete_retention_days  = 7
  purge_protection_enabled    = false
  # service_principal_name        = var.service_principal_name
  # service_principal_object_id   = var.service_principal_object_id
  # service_principal_tenant_id   = var.service_principal_tenant_id

  sku_name = "standard"
  # enable_rbac_authorization = true
  access_policy {
    tenant_id = data.azuread_client_config.current.tenant_id
    object_id = data.azuread_client_config.current.object_id

    secret_permissions = [
      "Get",
      "List",
      "Set",
      "Delete",
      "Recover",
      "Backup",
      "Restore"
    ]
  }
}