variable "kubernetes_cluster_node_pool_lookup" {
  description = <<EOT
Map of kubernetes_cluster_node_pool_lookup, attributes below
Required:
    - kubernetes_cluster_name
    - name
    - resource_group_name
EOT

  type = map(object({
    kubernetes_cluster_name = string
    name                    = string
    resource_group_name     = string
  }))
  validation {
    condition = alltrue([
      for k, v in var.kubernetes_cluster_node_pool_lookup : (
        can(regex("^[a-z]{1}[a-z\\d]{0,11}$", v.name))
      )
    ])
    error_message = "must begin with a lowercase letter, contain only lowercase letters and numbers and be between 1 and 12 characters in length"
  }
  validation {
    condition = alltrue([
      for k, v in var.kubernetes_cluster_node_pool_lookup : (
        length(v.kubernetes_cluster_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.kubernetes_cluster_node_pool_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.kubernetes_cluster_node_pool_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.kubernetes_cluster_node_pool_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.kubernetes_cluster_node_pool_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.kubernetes_cluster_node_pool_lookup : (
        alltrue([for x in v.zones : length(x) > 0])
      )
    ])
    error_message = "must not be empty"
  }
}

