# Resource Group
rg_name  = "dev-vm-rg"
location = "East US"

# Virtual Network
vnet_name     = "dev-vnet"
address_space = ["10.0.0.0/16"]

# Subnet
subnet_name      = "dev-subnet"
address_prefixes = ["10.0.1.0/24"]

# Public IP
publicip_name = "dev-vm-pip"

# Network Interface
nic_name = "dev-vm-nic"

# Virtual Machine
vm_name        = "dev-linux-vm"
vm_size        = "Standard_B1s"
admin_username = "azureuser"
admin_password = "ChangeThis@12345"