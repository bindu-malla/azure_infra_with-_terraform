resource "azurerm_network_interface" "nic_01" {
    name = "nic_01"
    resource_group_name = azurerm_resource_group.rg_01.name
    location = azurerm_resource_group.rg_01.location
    ip_configuration {
      name="internal"
      subnet_id = azurerm_subnet.private_subnet.id
      private_ip_address_allocation = "Dynamic"
      public_ip_address_id = azurerm_public_ip.pip_01.id
    }
  
}