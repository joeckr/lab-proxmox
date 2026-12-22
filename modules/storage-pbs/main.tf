resource "proxmox_storage_pbs" "this" {
  for_each = var.datastores

  id             = each.key
  server         = each.value.server
  datastore      = each.value.datastore
  username       = each.value.username
  password       = var.passwords[each.key]
  fingerprint    = each.value.fingerprint
  namespace      = each.value.namespace
  encryption_key = lookup(var.encryption_keys, each.key, null)
  nodes          = each.value.nodes
  disable        = each.value.disable
}

resource "proxmox_backup_job" "this" {
  for_each = var.backup_jobs

  id             = each.key
  storage        = contains(keys(proxmox_storage_pbs.this), each.value.storage) ? proxmox_storage_pbs.this[each.value.storage].id : each.value.storage
  schedule       = each.value.schedule
  all            = each.value.all
  vmid           = each.value.vmid
  mode           = each.value.mode
  compress       = each.value.compress
  enabled        = each.value.enabled
  comment        = each.value.comment
  node           = each.value.node
  protected      = each.value.protected
  repeat_missed  = each.value.repeat_missed
  notes_template = each.value.notes_template
}
