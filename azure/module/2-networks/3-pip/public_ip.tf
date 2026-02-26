resource "azurerm_public_ip" "az_pip" {
  name                = "${var.name_project}_az_pip"
  resource_group_name = var.azure_rg_name
  location            = var.azure_location
  allocation_method   = var.az_pip_alloc_method
}