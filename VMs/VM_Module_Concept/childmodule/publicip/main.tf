
# Public IP
resource "azurerm_public_ip" "pip" {
  name                = var.publicip_name
  location            = var.location
  resource_group_name = var.rg_name

  allocation_method = "Static"
  sku               = "Standard"
}

# Variables
variable "publicip_name" {
  type = string
}

variable "location" {
  type = string
}

variable "rg_name" {
  type = string
}

# Outputs
output "public_ip_id" {
  value = azurerm_public_ip.pip.id
}

output "public_ip_address" {
  value = azurerm_public_ip.pip.ip_address
}
