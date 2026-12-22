variable "proxmox_endpoint" {
  description = "Proxmox VE API endpoint URL (optional; defaults to PROXMOX_VE_ENDPOINT env var)."
  type        = string
  default     = null
}

variable "proxmox_api_token" {
  description = "Proxmox VE API token in user@realm!token-id=secret format (optional; defaults to PROXMOX_VE_API_TOKEN env var)."
  type        = string
  default     = null
  sensitive   = true
}

variable "proxmox_insecure" {
  description = "Skip TLS verification for self-signed Proxmox certificates (optional; defaults to PROXMOX_VE_INSECURE env var)."
  type        = bool
  default     = null
}

variable "nodes" {
  description = "Set of Proxmox VE node names in the cluster (add more node names here as the cluster grows)."
  type        = set(string)
}

variable "ceph_release" {
  description = "Ceph release codename for managing Ceph APT repositories (e.g. \"squid\", \"reef\"), or null to skip."
  type        = string
  default     = "squid"
}

variable "enable_ceph_no_subscription" {
  description = "Enable the Ceph no-subscription repository on each node."
  type        = bool
  default     = false
}

# -----------------------------------------------------------------------------
# IAM: Resource Pools, Roles, Users, API Tokens, and ACLs
# -----------------------------------------------------------------------------

variable "iam_pools" {
  description = "Map of Proxmox resource pool IDs to their configuration."
  type = map(object({
    comment = optional(string)
  }))
  default = {}
}

variable "iam_roles" {
  description = "Map of custom Proxmox role IDs to their privilege sets."
  type = map(object({
    privileges = set(string)
  }))
  default = {}
}

variable "iam_users" {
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

variable "iam_tokens" {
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

variable "iam_acls" {
  description = "Map of logical keys to Proxmox ACL assignments."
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

# -----------------------------------------------------------------------------
# Images: ISOs, LXC Templates, and VM Disk Images
# -----------------------------------------------------------------------------

variable "images" {
  description = "Map of logical image names to their download configuration."
  type = map(object({
    url                     = string
    content_type            = string
    datastore_id            = optional(string, "local")
    file_name               = optional(string)
    decompression_algorithm = optional(string)
    checksum                = optional(string)
    checksum_algorithm      = optional(string)
    overwrite               = optional(bool, true)
    overwrite_unmanaged     = optional(bool, false)
    upload_timeout          = optional(number, 600)
    verify                  = optional(bool, true)
    shared                  = optional(bool, false)
  }))
  default = {}
}

# -----------------------------------------------------------------------------
# Storage: NFS (TrueNAS shared library / optional shared VM storage)
# -----------------------------------------------------------------------------

variable "nfs_shares" {
  description = "Map of NFS storage IDs to their configuration (leave empty to skip NFS storage)."
  type = map(object({
    server        = string
    export        = string
    content       = optional(set(string), ["iso", "vztmpl", "snippets"])
    nodes         = optional(set(string))
    options       = optional(string, "vers=4.2")
    preallocation = optional(string)
    disable       = optional(bool, false)
  }))
  default = {}
}

# -----------------------------------------------------------------------------
# Storage: Proxmox Backup Server (PBS) & Backup Jobs
# -----------------------------------------------------------------------------

variable "pbs_datastores" {
  description = "Map of PBS storage IDs to their connection settings (leave empty to skip PBS)."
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

variable "pbs_passwords" {
  description = "Map of PBS storage IDs to their password or API token secret (recommended: set TF_VAR_pbs_passwords in ~/.mise/.env)."
  type        = map(string)
  default     = {}
  sensitive   = true
}

variable "pbs_encryption_keys" {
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

# -----------------------------------------------------------------------------
# Storage: Local ZFS Pools & Multi-Node Replication
# -----------------------------------------------------------------------------

variable "zfs_pools" {
  description = "Map of additional ZFS storage IDs to register on Proxmox nodes."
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

variable "zfs_replications" {
  description = "Map of ZFS replication job IDs (<guest-id>-<job-num>) for multi-node HA replication."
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
