resource "azurerm_storage_account" "sarawcode" {
    name="sarawcode"
    resource_group_name = azurerm_resource_group.rg_01.name
    location=azurerm_resource_group.rg_01.location
    account_tier = "Standard"
    account_replication_type = "LRS"
    tags = {
      owner="Bindu"
      environment="dev"
    }
  
}