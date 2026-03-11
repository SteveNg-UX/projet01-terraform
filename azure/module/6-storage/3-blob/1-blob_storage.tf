resource "azurerm_storage_blob" "az_storage_blob" {
  name                   = "${var.name_project}_stg_blob_content.zip"
  storage_account_name   = var.az_store_account_name
  storage_container_name = var.az_storeage_container_name
  type                   = "Block"
  source                 = "${var.name_project}_stg_blob_local_file.zip"
}