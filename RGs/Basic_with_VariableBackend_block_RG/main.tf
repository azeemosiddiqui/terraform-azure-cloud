resource "azurerm_resource_group" "rg-block" {
    name = var.rg-name
    location = var.rg-location
}


###
/*
resource "azurerm_resource_group" "rg-block" {
    name = "prod-rg"
    location = "eastus"
}
*/