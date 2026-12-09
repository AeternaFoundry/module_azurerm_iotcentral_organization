resource "azurerm_iotcentral_organization" "iotcentral_organizations" {
  for_each = var.iotcentral_organizations

  display_name              = each.value.display_name
  iotcentral_application_id = each.value.iotcentral_application_id
  organization_id           = each.value.organization_id
  parent_organization_id    = each.value.parent_organization_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

