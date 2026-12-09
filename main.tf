resource "azurerm_virtual_machine_automanage_configuration_assignment" "virtual_machine_automanage_configuration_assignments" {
  for_each = var.virtual_machine_automanage_configuration_assignments

  configuration_id   = each.value.configuration_id
  virtual_machine_id = each.value.virtual_machine_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
    }
  }
}

