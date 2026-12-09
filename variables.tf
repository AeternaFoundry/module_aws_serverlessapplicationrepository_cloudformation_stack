variable "serverlessapplicationrepository_cloudformation_stacks" {
  description = <<EOT
Map of serverlessapplicationrepository_cloudformation_stacks, attributes below
Required:
    - application_id
    - name
Optional:
    - capabilities
    - parameters
    - region
    - semantic_version
    - tags
    - tags_all
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    application_id   = string
    name             = string
    capabilities     = optional(set(string))
    parameters       = optional(map(string))
    region           = optional(string)
    semantic_version = optional(string)
    tags             = optional(map(string))
    tags_all         = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

