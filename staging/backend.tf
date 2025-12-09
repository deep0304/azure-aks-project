terraform{
     backend "azurerm" {
      resource_group_name  = "savetfstate"
      storage_account_name = "tfstateaccsave553"
      container_name       = "tfstate-stage"
      key                  = "terraform.tfstate"
  }
}
provider "azurerm" {
   # Configuration options
   features {}
   subscription_id = var.subscription_id
 }