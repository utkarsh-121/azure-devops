#create the resource group for backend statefile in az
resource "azurerm_resource_group" "rg_backend" {
    name    = "rg-terraform-backend"
    location = "eastus"
}

#create the storage account for backend statefile in az
resource "azurerm_storage_account" "sa_backend" {
    name                     = "azbackendstate"
    resource_group_name      = azurerm_resource_group.rg_backend.name
    location                 = azurerm_resource_group.rg_backend.location
    account_tier             = "Standard"
    account_replication_type = "LRS"
}

#create the storage container for backend statefile in az
resource "azurerm_storage_container" "sc_backend" {
  name                  = "tf-state"
  storage_account_id    = azurerm_storage_account.sa_backend.id
  container_access_type = "private"
}


#import the resource group and tag which created in az manually
resource "azurerm_resource_group" "rg-import" {
  name     = "import-tf"
  location = "eastus"

  #assign tages to resource group
  tags = {
    account = "Production"
  }
}

#import the vnet which created in az manually
resource "azurerm_virtual_network" "vnet-import" {
  name                = "import-vnet-01"
  address_space       = ["10.0.0.0/16"]
    location            = azurerm_resource_group.rg-import.location
    resource_group_name = azurerm_resource_group.rg-import.name

#subnet inside the vnet which created in az manually
subnet {
    name             = "dev-sub-1"
    address_prefixes = ["10.0.1.0/24"]
    default_outbound_access_enabled = false
     }

tags = {
    environment = "dev"
  }

}