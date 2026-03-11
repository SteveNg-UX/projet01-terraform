resource "azurerm_storage_blob_inventory_policy" "az_storage_blob_policy" {
  storage_account_id = var.az_store_account_id
  rules {
    name                   = "${var.name_project}_az_stg_blob_rule_01"
    storage_container_name = var.az_store_account_name
    format                 = "Csv"
    schedule               = "Daily"
    scope                  = "Container"
    schema_fields = [
      "Name",
      "Last-Modified",
    ]
  }
}