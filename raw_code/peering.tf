resource "azurerm_virtual_network_peering" "vnet_01_to_vnet_02" {
    name = "vnet_01_to_vnet_02"
    resource_group_name = azurerm_resource_group.rg_01.name
    virtual_network_name = azurerm_virtual_network.vnet_01.name
    remote_virtual_network_id = azurerm_virtual_network.vnet_02.id
}

resource "azurerm_virtual_network_peering" "vnet_02_to_vnet_01" {
  name = "vnet_02_to_vnet_01"
  resource_group_name = azurerm_resource_group.rg_01.name
  virtual_network_name = azurerm_virtual_network.vnet_02.name
  remote_virtual_network_id = azurerm_virtual_network.vnet_01.id
}