resource "azurerm_resource_group" "az_rg" {
  name = "${var.name_project}_rg"
  location = var.azure_location
}