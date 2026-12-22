# -----------------------------------------------------------------------------
# Proxmox VE No-Subscription Repository (Open-Source)
# -----------------------------------------------------------------------------

resource "proxmox_apt_standard_repository" "no_subscription" {
  for_each = var.enable_no_subscription ? var.nodes : toset([])

  node   = each.value
  handle = "no-subscription"
}

resource "proxmox_apt_repository" "no_subscription" {
  for_each = var.enable_no_subscription ? var.nodes : toset([])

  node      = proxmox_apt_standard_repository.no_subscription[each.key].node
  file_path = proxmox_apt_standard_repository.no_subscription[each.key].file_path
  index     = proxmox_apt_standard_repository.no_subscription[each.key].index
  enabled   = true
}

# -----------------------------------------------------------------------------
# Proxmox VE Enterprise Repository (Disabled for No-Subscription Labs)
# -----------------------------------------------------------------------------

resource "proxmox_apt_standard_repository" "enterprise" {
  for_each = var.disable_enterprise ? var.nodes : toset([])

  node   = each.value
  handle = "enterprise"
}

resource "proxmox_apt_repository" "enterprise" {
  for_each = var.disable_enterprise ? var.nodes : toset([])

  node      = proxmox_apt_standard_repository.enterprise[each.key].node
  file_path = proxmox_apt_standard_repository.enterprise[each.key].file_path
  index     = proxmox_apt_standard_repository.enterprise[each.key].index
  enabled   = false
}

# -----------------------------------------------------------------------------
# Ceph Enterprise Repository (Disabled to prevent 401 errors on apt update)
# -----------------------------------------------------------------------------

resource "proxmox_apt_standard_repository" "ceph_enterprise" {
  for_each = var.ceph_release != null && var.disable_ceph_enterprise ? var.nodes : toset([])

  node   = each.value
  handle = "ceph-${var.ceph_release}-enterprise"
}

resource "proxmox_apt_repository" "ceph_enterprise" {
  for_each = var.ceph_release != null && var.disable_ceph_enterprise ? var.nodes : toset([])

  node      = proxmox_apt_standard_repository.ceph_enterprise[each.key].node
  file_path = proxmox_apt_standard_repository.ceph_enterprise[each.key].file_path
  index     = proxmox_apt_standard_repository.ceph_enterprise[each.key].index
  enabled   = false
}

# -----------------------------------------------------------------------------
# Ceph No-Subscription Repository (Optional)
# -----------------------------------------------------------------------------

resource "proxmox_apt_standard_repository" "ceph_no_subscription" {
  for_each = var.ceph_release != null && var.enable_ceph_no_subscription ? var.nodes : toset([])

  node   = each.value
  handle = "ceph-${var.ceph_release}-no-subscription"
}

resource "proxmox_apt_repository" "ceph_no_subscription" {
  for_each = var.ceph_release != null && var.enable_ceph_no_subscription ? var.nodes : toset([])

  node      = proxmox_apt_standard_repository.ceph_no_subscription[each.key].node
  file_path = proxmox_apt_standard_repository.ceph_no_subscription[each.key].file_path
  index     = proxmox_apt_standard_repository.ceph_no_subscription[each.key].index
  enabled   = true
}
