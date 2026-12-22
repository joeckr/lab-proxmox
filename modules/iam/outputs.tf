output "pool_ids" {
  description = "Map of created Proxmox resource pool IDs."
  value = {
    for k, v in proxmox_virtual_environment_pool.this : k => v.pool_id
  }
}

output "role_ids" {
  description = "Map of created Proxmox role IDs."
  value = {
    for k, v in proxmox_virtual_environment_role.this : k => v.role_id
  }
}

output "user_ids" {
  description = "Map of created Proxmox user IDs."
  value = {
    for k, v in proxmox_virtual_environment_user.this : k => v.user_id
  }
}

output "token_ids" {
  description = "Map of logical token keys to their full Proxmox token IDs (user@realm!token-name)."
  value = {
    for k, v in proxmox_user_token.this : k => v.id
  }
}

output "token_values" {
  description = "Map of logical token keys to their full API token values (user@realm!token-name=secret)."
  value = {
    for k, v in proxmox_user_token.this : k => v.value
  }
  sensitive = true
}
