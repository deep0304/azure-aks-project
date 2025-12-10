 terraform{
    backend "azurerm" {
      resource_group_name  = "tf-rg"
      storage_account_name = "tfstateaccsave553"
      container_name       = "tfstate-dev"
      key                  = "dev.terraform.tfstate"
  }
 }
 provider "azurerm" {
   # Configuration options
   features {
     key_vault {
      purge_soft_delete_on_destroy    = true
      
    }
   }
   subscription_id = var.subscription_id
 }