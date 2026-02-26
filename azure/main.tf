module "azure_rg" {
  source = "./modules/1-rg"
  name_project = var.name_project
  azure_location = var.azure_location
}

module "azure_networks" {
  source                    = "./modules/2-networks"
  azure_rg_name             = module.azure_rg.azure_rg_name
  name_project              = var.name_project
  az_vnet_scope             = var.az_vnet_scope
  azure_location            = var.azure_location
  az_subnet_private_prefixe = var.az_subnet_private_prefixe
  az_pip_alloc_method       = var.az_pip_alloc_method
}

#module "azure_vm" {
#  source = "./modules/vm"
#}

#module "azure_db" {
#  source = "./modules/db"
#}

#module "azure_container" {
#  source = "./modules/container"
#}