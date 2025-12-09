 terraform{
    backend "azurerm" {
      resource_group_name  = "savetfstate"
      storage_account_name = "tfstateaccsave553"
      container_name       = "tfstate-dev"
      key                  = "terraform.tfstate"
  }
 }
 provuder "azurerm" {
   # Configuration options
   features {
     key_vault {
      purge_soft_delete_on_destroy    = true
      
    }
   }
   subscription_id = var.subscription_id
 }