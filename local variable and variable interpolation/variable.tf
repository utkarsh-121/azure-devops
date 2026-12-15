#define varable for location
variable "location" {
    description = "This is default location to deploy resources"
    type        = string
    default     = "eastus"
    
        validation {
            condition    = contains(["eastus", "westeurope", "westus"], var.location)
            error_message = "prefered location is invalid please use eastus, westeurope or westus"
}
}

variable "environment" {
    description = "This is the environment for resource group"
    type        = string
    default     = "Production"
}
