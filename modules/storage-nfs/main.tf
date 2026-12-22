resource "proxmox_storage_nfs" "this" {
  for_each = var.shares

  id            = each.key
  server        = each.value.server
  export        = each.value.export
  content       = each.value.content
  nodes         = each.value.nodes
  options       = each.value.options
  preallocation = each.value.preallocation
  disable       = each.value.disable
}
