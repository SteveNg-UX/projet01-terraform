data "azurerm_virtual_network" "az_vnet" {
  name                = azurerm_virtual_network.az_vnet.name
  resource_group_name = var.azure_rg_name
  location            = var.azure_location
}