resource "azurerm_linux_virtual_machine" "linux_vm_01" {
  name="linux_vm_01"
  resource_group_name = azurerm_resource_group.rg_01.name
  location = azurerm_resource_group.rg_01.location
  size                = "Standard_B1s"
  admin_username      = "adminuser"
  disable_password_authentication="false"
  admin_password="admin@123"
  network_interface_ids = [
    azurerm_network_interface.nic_01.id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}