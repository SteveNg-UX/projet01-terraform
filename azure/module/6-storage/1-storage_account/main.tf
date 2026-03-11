resource "azurerm_storage_account" "az_store_account" {
  name                     = "${var.name_project}_az_store_account"
  resource_group_name      = var.azure_rg_name
  location                 = var.azure_location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}