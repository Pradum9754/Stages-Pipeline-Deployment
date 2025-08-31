resource "azurerm_resource_group" "StagesRG" {
  name     = "Stages-rg"
  location = "West Europe"
}

resource "azurerm_storage_account" "StagesSTG" {
  name                     = "storagestages321"
  resource_group_name      = azurerm_resource_group.StagesRG.name
  location                 = azurerm_resource_group.StagesRG.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

resource "azurerm_storage_container" "Stagescon" {
  name                  = "stagescon"
  storage_account_id    = azurerm_storage_account.StagesSTG.id
  container_access_type = "private"
}