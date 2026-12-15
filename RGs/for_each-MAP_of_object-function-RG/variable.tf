variable "RGs" {
    type = map(object({
      name = string
      location = string
    }))

    description = "RGs with for_each & map of object function"
  
}