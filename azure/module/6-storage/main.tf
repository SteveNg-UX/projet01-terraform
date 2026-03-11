module "az_store_account" {
  source = "./1-storage_account"
  azure_rg_name   = var.azure_rg_name
  name_project    = var.name_project
  azure_location  = var.azure_location
}

module "az_store_container" {
  source = "./2-storage_container"
  name_project    = var.name_project
  az_store_account_id = module.az_store_account.az_store_account_id
}

module "az_storage_blob" {
  source                      = "./3-blob"
  azure_rg_name               = var.azure_rg_name
  name_project                = var.name_project
  azure_location              = var.azure_location
  az_store_account_name       = module.az_store_account.az_store_account_name
  az_store_account_id         = module.az_store_account.az_store_account_id
  az_storeage_container_name  = module.az_store_container.az_storeage_container_name
  az_subscription_id          = var.az_subscription_id
}