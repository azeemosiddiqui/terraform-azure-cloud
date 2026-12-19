terraform {
  backend "azurerm" {
    resource_group_name  = "rg1"
    storage_account_name = "storageaccount9211"
    container_name       = "container9211"
    key                  = "prod/vnet3/terraform.tfstate"
  }
}
