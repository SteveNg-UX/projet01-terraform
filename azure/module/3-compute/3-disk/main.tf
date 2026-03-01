resource "azurerm_managed_disk" "disk_vm_private" {
  name                 = "${var.name_project}_az_disk_vm_private"
  location             = var.azure_location
  resource_group_name  = var.azure_rg_name
  storage_account_type = "Standard_LRS"
  create_option        = "Empty"
  disk_size_gb         = 10
}

resource "azurerm_virtual_machine_data_disk_attachment" "disk_atach_vm_private" {
  managed_disk_id    = azurerm_managed_disk.disk_vm_private.id
  virtual_machine_id = var.az_vm_private_id
  lun                = "10"
  caching            = "ReadWrite"
}