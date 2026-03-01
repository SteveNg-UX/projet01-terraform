output "az_vnet_name" {
  value = module.vnet.az_vnet_name
}

output "az_subnet_private_name" {
  value = module.subnet.az_subnet_private_name
}

output "az_subnet_private_id" {
  value = module.subnet.az_subnet_private_id
}

output "az_pip_name" {
  value = module.pip.az_pip_name
}

output "az_nat_gw_name" {
  value = module.gateway.az_nat_gw_name
}

output "az_nsg_name" {
  value = module.nsg.az_nsg_name
}