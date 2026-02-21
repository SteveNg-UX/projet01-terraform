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



resource "azurerm_firewall_policy" "az_fw_poliy" {
  name                = "${local.name_project}_az_fw_poliy"
  resource_group_name = azurerm_resource_group.az_rg.name
  location            = azurerm_resource_group.az_rg.location
}

resource "azurerm_firewall_policy_rule_collection_group" "az_fw_poliy_rule_collection_grp" {
  name               = "${local.name_project}_az_fw_poliy_fwpolicy_rcg"
  firewall_policy_id = azurerm_firewall_policy.az_fw_poliy.id
  priority           = 500
  application_rule_collection {
    name     = "${local.name_project}_app_rule_collect01"
    priority = 500
    action   = "Deny"
    rule {
      name = "${local.name_project}_app_rule_collect01_rule01"
      protocols {
        type = "Http"
        port = 80
      }
      protocols {
        type = "Https"
        port = 443
      }
      source_addresses  = ["10.0.0.1"]
      destination_fqdns = ["*.microsoft.com"]
    }
  }
  network_rule_collection {
    name     = "${local.name_project}_network_rule_collect01"
    priority = 400
    action   = "Deny"
    rule {
      name                  = "${local.name_project}_network_rule_collect01_rule01"
      protocols             = ["TCP", "UDP"]
      source_addresses      = ["10.0.0.1"]
      destination_addresses = ["192.168.1.1", "192.168.1.2"]
      destination_ports     = ["80", "1000-2000"]
    }
  }
  nat_rule_collection {
    name     = "${local.name_project}_nat_rule_collect01"
    priority = 300
    action   = "Dnat"
    rule {
      name                = "${local.name_project}_nat_rule_collect01_rule01"
      protocols           = ["TCP", "UDP"]
      source_addresses    = ["10.0.0.1", "10.0.0.2"]
      destination_address = "192.168.1.1"
      destination_ports   = ["80"]
      translated_address  = "192.168.0.1"
      translated_port     = "8080"
    }
  }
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
  firewall_policy_id = azurerm_firewall_policy.az_fw_poliy.id
}