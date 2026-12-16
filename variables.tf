variable "kusto_database_principal_assignments" {
  description = <<EOT
Map of kusto_database_principal_assignments, attributes below
Required:
    - cluster_name
    - database_name
    - name
    - principal_id
    - principal_type
    - resource_group_name
    - role
    - tenant_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    cluster_name        = string
    database_name       = string
    name                = string
    principal_id        = string
    principal_type      = string
    resource_group_name = string
    role                = string
    tenant_id           = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.kusto_database_principal_assignments : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_database_principal_assignments : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_database_principal_assignments : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_database_principal_assignments : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_database_principal_assignments : (
        (can(regex("^[a-z][a-z0-9\\-]+$", v.cluster_name))) && (length(v.cluster_name) >= 4 && length(v.cluster_name) <= 22)
      )
    ])
    error_message = "all of: must begin with a letter and may only contain alphanumeric characters; must be between 4 and 22 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_database_principal_assignments : (
        (!can(regex("^[\\s]+$", v.database_name))) && (can(regex("^[a-zA-Z0-9\\s._-]+$", v.database_name))) && (length(v.database_name) >= 0 && length(v.database_name) <= 260)
      )
    ])
    error_message = "all of: must not consist of whitespaces only; may only contain alphanumeric characters, whitespaces, dashes, underscores and dots; must be between 0 and 260 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_database_principal_assignments : (
        (!can(regex("^[\\s]+$", v.name))) && (can(regex("^[a-zA-Z0-9\\s.-]+$", v.name))) && (length(v.name) >= 0 && length(v.name) <= 260)
      )
    ])
    error_message = "all of: must not consist of whitespaces only; may only contain alphanumeric characters, whitespaces, dashes and dots; must be between 0 and 260 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_database_principal_assignments : (
        length(v.tenant_id) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_database_principal_assignments : (
        length(v.principal_id) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_database_principal_assignments : (
        contains(["App", "Group", "User"], v.principal_type)
      )
    ])
    error_message = "must be one of: \"App\", \"Group\", \"User\""
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_database_principal_assignments : (
        contains(["Admin", "Ingestor", "Monitor", "UnrestrictedViewer", "User", "Viewer"], v.role)
      )
    ])
    error_message = "must be one of: \"Admin\", \"Ingestor\", \"Monitor\", \"UnrestrictedViewer\", \"User\", \"Viewer\""
  }
}

