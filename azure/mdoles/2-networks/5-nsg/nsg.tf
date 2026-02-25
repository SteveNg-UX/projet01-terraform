resource "azurerm_network_security_group" "az_nsg" {
  name                = "${var.name_project}_az_nsg"
  location            = azurerm_resource_group.example.location
  resource_group_name = var.azure_rg_name

  security_rule {
    name                       = "ssh_${var.az_subnet_private_name}"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "22"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}