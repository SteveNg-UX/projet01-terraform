resource "azurerm_nat_gateway" "az_nat_gw" {
  name                    = "${var.name_project}_nat_gw"
  location                = var.azure_location
  resource_group_name     = var.azure_rg_name
}