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
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

