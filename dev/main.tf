resource "azurerm_resource_group" "rg_dev" {
  name     = var.rg_name
  location = var.loc_name
}

# module "service_principal_dev" {
#   source = "../modules/ServicePrincipal"
#   service_principal_name = "aks-service-principal"
#   depends_on = [azurerm_resource_group.rg_dev]
# }
# resource "azurerm_role_assignment" "role_assignment_dev" {
#   scope                =  "/subscriptions/${var.subscription_id}/resourceGroups/${azurerm_resource_group.rg_dev.name }"
#   role_definition_name = "Contributor"
#   principal_id         = module.service_principal_dev.service_principal_object_id
#   depends_on = [module.service_principal_dev]
# }
module "key_vault_dev" {
  source = "../modules/KeyVault"
  key_vault_name              = var.key_vault_name
  loc_name                = var.loc_name
  rg_name        = var.rg_name
  # subscription_id             = var.subscription_id
  # service_principal_name        = module.service_principal_dev.service_principal_name
  # service_principal_object_id   = module.service_principal_dev.service_principal_object_id
  # service_principal_tenant_id   = module.service_principal_dev.service_principal_tenant_id
  

  # depends_on = [module.service_principal_dev]
}

resource "azurerm_key_vault_secret" "secret_dev" {
  name         = "aks-sp-secret"
  value        = var.client_secret
  key_vault_id = module.key_vault_dev.key_vault_id
  depends_on = [module.key_vault_dev]
}
data "azurerm_key_vault_secret" "use_secret" {
  name     = "aks-sp-secret"
  key_vault_id = module.key_vault_dev.key_vault_id
  depends_on = [azurerm_key_vault_secret.secret_dev]
}

module "aks_dev" {
  source = "../modules/AKS"
  cluster_name = "aks-cluster-dev"
  loc_name     = var.loc_name
  rg_name      = var.rg_name
  # service_principal_name = var.service_principal_name
  client_id              = var.client_id
  client_secret = data.azurerm_key_vault_secret.use_secret.value
  node_pool_name         = "agentpool"

  # depends_on = [module.service_principal_dev]
}
resource "local_file" "kubeconfig" {
  depends_on   = [module.aks_dev]
  filename     = "./kubeconfig"
  content      = module.aks_dev.config
}