# condition for fact check

/*resource "azurerm_resource_group" "rg_09" {
  name     = "conditon-rg_09"
  location = "eastus"
}

# using loop condition expression (count)

resource "azurerm_resource_group" "rgs" {
  count    = 3
  name     = "conditon-rg-${count.index + 1}"
  location = "eastus"
}

# create 3 nsg inside the above rg

resource "azurerm_network_security_group" "nsg" {
  count               = 3
  name                = "nsg-${count.index + 1}"
  location            = "eastus"
  resource_group_name = azurerm_resource_group.rgs[count.index].name
}*/


/*#create resource group
resource "azurerm_resource_group" "dev-rg" {
  count    = var.if_this_new_rg == true ? 2 : 3
  name     = "my-test-rg_${count.index + 1}"
  location = var.location
  tags = {
    printtime = timestamp()
  }
}

/*#create nsg in resource group
resource "azurerm_network_security_group" "nsg-5" {
  count               = 3
  name                = "nsg-5-ng_${count.index + 1}"
  location            = azurerm_resource_group.dev-rg[count.index].location
  resource_group_name = azurerm_resource_group.dev-rg[count.index].name
}

#create subnet 


/*
#create vnet inside resource group
resource "azurerm_virtual_network" "example" {
  name                = "vnet-1"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.dev-rg.location
  resource_group_name = azurerm_resource_group.dev-rg.name
}

#subnet inside vnet
resource "azurerm_subnet" "subnet09" {
  name                 = "subnet1"
  resource_group_name  = azurerm_resource_group.dev-rg.name
  virtual_network_name = azurerm_virtual_network.example.name
  address_prefixes     = ["10.0.1.0/24"]
}

resource "azurerm_subnet" "subnet10" {
  name                 = "subnet2"
  resource_group_name  = azurerm_resource_group.dev-rg.name
  virtual_network_name = azurerm_virtual_network.example.name
  address_prefixes     = ["10.0.2.0/24"]
}*


#conditional Expression


#create sample resource group with conditional expression with count
resource "azurerm_resource_group" "utkarsh" {
  count    = 3
  name     = count.index == 1 ? "dev-rg1" : (count.index == 2 ? "prd-rg1" : "sit-rg1")
  location = var.location
  tags = {
    printtime = timestamp()
  }
}*/

#create resource group for DB

resource "azurerm_resource_group" "utkarsh" {
  name     = "utkarsh-db-rg01"
  location = var.location
  tags = {
    printtime = timestamp()
  }
}