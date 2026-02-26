resource "azurerm_virtual_network" "az_vnet" {
  name                = "${var.name_project}_vnet"
  resource_group_name = var.azure_rg_name
  location            = var.azure_location
  address_space       = var.az_vnet_scope
}