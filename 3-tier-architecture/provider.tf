terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
}

provider "azurerm" {
  features {

  }
  subscription_id = "064a3714-b1ce-4500-9911-b0b37a2aa73b"
  # Configuration options
}