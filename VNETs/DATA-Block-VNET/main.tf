terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.72.0"
    }
  }

  # Azure Remote Backend
  backend "azurerm" {
    resource_group_name  = "rg1"
    storage_account_name = "storageaccount9211"
    container_name       = "container9211"
    key                  = "prod/vnet2/terraform.tfstate"
  }
}

# Provider Configuration
provider "azurerm" {
  features {}
}

# DATA BLOCK - Existing Resource Group For VNET,  
data "azurerm_resource_group" "rg-block" {
    name = "data-rg1"   # give actual rg name which is in Azure portal                  
}

# Create Virtual Network
resource "azurerm_virtual_network" "vnet-block" {
  name                = "az-vnet-data-block"
  location            = data.azurerm_resource_group.rg-block.location
  resource_group_name = data.azurerm_resource_group.rg-block.name
  address_space       = ["10.0.0.0/16"]
}