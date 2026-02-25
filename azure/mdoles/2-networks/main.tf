module "vnet" {
  source              = "./vnet"
  name_project        = var.name_project
  az_vnet_scope       = var.az_vnet_scope
  azure_rg_name       = var.azure_rg_name
  azure_location      = var.azure_location
  az_subnet_private   = var.az_subnet_private
  az_pip_alloc_method = var.az_pip_alloc_method
}

module "gateway" {
  source  = "./gateway"
  azure_rg_name     = var.azure_rg_name
  azure_rg_location = var.azure_rg_location
}

module "nsg" {
  source  = "./nsg"
  azure_rg_name     = var.azure_rg_name
  azure_rg_location = var.azure_rg_location
}