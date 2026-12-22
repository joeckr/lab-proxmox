output "storage_ids" {
  description = "Map of configured NFS storage names to their Proxmox storage IDs."
  value = {
    for k, v in proxmox_storage_nfs.this : k => v.id
  }
}
