resource "azurerm_resource_group" "rg-block-MAP" {
  for_each = var.RGs

  name = each.value.name
  location = each.value.location
  }



###***Without variable block***###

/*
resource "azurerm_resource_group" "rg-block-MAP" {
  for_each = {
  "rg1" = {
      name = "RG1-Map_object"
      location = "eastus"
  }
  "rg2" = {
      name = "RG2-Map_object"
      location = "westus"
  }
  "rg3" = {
      name = "RG3-Map_object"
      location = "centralindia"
  }
  }

  name = each.value
  location = "eastus"
  }


*/
