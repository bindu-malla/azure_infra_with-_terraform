resource "azurerm_network_security_group" "nsg_01" {
  name = "nsg_01"
  resource_group_name = azurerm_resource_group.rg_01.name
  location = azurerm_resource_group.rg_01.location
  security_rule {
    name = "allow_22"
    priority = 1000
    direction = "Inbound"
    access = "Allow"
    protocol = "Tcp"
    source_port_range = "*"
    destination_port_range = "22"
    source_address_prefix = "*"
    destination_address_prefix = "*"
  }
  security_rule {
    name = "allow_80"
    priority = 2000
    direction = "Inbound"
    access = "Allow"
    protocol = "Tcp"
    source_port_range = "*"
    destination_port_range = "80"
    source_address_prefix = "*"
    destination_address_prefix = "*"
  }
  tags = {
    owner="Bindu"
    environment="dev"
  }
}

#.....NSG Subnet Association
resource "azurerm_subnet_network_security_group_association" "nsg_01_vnet_01_private_subnet" {
  subnet_id = azurerm_subnet.private_subnet.id
  network_security_group_id = azurerm_network_security_group.nsg_01.id
}