variable "iotcentral_organizations" {
  description = <<EOT
Map of iotcentral_organizations, attributes below
Required:
    - display_name
    - iotcentral_application_id
    - organization_id
Optional:
    - parent_organization_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    display_name              = string
    iotcentral_application_id = string
    organization_id           = string
    parent_organization_id    = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.iotcentral_organizations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.iotcentral_application_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

