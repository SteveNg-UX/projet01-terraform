resource "azurerm_resource_group" "az_rg" {
  name = "${local.name_project}_rg"
  location = local.azure_location
}



module "azure_networks" {
  source = "./modules/networks"

  name_project              = local.name_project
  az_net_address_space      = var.az_net_address_space
  az_subnet_private_prefixe = var.az_subnet_private_prefixe
  az_net_alloc_method       = var.az_net_alloc_method
  az_fw_private_sku_tier    = var.az_fw_private_sku_tier
  az_fw_private_sku_name    = var.az_fw_private_sku_name
}

module "azure_vm" {
  source = "./modules/vm"
}

module "azure_db" {
  source = "./modules/db"
}

module "azure_container" {
  source = "./modules/container"
}