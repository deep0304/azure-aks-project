terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.55.0"
    }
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