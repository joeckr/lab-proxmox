variable "nodes" {
  description = "Set of Proxmox VE node names to configure APT repositories on (e.g. [\"pve01\"])."
  type        = set(string)

  validation {
    condition     = length(var.nodes) > 0
    error_message = "At least one Proxmox VE node name must be provided."
  }
}

variable "enable_no_subscription" {
  description = "Add and enable the Proxmox VE no-subscription (open-source) repository on each node."
  type        = bool
  default     = true
}

variable "disable_enterprise" {
  description = "Disable the Proxmox VE enterprise repository on each node."
  type        = bool
  default     = true
}

variable "ceph_release" {
  description = "Ceph release codename for managing Ceph APT repositories (e.g. \"squid\", \"reef\"). Set to null to skip Ceph repository management."
  type        = string
  default     = "squid"

  validation {
    condition     = var.ceph_release == null || contains(["quincy", "reef", "squid"], var.ceph_release)
    error_message = "ceph_release must be null or one of: quincy, reef, squid."
  }
}

variable "disable_ceph_enterprise" {
  description = "Disable the Ceph enterprise repository on each node (requires ceph_release to be set)."
  type        = bool
  default     = true
}

variable "enable_ceph_no_subscription" {
  description = "Add and enable the Ceph no-subscription repository on each node (requires ceph_release to be set)."
  type        = bool
  default     = false
}
