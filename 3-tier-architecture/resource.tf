#create the hub resource group
resource "azurerm_resource_group" "hub-rg" {
  name     = "hub-rg-weu-aze-01"
  location = "eastus"

tags = {
  name = "hub-rg"
  deployementDate = timestamp()
}

lifecycle {
    ignore_changes = [ tags["deployementDate"] ]
}
}
#create the test resource group
resource "azurerm_resource_group" "test-rg" {
  name     = "test-rg-weu-aze-01"
  location = "eastus"

tags = {
  name = "test-rg"
  deployementDate = timestamp()
}

lifecycle {
    ignore_changes = [ tags["deployementDate"] ]
}
}


#create the prod resource group
resource "azurerm_resource_group" "prod-rg" {
  name     = "prod-rg-weu-aze-01"
  location = "eastus"

tags = {
  name = "prod-rg"
  deployementDate = timestamp()
}
lifecycle {
    ignore_changes = [ tags["deployementDate"] ]
}
}

#create network security group for db
resource "azurerm_network_security_group" "nsg-db-tst" {
  name                = "nsg-db-tst-weu-01"
  location            = azurerm_resource_group.test-rg.location
  resource_group_name = azurerm_resource_group.test-rg.name
}

#create network security group for be
resource "azurerm_network_security_group" "nsg-be-tst" {
  name                = "nsg-be-tst-weu-01"
  location            = azurerm_resource_group.test-rg.location
  resource_group_name = azurerm_resource_group.test-rg.name
}

#create network security group for fe
resource "azurerm_network_security_group" "nsg-fe-tst" {
  name                = "nsg-fe-tst-weu-01"
  location            = azurerm_resource_group.test-rg.location
  resource_group_name = azurerm_resource_group.test-rg.name
}

#create virtual network for hub
resource "azurerm_virtual_network" "vnet-test" {
  name                = "vnet-aze-test-weu-01"
  location            = azurerm_resource_group.test-rg.location
  resource_group_name = azurerm_resource_group.test-rg.name
  address_space       = ["172.18.0.0/24"]
  
  subnet {
    name             = "snet-db-tst-weu-01"
    address_prefixes = ["172.18.0.0/28"]
    security_group   = azurerm_network_security_group.nsg-db-tst.id
  }

  subnet {
    name             = "snet-be-tst-weu-01"
    address_prefixes = ["172.18.0.16/28"]
    security_group   = azurerm_network_security_group.nsg-be-tst.id
  }

 subnet {
    name             = "snet-fe-tst-weu-01"
    address_prefixes = ["172.18.0.48/28"]
    security_group   = azurerm_network_security_group.nsg-fe-tst.id
  }

}

#identify the data source azure key vault
data "azurerm_key_vault" "key-vault-vpn" {
  name                = "kv-azt-hub-weu-02"
  resource_group_name = "hub-rg-weu-aze-01"
}

output "vault_uri" {
  value = data.azurerm_key_vault.key-vault-vpn.vault_uri
}

#data source for key vault secret
data "azurerm_key_vault_secret" "vpn-secret" {
  name         = "az-vpn-access"
  key_vault_id = data.azurerm_key_vault.key-vault-vpn.id
}

/*output "secret_value" {
  value     = data.azurerm_key_vault_secret.vpn-secret.value
  #sensitive = true
}*/

data "azurerm_resource_group" "rg" {
  name = "test-rg-weu-aze-01"
}

#print the resource group id
output "resource_group_id" {
  value = data.azurerm_resource_group.rg.id
  description = "The ID of the resource group"
}