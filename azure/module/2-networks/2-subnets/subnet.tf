resource "azurerm_subnet" "subnet_private" {
  name                 = "${var.name_project}_subnet_private"
  resource_group_name  = var.azure_rg_name
  virtual_network_name = var.az_vnet_name
  address_prefixes     = var.az_subnet_private_prefixe
}