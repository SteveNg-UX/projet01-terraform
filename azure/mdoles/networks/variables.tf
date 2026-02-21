variable "name_project" {
  type = string
}

variable "az_net_address_space" {
  type = list(string)
}

variable "az_subnet_private_prefixe" {
  type = list(string)
}

variable "az_net_alloc_method" {
  type = string
}

variable "az_fw_private_sku_tier" {
  type = string
}

variable "az_fw_private_sku_name" {
  type = string
}