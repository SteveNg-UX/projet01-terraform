output "az_vnet_name" {
  value = azurerm_virtual_network.az_vnet.name
}

output "az_subnet_private_name" {
  value = azurerm_subnet.subnet_private.name
}

output "az_pip_name" {
  value = azurerm_public_ip.az_pip.name
}