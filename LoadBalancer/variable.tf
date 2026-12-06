variable "vnetcidr" {}
# variable "vms" {
# type        = map(string)
  
# }


variable "vms" {
  type = map(object({
    vm_name     = string
    subnet_name = string
    subnet_cidr = string
    nic_name    = string
  }))
}
