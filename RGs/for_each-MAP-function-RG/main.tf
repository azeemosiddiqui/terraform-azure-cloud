resource "azurerm_resource_group" "rg-block-MAP" {
  for_each = var.RG-Names

  name = each.value
  location = "eastus"
  }



###***Without variable block***###
#*Method-1: Only with "each.value" function call
/*
resource "azurerm_resource_group" "rg-block-MAP" {
  for_each = {
  "rg1" = "RG1-map"
  "rg2" = "RG2-map"
  }

  name = each.value
  location = "eastus"
  }
*/

#*Method-2: Different Region
/*
resource "azurerm_resource_group" "rg-block-MAP" {
  for_each = {
  "RG1-map" = "eastus"
  "RG2-map" = "westus"
  }

  name = each.key
  location = each.value 
  }
*/


#*Method-3: Same Region
/*
resource "azurerm_resource_group" "rg-block-MAP" {
  for_each = {
  "RG1-map" = "eastus"
  "RG2-map" = "eastus"
  }

  name = each.key
  location = each.value
  }
*/