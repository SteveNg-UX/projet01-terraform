module "vsphere_networks" {
  source = "./modules/networks"
}

module "vsphere_vm" {
  source = "./modules/vm"
}

module "vsphere_db" {
  source = "./modules/db"
}

module "vsphere_container" {
  source = "./modules/container"
}