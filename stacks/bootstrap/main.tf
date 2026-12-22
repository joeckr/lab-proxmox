module "apt_repositories" {
  source = "../../modules/apt-repositories"

  nodes                       = var.nodes
  enable_no_subscription      = true
  disable_enterprise          = true
  ceph_release                = var.ceph_release
  disable_ceph_enterprise     = true
  enable_ceph_no_subscription = var.enable_ceph_no_subscription
}

module "iam" {
  source = "../../modules/iam"

  pools  = var.iam_pools
  roles  = var.iam_roles
  users  = var.iam_users
  tokens = var.iam_tokens
  acls   = var.iam_acls
}

module "images" {
  source = "../../modules/images"

  nodes  = var.nodes
  images = var.images
}

module "storage_nfs" {
  source = "../../modules/storage-nfs"

  shares = var.nfs_shares
}

module "storage_pbs" {
  source = "../../modules/storage-pbs"

  datastores      = var.pbs_datastores
  passwords       = var.pbs_passwords
  encryption_keys = var.pbs_encryption_keys
  backup_jobs     = var.backup_jobs
}

module "storage_zfs" {
  source = "../../modules/storage-zfs"

  pools        = var.zfs_pools
  replications = var.zfs_replications
}
