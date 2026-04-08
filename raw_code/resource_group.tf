resource "azurerm_resource_group" "rg_01" {
    name = "we_rg01"
    location = "West Europe"
    tags = {
        owner="Bindu"
        environment="dev"
    }
}

