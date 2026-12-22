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
    virtual_machine {
      delete_os_disk_on_deletion = true
    }
    key_vault {
      purge_soft_delete_on_destroy = true
    }
  }
  storage_use_azuread = true
  subscription_id     = "064a3714-b1ce-4500-9911-b0b37a2aa73b"
}

#create the backend for statefile in az
/*terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-backend"
    storage_account_name = "azbackendstate"
    container_name       = "tf-state"
    key                  = "prod-terraform.tfstate"
  }
}*/