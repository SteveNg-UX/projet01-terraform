resource "azurerm_virtual_network" "az_net" {
  name = "${local.name_project}_network"
  resource_group_name = azurerm_resource_group.az_rg.name
  location = azurerm_resource_group.az_rg.location
  address_space = var.az_net_address_space
}

resource "azurerm_public_ip" "az_public_ip" {
  name                = "${local.name_project}_public_ip"
  resource_group_name = azurerm_resource_group.az_rg.name
  location            = azurerm_resource_group.az_rg.location
  allocation_method   = var.az_net_alloc_method
  sku                 = var.az_net_sku
}

resource "azurerm_subnet" "az_subnet_private" {
  name                 = "${local.name_project}_subnet_private"
  resource_group_name  = azurerm_resource_group.az_rg.name
  virtual_network_name = azurerm_virtual_network.az_net.name
  address_prefixes     = var.az_subnet_private_prefixe
}

resource "azurerm_firewall" "az_fw_private" {
  name                = "${local.name_project}_az_fw_private"
  location            = azurerm_resource_group.az_rg.location
  resource_group_name = azurerm_resource_group.az_rg.name
  sku_name            = var.az_fw_private_sku_name
  sku_tier            = var.az_net_sku

  ip_configuration {
    name                 = "${local.name_project}_az_fw_private_ip_conf"
    subnet_id            = azurerm_subnet.az_subnet_private.id
    public_ip_address_id = azurerm_public_ip.az_public_ip.id
  }
}

resource "azurerm_firewall_network_rule_collection" "az_fw_private_net_rule" {
  name                = "${local.name_project}_az_fw_private_net_rule_collection"
  azure_firewall_name = azurerm_firewall.az_fw_private.name
  resource_group_name = azurerm_resource_group.az_rg.name
  priority            = 100
  action              = "Allow"
  rule {
    name = "${local.name_project}_az_fw_private_net_rule"
    source_addresses = var.az_net_address_space
    destination_ports = var.az_fw_private_net_rule_dest_ports
    destination_addresses = var.az_fw_private_net_rule_dest_addresses
    protocols = var.az_fw_private_net_rule_dest_protocols
  }
}