variable "pools" {
  description = "Map of ZFS storage IDs to their Proxmox ZFS pool configuration (for registering ZFS pools beyond the default local-zfs)."
  type = map(object({
    zfs_pool       = string
    content        = optional(set(string), ["images", "rootdir"])
    nodes          = optional(set(string))
    thin_provision = optional(bool, true)
    blocksize      = optional(string)
    disable        = optional(bool, false)
  }))
  default = {}
}

variable "replications" {
  description = "Map of ZFS replication job IDs (<guest-id>-<job-num>, e.g. \"100-0\") to their configuration for multi-node HA replication."
  type = map(object({
    target   = string
    type     = optional(string, "local")
    schedule = optional(string, "*/15")
    rate     = optional(number)
    comment  = optional(string)
    disable  = optional(bool, false)
  }))
  default = {}
}
