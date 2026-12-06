vnetcidr = ["10.0.0.0/16"]

vms = {
  "vm1" = {
    vm_name     = "web-vm"
    subnet_name = "web-subnet"
    subnet_cidr = "10.0.1.0/24"
    nic_name    = "web-nic"
  }

  "vm2" = {
    vm_name     = "app-vm"
    subnet_name = "app-subnet"
    subnet_cidr = "10.0.2.0/24"
    nic_name    = "app-nic"
  }

  "vm3" = {
    vm_name     = "db-vm"
    subnet_name = "db-subnet"
    subnet_cidr = "10.0.3.0/24"
    nic_name    = "db-nic"
  }
}
