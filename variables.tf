variable "connect_phone_numbers" {
  description = <<EOT
Map of connect_phone_numbers, attributes below
Required:
    - country_code
    - target_arn
    - type
Optional:
    - description
    - prefix
    - region
    - tags
    - tags_all
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    country_code = string
    target_arn   = string
    type         = string
    description  = optional(string)
    prefix       = optional(string)
    region       = optional(string)
    tags         = optional(map(string))
    tags_all     = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
  # Note: 5 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

