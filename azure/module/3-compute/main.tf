module "vnic" {
  source                = "./1-vnic"
  name_project          = var.name_project
  azure_rg_name         = var.azure_rg_name
  azure_location        = var.azure_location
  az_subnet_private_id  = var.az_subnet_private_id
}

module "vm" {
  source  = "./2-vm"
  name_project    = var.name_project
  azure_rg_name   = var.azure_rg_name
  azure_location  = var.azure_location
  az_vnic_private = module.vnic.az_vnic_private
}

module "disk" {
  source  = "./3-disk"
  name_project      = var.name_project
  azure_rg_name     = var.azure_rg_name
  azure_location    = var.azure_location
  az_vm_private_id  = module.vm.az_vm_private_id
}