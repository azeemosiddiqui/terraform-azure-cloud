terraform {
  backend "azurerm" {
    resource_group_name = "rg1"
    storage_account_name = "storageaccount9211"
    container_name = "container9211"
    key = "prod/rg/terraform.tfstate"
  }
}

#Note: backend.tf  #key = "prod/terraform.tfstate"#   even if we dont create these directories inside stg-account container it will be created automatically.