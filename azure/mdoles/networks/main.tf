module "gateway" {
  source  = "./gateway"
  name_project  = var.name_project
  location      = var.location
}

module "nsg" {
  source  = "./nsg"
  name_project  = var.name_project
  location      = var.location
}

module "vnet" {
  source        = "./vnet"
  name_project  = var.name_project
  location      = var.location
}

module "vpn" {
  source  = "./vpn"
  name_project  = var.name_project
  location      = var.location
}