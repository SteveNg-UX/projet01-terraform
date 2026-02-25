output "az_vnet_name" {
  value = module.1-vnet.az_vnet_name
}

output "az_subnet_private_name" {
  value = module.2-subnets.az_subnet_private_name
}

output "az_pip_name" {
  value = module.3-pip.az_pip_name
}

output "az_nat_gw_name" {
  value = module.4-gateway.az_nat_gw_name
}

output "az_nsg_name" {
  value = module.5-nsg.az_nsg_name
}