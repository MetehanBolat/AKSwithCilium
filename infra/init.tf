terraform {
  required_version = ">= 1.14.5, < 1.15"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 4.59, < 5.0.0"
      /*configuration_aliases = [
        azurerm.##SUB-ALIAS##,
      ]*/
    }
  }

  backend "azurerm" {
    subscription_id      = "##ST-SUBID##"
    resource_group_name  = "##ST-RG##"
    storage_account_name = "##ST-STORAGE##"
    container_name       = "##ST-CONTAINER##"
    key                  = "##ST-KEY##"
  }
}

provider "azurerm" {
  features {}
  #alias           = "##SUB-ALIAS##"
  subscription_id = "##SUB-ID##"
}

provider "azuread" {
  tenant_id = "##TENANT-ID##"
}
