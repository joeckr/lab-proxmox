# Proxmox Bootstrap Stack

Root OpenTofu stack for bootstrapping a Proxmox VE cluster from a fresh Day-0 installation.

## Usage

1. Complete the [Day-0 Prerequisites](../../docs/prerequisites.md) and ensure `PROXMOX_VE_ENDPOINT`, `PROXMOX_VE_API_TOKEN`, and `PROXMOX_VE_INSECURE` are set in `~/.mise/.env` (or exported in your shell).
2. Copy the example variables file and set your node name(s):

   ```bash
   cp stacks/bootstrap/terraform.tfvars.example stacks/bootstrap/terraform.tfvars
   ```

3. Initialize, review the plan, and apply:

   ```bash
   mise run tofu-init
   mise run tofu-plan
   mise run tofu-apply
   ```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.6.0 |
| <a name="requirement_proxmox"></a> [proxmox](#requirement\_proxmox) | ~> 0.127 |

## Providers

No providers.

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_apt_repositories"></a> [apt\_repositories](#module\_apt\_repositories) | ../../modules/apt-repositories | n/a |
| <a name="module_iam"></a> [iam](#module\_iam) | ../../modules/iam | n/a |
| <a name="module_images"></a> [images](#module\_images) | ../../modules/images | n/a |
| <a name="module_storage_nfs"></a> [storage\_nfs](#module\_storage\_nfs) | ../../modules/storage-nfs | n/a |
| <a name="module_storage_pbs"></a> [storage\_pbs](#module\_storage\_pbs) | ../../modules/storage-pbs | n/a |
| <a name="module_storage_zfs"></a> [storage\_zfs](#module\_storage\_zfs) | ../../modules/storage-zfs | n/a |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_backup_jobs"></a> [backup\_jobs](#input\_backup\_jobs) | Map of scheduled cluster backup job IDs to their configuration. | <pre>map(object({<br/>    storage        = string<br/>    schedule       = string<br/>    all            = optional(bool, true)<br/>    vmid           = optional(list(string))<br/>    mode           = optional(string, "snapshot")<br/>    compress       = optional(string, "zstd")<br/>    enabled        = optional(bool, true)<br/>    comment        = optional(string)<br/>    node           = optional(string)<br/>    protected      = optional(bool)<br/>    repeat_missed  = optional(bool, true)<br/>    notes_template = optional(string, "{{guestname}}")<br/>  }))</pre> | `{}` | no |
| <a name="input_ceph_release"></a> [ceph\_release](#input\_ceph\_release) | Ceph release codename for managing Ceph APT repositories (e.g. "squid", "reef"), or null to skip. | `string` | `"squid"` | no |
| <a name="input_enable_ceph_no_subscription"></a> [enable\_ceph\_no\_subscription](#input\_enable\_ceph\_no\_subscription) | Enable the Ceph no-subscription repository on each node. | `bool` | `false` | no |
| <a name="input_iam_acls"></a> [iam\_acls](#input\_iam\_acls) | Map of logical keys to Proxmox ACL assignments. | <pre>map(object({<br/>    path      = string<br/>    role_id   = string<br/>    user_id   = optional(string)<br/>    token_id  = optional(string)<br/>    group_id  = optional(string)<br/>    propagate = optional(bool, true)<br/>  }))</pre> | `{}` | no |
| <a name="input_iam_pools"></a> [iam\_pools](#input\_iam\_pools) | Map of Proxmox resource pool IDs to their configuration. | <pre>map(object({<br/>    comment = optional(string)<br/>  }))</pre> | `{}` | no |
| <a name="input_iam_roles"></a> [iam\_roles](#input\_iam\_roles) | Map of custom Proxmox role IDs to their privilege sets. | <pre>map(object({<br/>    privileges = set(string)<br/>  }))</pre> | `{}` | no |
| <a name="input_iam_tokens"></a> [iam\_tokens](#input\_iam\_tokens) | Map of logical keys to Proxmox API token configurations. | <pre>map(object({<br/>    user_id               = string<br/>    token_name            = string<br/>    comment               = optional(string)<br/>    expiration_date       = optional(string)<br/>    privileges_separation = optional(bool, true)<br/>  }))</pre> | `{}` | no |
| <a name="input_iam_users"></a> [iam\_users](#input\_iam\_users) | Map of Proxmox user IDs (e.g. "provisioner@pve") to their configuration. | <pre>map(object({<br/>    comment         = optional(string)<br/>    email           = optional(string)<br/>    enabled         = optional(bool, true)<br/>    groups          = optional(set(string))<br/>    expiration_date = optional(string)<br/>  }))</pre> | `{}` | no |
| <a name="input_images"></a> [images](#input\_images) | Map of logical image names to their download configuration. | <pre>map(object({<br/>    url                     = string<br/>    content_type            = string<br/>    datastore_id            = optional(string, "local")<br/>    file_name               = optional(string)<br/>    decompression_algorithm = optional(string)<br/>    checksum                = optional(string)<br/>    checksum_algorithm      = optional(string)<br/>    overwrite               = optional(bool, true)<br/>    overwrite_unmanaged     = optional(bool, false)<br/>    upload_timeout          = optional(number, 600)<br/>    verify                  = optional(bool, true)<br/>    shared                  = optional(bool, false)<br/>  }))</pre> | `{}` | no |
| <a name="input_nfs_shares"></a> [nfs\_shares](#input\_nfs\_shares) | Map of NFS storage IDs to their configuration (leave empty to skip NFS storage). | <pre>map(object({<br/>    server        = string<br/>    export        = string<br/>    content       = optional(set(string), ["iso", "vztmpl", "snippets"])<br/>    nodes         = optional(set(string))<br/>    options       = optional(string, "vers=4.2")<br/>    preallocation = optional(string)<br/>    disable       = optional(bool, false)<br/>  }))</pre> | `{}` | no |
| <a name="input_nodes"></a> [nodes](#input\_nodes) | Set of Proxmox VE node names in the cluster (add more node names here as the cluster grows). | `set(string)` | n/a | yes |
| <a name="input_pbs_datastores"></a> [pbs\_datastores](#input\_pbs\_datastores) | Map of PBS storage IDs to their connection settings (leave empty to skip PBS). | <pre>map(object({<br/>    server      = string<br/>    datastore   = string<br/>    username    = string<br/>    fingerprint = optional(string)<br/>    namespace   = optional(string)<br/>    nodes       = optional(set(string))<br/>    disable     = optional(bool, false)<br/>  }))</pre> | `{}` | no |
| <a name="input_pbs_encryption_keys"></a> [pbs\_encryption\_keys](#input\_pbs\_encryption\_keys) | Optional map of PBS storage IDs to client-side backup encryption keys. | `map(string)` | `{}` | no |
| <a name="input_pbs_passwords"></a> [pbs\_passwords](#input\_pbs\_passwords) | Map of PBS storage IDs to their password or API token secret (recommended: set TF\_VAR\_pbs\_passwords in ~/.mise/.env). | `map(string)` | `{}` | no |
| <a name="input_proxmox_api_token"></a> [proxmox\_api\_token](#input\_proxmox\_api\_token) | Proxmox VE API token in user@realm!token-id=secret format (optional; defaults to PROXMOX\_VE\_API\_TOKEN env var). | `string` | `null` | no |
| <a name="input_proxmox_endpoint"></a> [proxmox\_endpoint](#input\_proxmox\_endpoint) | Proxmox VE API endpoint URL (optional; defaults to PROXMOX\_VE\_ENDPOINT env var). | `string` | `null` | no |
| <a name="input_proxmox_insecure"></a> [proxmox\_insecure](#input\_proxmox\_insecure) | Skip TLS verification for self-signed Proxmox certificates (optional; defaults to PROXMOX\_VE\_INSECURE env var). | `bool` | `null` | no |
| <a name="input_zfs_pools"></a> [zfs\_pools](#input\_zfs\_pools) | Map of additional ZFS storage IDs to register on Proxmox nodes. | <pre>map(object({<br/>    zfs_pool       = string<br/>    content        = optional(set(string), ["images", "rootdir"])<br/>    nodes          = optional(set(string))<br/>    thin_provision = optional(bool, true)<br/>    blocksize      = optional(string)<br/>    disable        = optional(bool, false)<br/>  }))</pre> | `{}` | no |
| <a name="input_zfs_replications"></a> [zfs\_replications](#input\_zfs\_replications) | Map of ZFS replication job IDs (<guest-id>-<job-num>) for multi-node HA replication. | <pre>map(object({<br/>    target   = string<br/>    type     = optional(string, "local")<br/>    schedule = optional(string, "*/15")<br/>    rate     = optional(number)<br/>    comment  = optional(string)<br/>    disable  = optional(bool, false)<br/>  }))</pre> | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_apt_repositories"></a> [apt\_repositories](#output\_apt\_repositories) | Configured APT repository state per Proxmox VE node. |
| <a name="output_iam"></a> [iam](#output\_iam) | Created Proxmox IAM pools, roles, users, and token IDs. |
| <a name="output_iam_token_values"></a> [iam\_token\_values](#output\_iam\_token\_values) | Sensitive API token values for created IAM tokens (view with: tofu -chdir=stacks/bootstrap output -json iam\_token\_values). |
| <a name="output_images"></a> [images](#output\_images) | Map of "<node>/<image\_key>" to downloaded Proxmox volume IDs. |
| <a name="output_storage_nfs_ids"></a> [storage\_nfs\_ids](#output\_storage\_nfs\_ids) | Configured NFS storage IDs. |
| <a name="output_storage_pbs_ids"></a> [storage\_pbs\_ids](#output\_storage\_pbs\_ids) | Configured PBS datastore and backup job IDs. |
| <a name="output_storage_zfs_ids"></a> [storage\_zfs\_ids](#output\_storage\_zfs\_ids) | Configured ZFS pool and replication job IDs. |
<!-- END_TF_DOCS -->
