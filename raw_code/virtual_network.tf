resource "azurerm_virtual_network" "vnet_01" {
    name = "we_vnet_01"
    resource_group_name = azurerm_resource_group.rg_01.name
    location =  azurerm_resource_group.rg_01.location
    address_space = ["172.16.0.0/16"]
    tags = {
        owner="Bindu"
        environment="dev"
    }
  
}

resource "azurerm_subnet" "private_subnet" {
  name = "private_subnet"
  resource_group_name = azurerm_resource_group.rg_01.name
  virtual_network_name = azurerm_virtual_network.vnet_01.name
  address_prefixes = ["172.16.1.0/24"]
}

resource "azurerm_subnet" "public_subnet" {
    name = "public_subnet"
    resource_group_name = azurerm_resource_group.rg_01.name
    virtual_network_name = azurerm_virtual_network.vnet_01.name
    address_prefixes = ["172.16.2.0/24"]
}


#.......second virtual network for peering.........#
resource "azurerm_virtual_network" "vnet_02" {
  name = "we_vnet_02"
  resource_group_name = azurerm_resource_group.rg_01.name
  location = azurerm_resource_group.rg_01.location
  address_space = ["10.16.0.0/16"]
  tags={
    owner="Bindu"
    env="dev"
  }
}

resource "azurerm_subnet" "peering_subnet" {
  name = "peering_subnet"
  resource_group_name = azurerm_resource_group.rg_01.name
  virtual_network_name = azurerm_virtual_network.vnet_02.name
  address_prefixes = ["10.16.1.0/24"]
}
