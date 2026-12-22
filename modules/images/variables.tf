variable "nodes" {
  description = "Set of Proxmox VE node names in the cluster. Local images are downloaded to every node; shared images are downloaded once via the first node."
  type        = set(string)

  validation {
    condition     = length(var.nodes) > 0
    error_message = "At least one Proxmox VE node name must be provided."
  }
}

variable "images" {
  description = "Map of logical image names to their download configuration (ISOs, LXC templates, or cloud/disk images)."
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
