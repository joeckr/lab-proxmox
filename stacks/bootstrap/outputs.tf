output "apt_repositories" {
  description = "Configured APT repository state per Proxmox VE node."
  value = {
    no_subscription      = module.apt_repositories.no_subscription_repositories
    enterprise           = module.apt_repositories.enterprise_repositories
    ceph_enterprise      = module.apt_repositories.ceph_enterprise_repositories
    ceph_no_subscription = module.apt_repositories.ceph_no_subscription_repositories
  }
}

output "iam" {
  description = "Created Proxmox IAM pools, roles, users, and token IDs."
  value = {
    pools     = module.iam.pool_ids
    roles     = module.iam.role_ids
    users     = module.iam.user_ids
    token_ids = module.iam.token_ids
  }
}

output "iam_token_values" {
  description = "Sensitive API token values for created IAM tokens (view with: tofu -chdir=stacks/bootstrap output -json iam_token_values)."
  value       = module.iam.token_values
  sensitive   = true
}

output "images" {
  description = "Map of \"<node>/<image_key>\" to downloaded Proxmox volume IDs."
  value       = module.images.file_ids
}

output "storage_nfs_ids" {
  description = "Configured NFS storage IDs."
  value       = module.storage_nfs.storage_ids
}

output "storage_pbs_ids" {
  description = "Configured PBS datastore and backup job IDs."
  value = {
    datastores  = module.storage_pbs.datastore_ids
    backup_jobs = module.storage_pbs.backup_job_ids
  }
}

output "storage_zfs_ids" {
  description = "Configured ZFS pool and replication job IDs."
  value = {
    pools        = module.storage_zfs.pool_ids
    replications = module.storage_zfs.replication_ids
  }
}
