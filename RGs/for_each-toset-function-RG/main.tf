resource "azurerm_resource_group" "rg-block" {
  for_each = toset(var.RG-Names)

  name = each.value
  location = "eastus"
  }



###***Without variable block***###
/*
resource "azurerm_resource_group" "rg-block" {
  for_each = toset(["RG1-for_each","RG2-for_each"])

  name = each.value
  location = "eastus"
  }
*/
