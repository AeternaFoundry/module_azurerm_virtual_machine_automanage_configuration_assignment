variable "virtual_machine_automanage_configuration_assignments" {
  description = <<EOT
Map of virtual_machine_automanage_configuration_assignments, attributes below
Required:
    - configuration_id
    - virtual_machine_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    configuration_id   = string
    virtual_machine_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

