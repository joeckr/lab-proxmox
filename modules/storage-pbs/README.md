# storage-pbs

Connects one or more Proxmox Backup Server (PBS) datastores to a Proxmox VE cluster and optionally configures scheduled cluster-wide backup jobs.

PBS credentials (`passwords` and optional `encryption_keys`) are passed as separate sensitive maps so non-secret datastore definitions stay readable in plans and secrets can be supplied via environment variables (e.g. `TF_VAR_pbs_passwords`).

## Usage

```hcl
module "storage_pbs" {
  source = "../../modules/storage-pbs"

  datastores = {
    pbs-main = {
      server      = "192.168.1.25"
      datastore   = "proxmox-backups"
      username    = "proxmox@pbs!cluster"
      fingerprint = "aa:bb:cc:..."
    }
  }

  passwords = var.pbs_passwords

  backup_jobs = {
    nightly-all = {
      storage  = "pbs-main"
      schedule = "*-*-* 02:00"
      all      = true
      mode     = "snapshot"
      compress = "zstd"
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
| [proxmox_backup_job.this](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/backup_job) | resource |
| [proxmox_storage_pbs.this](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/storage_pbs) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_backup_jobs"></a> [backup\_jobs](#input\_backup\_jobs) | Map of scheduled cluster backup job IDs to their configuration. | <pre>map(object({<br/>    storage        = string<br/>    schedule       = string<br/>    all            = optional(bool, true)<br/>    vmid           = optional(list(string))<br/>    mode           = optional(string, "snapshot")<br/>    compress       = optional(string, "zstd")<br/>    enabled        = optional(bool, true)<br/>    comment        = optional(string)<br/>    node           = optional(string)<br/>    protected      = optional(bool)<br/>    repeat_missed  = optional(bool, true)<br/>    notes_template = optional(string, "{{guestname}}")<br/>  }))</pre> | `{}` | no |
| <a name="input_datastores"></a> [datastores](#input\_datastores) | Map of Proxmox Backup Server (PBS) storage IDs to their connection settings. Supply matching secrets in var.passwords. | <pre>map(object({<br/>    server      = string<br/>    datastore   = string<br/>    username    = string<br/>    fingerprint = optional(string)<br/>    namespace   = optional(string)<br/>    nodes       = optional(set(string))<br/>    disable     = optional(bool, false)<br/>  }))</pre> | `{}` | no |
| <a name="input_encryption_keys"></a> [encryption\_keys](#input\_encryption\_keys) | Optional map of PBS storage IDs to client-side backup encryption keys. | `map(string)` | `{}` | no |
| <a name="input_passwords"></a> [passwords](#input\_passwords) | Map of PBS storage IDs to their password or API token secret (kept separate from var.datastores so diffs stay readable and secrets can be injected via TF\_VAR\_pbs\_passwords). | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_backup_job_ids"></a> [backup\_job\_ids](#output\_backup\_job\_ids) | Map of configured backup job names to their Proxmox backup job IDs. |
| <a name="output_datastore_ids"></a> [datastore\_ids](#output\_datastore\_ids) | Map of configured PBS storage names to their Proxmox storage IDs. |
<!-- END_TF_DOCS -->
