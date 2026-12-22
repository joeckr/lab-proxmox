output "no_subscription_repositories" {
  description = "Map of node name to configured Proxmox VE no-subscription repository details."
  value = {
    for node, repo in proxmox_apt_repository.no_subscription : node => {
      file_path = repo.file_path
      index     = repo.index
      enabled   = repo.enabled
    }
  }
}

output "enterprise_repositories" {
  description = "Map of node name to Proxmox VE enterprise repository state."
  value = {
    for node, repo in proxmox_apt_repository.enterprise : node => {
      file_path = repo.file_path
      index     = repo.index
      enabled   = repo.enabled
    }
  }
}

output "ceph_enterprise_repositories" {
  description = "Map of node name to Ceph enterprise repository state."
  value = {
    for node, repo in proxmox_apt_repository.ceph_enterprise : node => {
      file_path = repo.file_path
      index     = repo.index
      enabled   = repo.enabled
    }
  }
}

output "ceph_no_subscription_repositories" {
  description = "Map of node name to Ceph no-subscription repository state."
  value = {
    for node, repo in proxmox_apt_repository.ceph_no_subscription : node => {
      file_path = repo.file_path
      index     = repo.index
      enabled   = repo.enabled
    }
  }
}
