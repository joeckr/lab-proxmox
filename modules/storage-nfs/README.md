# storage-nfs

Attaches one or more NFS exports (such as TrueNAS datasets) to a Proxmox VE cluster. Because NFS storage is datacenter-scoped, leaving `nodes` unset makes the share available automatically to all current and future cluster nodes.

## Usage

```hcl
module "storage_nfs" {
  source = "../../modules/storage-nfs"

  shares = {
    truenas-iso = {
      server  = "192.168.1.20"
      export  = "/mnt/tank/proxmox/iso"
      content = ["iso", "vztmpl", "snippets"]
      options = "vers=4.2"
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
| [proxmox_storage_nfs.this](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/storage_nfs) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_shares"></a> [shares](#input\_shares) | Map of NFS storage IDs to their configuration (e.g. TrueNAS exports for ISOs, LXC templates, snippets, or shared VM images). | <pre>map(object({<br/>    server        = string<br/>    export        = string<br/>    content       = optional(set(string), ["iso", "vztmpl", "snippets"])<br/>    nodes         = optional(set(string))<br/>    options       = optional(string, "vers=4.2")<br/>    preallocation = optional(string)<br/>    disable       = optional(bool, false)<br/>  }))</pre> | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_storage_ids"></a> [storage\_ids](#output\_storage\_ids) | Map of configured NFS storage names to their Proxmox storage IDs. |
<!-- END_TF_DOCS -->
