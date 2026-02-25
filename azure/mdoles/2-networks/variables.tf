variable "name_project" {
  type = string
}

variable "azure_rg_name" {
  type = string
}

variable "azure_location" {
  type = string
}

variable "az_vnet_scope" {
  type list(string)
}

variable "az_subnet_private" {
  type list(string)
}

variable "az_pip_alloc_method" {
  type = string
}