#crete resource group in AZ
resource "azurerm_resource_group" "rg" {
  name     = "prod-rg-for-vm"
  location = var.location

  #assign tages to resource group
  tags = {
    environment = "Production"
  }
}

#create the vnet inside the resource group and create 3 subnet inside the vnet
resource "azurerm_virtual_network" "vnet" {
  name                = "prod-${local.combination}-01"
  address_space       = ["10.0.0.0/16"]
    location            = var.location
    resource_group_name = azurerm_resource_group.rg.name
}

resource "azurerm_virtual_network" "vnet-01" {
  name                = "dev-${local.combination}-01"
  address_space       = ["10.1.0.0/16"]
    location            = var.location
    resource_group_name = azurerm_resource_group.rg.name
}

#create 3 subnet inside the vnet
resource "azurerm_subnet" "subnet-1" {
  name                 = "prod-sub-1"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
    address_prefixes     = var.subnet_address_prefixes
}

resource "azurerm_subnet" "subnet-2" {
  name                 = "prod-sub-2"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
    address_prefixes     = var.subnet_address_prefixes-1
}

output "print_value_of_local_variable" {
  value = local.combination
}