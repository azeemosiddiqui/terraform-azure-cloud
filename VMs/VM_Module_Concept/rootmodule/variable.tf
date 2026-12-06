# Resource Group
variable "rg_name" {
  type = string
}

variable "location" {
  type = string
}

# Virtual Network
variable "vnet_name" {
  type = string
}

variable "address_space" {
  type = list(string)
}

# Subnet
variable "subnet_name" {
  type = string
}

variable "address_prefixes" {
  type = list(string)
}

# Public IP
variable "publicip_name" {
  type = string
}

# Network Interface
variable "nic_name" {
  type = string
}

# Virtual Machine
variable "vm_name" {
  type = string
}

variable "vm_size" {
  type = string
}

variable "admin_username" {
  type = string
}

variable "admin_password" {
  type      = string
  sensitive = true
}