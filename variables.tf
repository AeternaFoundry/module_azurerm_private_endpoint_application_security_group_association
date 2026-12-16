variable "private_endpoint_application_security_group_associations" {
  description = <<EOT
Map of private_endpoint_application_security_group_associations, attributes below
Required:
    - application_security_group_id
    - private_endpoint_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    application_security_group_id = string
    private_endpoint_id           = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.private_endpoint_application_security_group_associations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.private_endpoint_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.private_endpoint_application_security_group_associations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.application_security_group_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

