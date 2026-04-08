resource "azurerm_public_ip" "pip_01" {
  name = "pip_01"
  resource_group_name = azurerm_resource_group.rg_01.name
  location = azurerm_resource_group.rg_01.location
  allocation_method = "Static"
}