resource "proxmox_virtual_environment_pool" "this" {
  for_each = var.pools

  pool_id = each.key
  comment = each.value.comment
}

resource "proxmox_virtual_environment_role" "this" {
  for_each = var.roles

  role_id    = each.key
  privileges = each.value.privileges
}

resource "proxmox_virtual_environment_user" "this" {
  for_each = var.users

  user_id         = each.key
  comment         = each.value.comment
  email           = each.value.email
  enabled         = each.value.enabled
  groups          = each.value.groups
  expiration_date = each.value.expiration_date
}

resource "proxmox_user_token" "this" {
  for_each = var.tokens

  user_id               = contains(keys(proxmox_virtual_environment_user.this), each.value.user_id) ? proxmox_virtual_environment_user.this[each.value.user_id].user_id : each.value.user_id
  token_name            = each.value.token_name
  comment               = each.value.comment
  expiration_date       = each.value.expiration_date
  privileges_separation = each.value.privileges_separation
}

resource "proxmox_acl" "this" {
  for_each = var.acls

  path      = each.value.path
  role_id   = contains(keys(proxmox_virtual_environment_role.this), each.value.role_id) ? proxmox_virtual_environment_role.this[each.value.role_id].role_id : each.value.role_id
  user_id   = each.value.user_id != null && contains(keys(proxmox_virtual_environment_user.this), each.value.user_id) ? proxmox_virtual_environment_user.this[each.value.user_id].user_id : each.value.user_id
  token_id  = each.value.token_id
  group_id  = each.value.group_id
  propagate = each.value.propagate

  depends_on = [
    proxmox_virtual_environment_pool.this,
    proxmox_user_token.this,
  ]
}
