resource "azurerm_resource_group" "this" {
  name     = "rg-practice"
  location = "centraindia"

}
resource "azurerm_storage_account" "this" {
  name                     = "stg-binay"
  resource_group_name      = azurerm_resource_group.this.name
  location                 = azurerm_resource_group.this.location
  account_tier             = "Standard"
  account_replication_type = "GRS"

  tags = {
    environment = "dev"
  }
}