module "azure_rg" {
  source          = "./module/1-rg"
  name_project    = var.name_project
  azure_location  = var.azure_location
}

module "azure_networks" {
  source                    = "./module/2-networks"
  azure_rg_name             = module.azure_rg.azure_rg_name
  name_project              = var.name_project
  azure_location            = var.azure_location
  az_vnet_scope             = var.az_vnet_scope
  az_subnet_private_prefixe = var.az_subnet_private_prefixe
  az_pip_alloc_method       = var.az_pip_alloc_method
}

module "azure_vm" {
  source                = "./module/3-compute"
  azure_rg_name         = module.azure_rg.azure_rg_name
  name_project          = var.name_project
  azure_location        = var.azure_location
  az_subnet_private_id  = module.azure_networks.az_subnet_private_id
}

module "azure_storage" {
  source              = "./module/6-storage"
  azure_rg_name       = module.azure_rg.azure_rg_name
  name_project        = var.name_project
  azure_location      = var.azure_location
  az_subscription_id  = var.az_subscription_id
}