variable "shares" {
  description = "Map of NFS storage IDs to their configuration (e.g. TrueNAS exports for ISOs, LXC templates, snippets, or shared VM images)."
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
