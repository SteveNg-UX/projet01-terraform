module "vnet" {
  source              = "./1-vnet"
  name_project        = var.name_project
  azure_location      = var.azure_location
  azure_rg_name       = var.azure_rg_name
  az_vnet_scope       = var.az_vnet_scope
}

module "subnet" {
  source                    = "./2-subnets"
  name_project              = var.name_project
  azure_rg_name             = var.azure_rg_name
  az_vnet_name              = module.vnet.az_vnet_name
  az_subnet_private_prefixe = var.az_subnet_private_prefixe
}

module "pip" {
  source              = "./3-pip"
  name_project        = var.name_project
  azure_location      = var.azure_location
  azure_rg_name       = var.azure_rg_name
  az_pip_alloc_method = var.az_pip_alloc_method
}

module "gateway" {
  source              = "./4-gateway"
  name_project        = var.name_project
  azure_location      = var.azure_location
  azure_rg_name       = var.azure_rg_name
}

module "nsg" {
  source                  = "./5-nsg"
  name_project            = var.name_project
  azure_location          = var.azure_location
  azure_rg_name           = var.azure_rg_name
  az_subnet_private_name  = module.subnet.az_subnet_private_name
}