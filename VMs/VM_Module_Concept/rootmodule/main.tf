# 1. Resource Group Module
module "rg" {
  source = "../childmodule/rg"

  rg_name  = var.rg_name
  location = var.location
}

# 2. Virtual Network Module
module "vnet" {
  source = "../childmodule/vnet"

  vnet_name     = var.vnet_name
  location      = var.location
  rg_name       = module.rg.rg_name
  address_space = var.address_space
}

# 3. Subnet Module
module "subnet" {
  source = "../childmodule/subnet"

  subnet_name      = var.subnet_name
  rg_name          = module.rg.rg_name
  vnet_name        = module.vnet.vnet_name
  address_prefixes = var.address_prefixes
}

# 4. Public IP Module
module "publicip" {
  source = "../childmodule/publicip"

  publicip_name = var.publicip_name
  location      = var.location
  rg_name       = module.rg.rg_name
}

# 5. Network Interface Module
module "nic" {
  source = "../childmodule/nic"

  nic_name     = var.nic_name
  location     = var.location
  rg_name      = module.rg.rg_name
  subnet_id    = module.subnet.subnet_id
  public_ip_id = module.publicip.public_ip_id
}

# 6. Virtual Machine Module
module "vm" {
  source = "../childmodule/vm"

  vm_name        = var.vm_name
  rg_name        = module.rg.rg_name
  location       = var.location
  vm_size        = var.vm_size
  admin_username = var.admin_username
  admin_password = var.admin_password
  nic_id         = module.nic.nic_id
}

# Outputs
output "vm_name" {
  value = module.vm.vm_name
}

output "vm_id" {
  value = module.vm.vm_id
}

output "public_ip" {
  value = module.publicip.public_ip_address
}