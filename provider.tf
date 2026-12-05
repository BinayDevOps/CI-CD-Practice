terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.77.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "rg-practice"
    storage_account_name = "stgdev"
    container_name       = "tfstate"
    key                  = "binay.tfstate"
  }
}
provider "azurerm" {
  features {}

}