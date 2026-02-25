resource "azurerm_subnet" "subnet_private" {
  name                 = "${var.name_project}_subnet_privte"
  resource_group_name  = var.azure_rg_name
  virtual_network_name = azurerm_virtual_network.az_vnet.name
  address_prefixes     = var.az_subnet_private_prefixe
}