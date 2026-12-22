variable "pools" {
  description = "Map of Proxmox resource pool IDs to their configuration (e.g. infra, kubernetes, workloads, templates)."
  type = map(object({
    comment = optional(string)
  }))
  default = {}
}

variable "roles" {
  description = "Map of custom Proxmox role IDs to their privilege sets."
  type = map(object({
    privileges = set(string)
  }))
  default = {}
}

variable "users" {
  description = "Map of Proxmox user IDs (e.g. \"provisioner@pve\") to their configuration."
  type = map(object({
    comment         = optional(string)
    email           = optional(string)
    enabled         = optional(bool, true)
    groups          = optional(set(string))
    expiration_date = optional(string)
  }))
  default = {}
}

variable "tokens" {
  description = "Map of logical keys to Proxmox API token configurations."
  type = map(object({
    user_id               = string
    token_name            = string
    comment               = optional(string)
    expiration_date       = optional(string)
    privileges_separation = optional(bool, true)
  }))
  default = {}
}

variable "acls" {
  description = "Map of logical keys to Proxmox ACL assignments (specify exactly one of user_id, token_id, or group_id)."
  type = map(object({
    path      = string
    role_id   = string
    user_id   = optional(string)
    token_id  = optional(string)
    group_id  = optional(string)
    propagate = optional(bool, true)
  }))
  default = {}
}
