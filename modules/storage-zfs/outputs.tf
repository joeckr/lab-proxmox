output "pool_ids" {
  description = "Map of configured ZFS storage names to their Proxmox storage IDs."
  value = {
    for k, v in proxmox_storage_zfspool.this : k => v.id
  }
}

output "replication_ids" {
  description = "Map of configured ZFS replication job IDs."
  value = {
    for k, v in proxmox_replication.this : k => v.id
  }
}
