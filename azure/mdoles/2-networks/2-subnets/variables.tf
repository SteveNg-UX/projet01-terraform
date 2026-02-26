variable "name_project" {
  type = string
}

variable "azure_rg_name" {
  type = string
}

variable "az_vnet_name" {
  type = string
}

variable "az_subnet_private_prefixe" {
  type = list(string)
}