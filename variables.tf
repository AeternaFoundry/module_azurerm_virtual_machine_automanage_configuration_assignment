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
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_automanage_configuration_assignments : (
        can(regex("^(/[^/]+/[^/]+)+$", v.virtual_machine_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_automanage_configuration_assignments : (
        can(regex("^(/[^/]+/[^/]+)+$", v.configuration_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

