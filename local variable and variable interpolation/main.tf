#create reource group
resource "azurerm_resource_group" "rg" {
  name     = "prod-rg-for-vm"
  location = var.location

  #assign tages to resource group
  tags = {
    environment = "${var.environment}"
  }
}

#create vnet inside the resource group
resource "azurerm_virtual_network" "vnet" {
  name                = "prod-vnet"
  address_space       = ["10.0.0.0/16"]
    location            = "rg-${azurerm_resource_group.rg.location}"
    resource_group_name = "rg-${azurerm_resource_group.rg.name}"

tags = {
    environment = var.environment
  }

}


