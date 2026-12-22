resource "proxmox_storage_zfspool" "this" {
  for_each = var.pools

  id             = each.key
  zfs_pool       = each.value.zfs_pool
  content        = each.value.content
  nodes          = each.value.nodes
  thin_provision = each.value.thin_provision
  blocksize      = each.value.blocksize
  disable        = each.value.disable
}

resource "proxmox_replication" "this" {
  for_each = var.replications

  id       = each.key
  target   = each.value.target
  type     = each.value.type
  schedule = each.value.schedule
  rate     = each.value.rate
  comment  = each.value.comment
  disable  = each.value.disable
}
