variable "app_configuration_keys_lookup" {
  description = <<EOT
Map of app_configuration_keys_lookup, attributes below
Required:
    - configuration_store_id
Optional:
    - key
    - label
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    configuration_store_id = string
    key                    = optional(string)
    label                  = optional(string)
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.app_configuration_keys_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.configuration_store_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

