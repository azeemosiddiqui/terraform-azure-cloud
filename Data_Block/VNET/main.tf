/*
data "azurerm_resource_group" "blockrg" {
  name = "az-RG-datablock"  
}

resource "azurerm_virtual_network" "blockvnet" {
  name = "az-data-block-vnet"  
  location = data.azurerm_resource_group.blockrg.location
  resource_group_name = data.azurerm_resource_group.blockrg.name
  address_space = ["10.0.0.0/16"]
  }
*/


###***With 2 RGs***###
data "azurerm_resource_group" "blockrg" {
    for_each = {
      datablock-rg1 = "az-RG-datablock" 
      datablock-rg2 = "az-RG-datablock2"
    }
    name = each.value
}

resource "azurerm_virtual_network" "blockvnet" {
   for_each = data.azurerm_resource_group.blockrg

   name = "vnet-${each.key}"
   location = each.value.location
   resource_group_name = each.value.name
   address_space = ["10.0.0.0/16"]
}
