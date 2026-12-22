# variable for resource group
variable "environment" {
  type    = string
  default = "dev"
}

variable "location" {
  default = "useast"
}
variable "if_this_new_rg" {
  type    = bool
  default = false
}

variable "tags" {
  type = map(string)
  default = {
    environment = "sit"
    location    = "useast"
  }
}

