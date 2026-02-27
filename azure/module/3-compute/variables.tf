variable "name_project" {
  type = string
}

variable "azure_rg_name" {
  type = string
}

variable "azure_location" {
  type = string
}



variable "subnet_id" {
  type    = string
}

variable "vm_size" {
  type    = string
  default = "Standard_F2"
}