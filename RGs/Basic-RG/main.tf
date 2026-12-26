# Terraform Configuration (Provider block)
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.72.0"
    }
  }
}

# Azure Provider
provider "azurerm" {
  features {}
}

# Resource Block
resource "azurerm_resource_group" "rg-block" {
    name = "rg-ado-new"
    location = "eastus"
  
}
