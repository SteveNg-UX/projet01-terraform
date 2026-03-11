resource "azurerm_storage_container" "az_storeage_container" {
  name                  = "${var.name_project}_az_stg_ctn"
  storage_account_id    = azurerm_storage_account.az_store_account.id
  container_access_type = "private"
}