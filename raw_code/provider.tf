terraform {
  required_providers {
    azurerm={
        source="hashicorp/azurerm"
        version="4.67.0"
    }
  }
}

provider "azurerm" {
   features {
     
   }
   #configuration details
  #  subscription_id = ""
  #  tenant_id = ""
  #  client_id = ""
  #  client_secret = ""
}