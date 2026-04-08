resource "azurerm_managed_disk" "data_disk_01" {
  name                 = "data_disk_01"
  resource_group_name  = azurerm_resource_group.rg_01.name
  location             = azurerm_resource_group.rg_01.location
  storage_account_type = "Standard_LRS"
  create_option        = "Empty"
  disk_size_gb         = 50
}

resource "azurerm_virtual_machine_data_disk_attachment" "disk_attach" {
  managed_disk_id    = azurerm_managed_disk.data_disk_01.id
  virtual_machine_id = azurerm_linux_virtual_machine.linux_vm_01.id
  #......windows virtual machine
  #virtual_machine_id = azurerm_windows_virtual_machine.windows_vm_01.id
  lun                = 1
  caching            = "ReadWrite"
}



/*.......Logical Unit Number (must be unique per disk)
After Deployment
    >Disk is attached but not usable yet:

Linux: (bash)
    > lsblk
    > sudo mkfs.ext4 /dev/sdc
    > sudo mount /dev/sdc /mnt
Windows:
    >Go to Disk Management
    >Initialize + format disk
...............*/