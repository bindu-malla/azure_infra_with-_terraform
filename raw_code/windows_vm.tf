resource "azurerm_windows_virtual_machine" "windows_vm_01" {
  name = "windows_vm_01"
  resource_group_name = azurerm_resource_group.rg_01.name
  location = azurerm_resource_group.rg_01.location
  size = "Standard_B1s"
  admin_username = "adminuser"
  admin_password = "admin@123"
  network_interface_ids = [azurerm_network_interface.nic_01.id]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2016-Datacenter"
    version   = "latest"
  }
}