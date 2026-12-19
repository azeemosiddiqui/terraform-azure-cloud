# Read existing Resource Groups from Azure
data "azurerm_resource_group" "rg-block" {
  for_each = { "datablock1" = "data-rg1", "datablock2" = "data-rg2" }  # Read both RGs using unique keys
  name = each.value             # Take actual RG name because Azure needs the real name
}

# Create one VNet inside each existing RG
resource "azurerm_virtual_network" "vnet-block" {
  for_each = data.azurerm_resource_group.rg-block # Use both RGs returned by data block

  name = "VNET-${each.key}"                # Use map key to give each VNet a unique name
  location = each.value.location           # Take location from the same RG
  resource_group_name = each.value.name    # Take actual RG name to create VNet inside it
  address_space = ["10.0.0.0/16"]          # Give VNet its IP range
 #address_space = each.key == "datablock1" ? ["10.0.0.0/16"] : ["192.168.0.0/16"] # Give different CIDR to each VNet
}

/*
Logic: 
? means IF 
: means ELSE
- If key is datablock1 → first CIDR.
- Otherwise → second CIDR.
*/