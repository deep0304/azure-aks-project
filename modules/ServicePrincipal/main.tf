data "azurerm_client_config" "current" {
}


data "azuread_application" "main" {
  client_id = var.client_id
}

data "azuread_service_principal" "main" {
  display_name = var.client_id
}
