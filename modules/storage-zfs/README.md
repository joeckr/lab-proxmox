# storage-zfs

Manages local ZFS storage pool registrations (`proxmox_storage_zfspool`) and ZFS guest replication jobs (`proxmox_replication`) for multi-node HA.

On a single-node cluster, `replications` can be left empty and populated once you join a second ZFS-backed node.

## Usage

```hcl
module "storage_zfs" {
  source = "../../modules/storage-zfs"

  # Register an additional ZFS pool (if you have one beyond local-zfs)
  pools = {
    nvme-zfs = {
      zfs_pool       = "tank/vm-storage"
      content        = ["images", "rootdir"]
      thin_provision = true
    }
  }

  # Replicate VM 100 to pve02 every 5 minutes (once you have 2+ nodes)
  replications = {
    "100-0" = {
      target   = "pve02"
      schedule = "*/5"
      comment  = "Replicate core DNS VM to pve02"
    }
  }
}
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.6.0 |
| <a name="requirement_proxmox"></a> [proxmox](#requirement\_proxmox) | >= 0.90.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_proxmox"></a> [proxmox](#provider\_proxmox) | >= 0.90.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [proxmox_replication.this](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/replication) | resource |
| [proxmox_storage_zfspool.this](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/storage_zfspool) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_pools"></a> [pools](#input\_pools) | Map of ZFS storage IDs to their Proxmox ZFS pool configuration (for registering ZFS pools beyond the default local-zfs). | <pre>map(object({<br/>    zfs_pool       = string<br/>    content        = optional(set(string), ["images", "rootdir"])<br/>    nodes          = optional(set(string))<br/>    thin_provision = optional(bool, true)<br/>    blocksize      = optional(string)<br/>    disable        = optional(bool, false)<br/>  }))</pre> | `{}` | no |
| <a name="input_replications"></a> [replications](#input\_replications) | Map of ZFS replication job IDs (<guest-id>-<job-num>, e.g. "100-0") to their configuration for multi-node HA replication. | <pre>map(object({<br/>    target   = string<br/>    type     = optional(string, "local")<br/>    schedule = optional(string, "*/15")<br/>    rate     = optional(number)<br/>    comment  = optional(string)<br/>    disable  = optional(bool, false)<br/>  }))</pre> | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_pool_ids"></a> [pool\_ids](#output\_pool\_ids) | Map of configured ZFS storage names to their Proxmox storage IDs. |
| <a name="output_replication_ids"></a> [replication\_ids](#output\_replication\_ids) | Map of configured ZFS replication job IDs. |
<!-- END_TF_DOCS -->
