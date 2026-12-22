output "datastore_ids" {
  description = "Map of configured PBS storage names to their Proxmox storage IDs."
  value = {
    for k, v in proxmox_storage_pbs.this : k => v.id
  }
}

output "backup_job_ids" {
  description = "Map of configured backup job names to their Proxmox backup job IDs."
  value = {
    for k, v in proxmox_backup_job.this : k => v.id
  }
}
