module "vnic" {
  source          = "./1-vnic"
  name_project    = var.name_project
  azure_rg_name   = var.azure_rg_name
  azure_location  = var.azure_location
  #azure_subnet_id = var.azure_subnet_id
}

module "vm" {
  source  = "./2-vm"
  name_project    = var.name_project
  azure_rg_name   = var.azure_rg_name
  azure_location  = var.azure_location
}

module "disk" {
  source  = "./3-disk"
  name_project    = var.name_project
  azure_rg_name   = var.azure_rg_name
  azure_location  = var.azure_location
}