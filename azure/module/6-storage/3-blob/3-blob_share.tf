resource "azurerm_data_share_account" "az_blob_storage_share_account" {
  name                  = "${var.name_project}_az_bs_dsa"
  location              = var.azure_location
  resource_group_name   = var.azure_rg_name
  identity {
    type = "SystemAssigned"
  }
}

resource "azurerm_data_share" "az_data_share" {
  name       = "${var.name_project}_az_ds"
  account_id = azurerm_data_share_account.az_blob_storage_share_account.id
  kind       = "CopyBased"
}

data "azuread_service_principal" "az_service_principal" {
  display_name = azurerm_data_share_account.az_blob_storage_share_account.name
}

resource "azurerm_role_assignment" "az_role_assign" {
  scope                = azurerm_storage_account.az_store_account.id
  role_definition_name = "Storage Blob Data Reader"
  principal_id         = data.azuread_service_principal.az_service_principal.object_id
}

resource "azurerm_data_share_dataset_blob_storage" "az_blob_storage_data_share" {
  name           = "${var.name_project}_az_ds_bs"
  data_share_id  = azurerm_data_share.az_data_share.id
  container_name = azurerm_storage_container.az_storeage_container.name
  storage_account {
    name                = azurerm_storage_account.az_store_account.name
    resource_group_name = azurerm_storage_account.az_store_account.resource_group_name
    subscription_id     = var.az_subscription_id
  }
  file_path = "${var.name_project}_az_ds_bs_file.txt"
  depends_on = [
    azurerm_role_assignment.az_role_assign,
  ]
}