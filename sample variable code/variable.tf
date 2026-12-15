#define the vaiable for location
variable "location" {
    description = "This is default location to deploy resources"
    type        = string
    default     = "westus"
    
        validation {
            condition    = contains(["eastus", "westeurope", "westus"], var.location)
            error_message = "prefered location is invalid please use eastus, westeurope or westus"
    }
}

#define the list variable for subnet address prefixes
variable "subnet_address_prefixes" {
    description = "This is the list of subnet address prefixes"
    type        = list(string)
    default     = ["10.0.1.0/24"]
    }

variable "subnet_address_prefixes-1" {
    description = "This is the list of subnet2 address prefixes"
    type        = list(string)
    default     = ["10.0.2.0/24"]
    }

    #define the variable for shortform of the account of vnet

variable "vnet_shortform" {
    description = "This is the shortform for vnet"
    type        = string
    default     = "weus"
        validation {
            condition    = contains(["eaus", "weteu", "weus"], var.vnet_shortform)
            error_message = "prefered location is invalid please use eaus, weteu or weus"

    }
}


variable "network-short" {
    description = "This is the shortform for vnet"
    type        = string
}

/*variable "combination" {
    description = "This is the combination of network-short and vnet_shortform"
    type        = string
}*/
