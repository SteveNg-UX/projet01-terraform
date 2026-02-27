resource "azurerm_network_interface" "main" {
  name                = "${var.name_project}_vnic"
  location            = var.azure_location
  resource_group_name = var.azure_rg_name

  ip_configuration {
    name                          = "${var.name_project}_ip_conf_vnic"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
  }
}