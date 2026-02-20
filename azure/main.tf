module "azure_networks" {
  source = "./modules/networks"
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