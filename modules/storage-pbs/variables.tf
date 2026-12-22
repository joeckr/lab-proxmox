variable "datastores" {
  description = "Map of Proxmox Backup Server (PBS) storage IDs to their connection settings. Supply matching secrets in var.passwords."
  type = map(object({
    server      = string
    datastore   = string
    username    = string
    fingerprint = optional(string)
    namespace   = optional(string)
    nodes       = optional(set(string))
    disable     = optional(bool, false)
  }))
  default = {}
}

variable "passwords" {
  description = "Map of PBS storage IDs to their password or API token secret (kept separate from var.datastores so diffs stay readable and secrets can be injected via TF_VAR_pbs_passwords)."
  type        = map(string)
  default     = {}
  sensitive   = true
}

variable "encryption_keys" {
  description = "Optional map of PBS storage IDs to client-side backup encryption keys."
  type        = map(string)
  default     = {}
  sensitive   = true
}

variable "backup_jobs" {
  description = "Map of scheduled cluster backup job IDs to their configuration."
  type = map(object({
    storage        = string
    schedule       = string
    all            = optional(bool, true)
    vmid           = optional(list(string))
    mode           = optional(string, "snapshot")
    compress       = optional(string, "zstd")
    enabled        = optional(bool, true)
    comment        = optional(string)
    node           = optional(string)
    protected      = optional(bool)
    repeat_missed  = optional(bool, true)
    notes_template = optional(string, "{{guestname}}")
  }))
  default = {}
}
