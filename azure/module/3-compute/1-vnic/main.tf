resource "azurerm_network_interface" "az_vnic_private" {
  name                = "${var.name_project}_vnic"
  location            = var.azure_location
  resource_group_name = var.azure_rg_name

  ip_configuration {
    name                          = "${var.name_project}_ip_conf_vnic_private"
    subnet_id                     = var.az_subnet_private_id
    private_ip_address_allocation = "Dynamic"
  }
}