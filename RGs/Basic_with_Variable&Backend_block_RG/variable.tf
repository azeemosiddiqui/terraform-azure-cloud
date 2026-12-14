variable "rg-name" {
  type = string
  default = "prod-rg"
  description = "RG for Prod ENV"
}

variable "rg-location" {
  type = string
  default = "eastus"
  description = "RG-Location for Prod ENV"
}

#Note: If we dont pass value from "terraform.tfvars" it will take default from "variable.tf" if defined