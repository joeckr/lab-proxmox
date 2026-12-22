# apt-repositories

Configures Proxmox VE APT repositories across one or more cluster nodes so nodes use the open-source (`no-subscription`) repositories and disable paid `enterprise` repositories (preventing `401 Unauthorized` errors during `apt update`).

Designed to scale from a single-node cluster to multi-node clusters by passing a set of `nodes`.

## Usage

```hcl
module "apt_repositories" {
  source = "../../modules/apt-repositories"

  nodes = ["pve01"]

  enable_no_subscription      = true
  disable_enterprise          = true
  ceph_release                = "squid"
  disable_ceph_enterprise     = true
  enable_ceph_no_subscription = false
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
| [proxmox_apt_repository.ceph_enterprise](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/apt_repository) | resource |
| [proxmox_apt_repository.ceph_no_subscription](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/apt_repository) | resource |
| [proxmox_apt_repository.enterprise](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/apt_repository) | resource |
| [proxmox_apt_repository.no_subscription](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/apt_repository) | resource |
| [proxmox_apt_standard_repository.ceph_enterprise](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/apt_standard_repository) | resource |
| [proxmox_apt_standard_repository.ceph_no_subscription](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/apt_standard_repository) | resource |
| [proxmox_apt_standard_repository.enterprise](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/apt_standard_repository) | resource |
| [proxmox_apt_standard_repository.no_subscription](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/apt_standard_repository) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_ceph_release"></a> [ceph\_release](#input\_ceph\_release) | Ceph release codename for managing Ceph APT repositories (e.g. "squid", "reef"). Set to null to skip Ceph repository management. | `string` | `"squid"` | no |
| <a name="input_disable_ceph_enterprise"></a> [disable\_ceph\_enterprise](#input\_disable\_ceph\_enterprise) | Disable the Ceph enterprise repository on each node (requires ceph\_release to be set). | `bool` | `true` | no |
| <a name="input_disable_enterprise"></a> [disable\_enterprise](#input\_disable\_enterprise) | Disable the Proxmox VE enterprise repository on each node. | `bool` | `true` | no |
| <a name="input_enable_ceph_no_subscription"></a> [enable\_ceph\_no\_subscription](#input\_enable\_ceph\_no\_subscription) | Add and enable the Ceph no-subscription repository on each node (requires ceph\_release to be set). | `bool` | `false` | no |
| <a name="input_enable_no_subscription"></a> [enable\_no\_subscription](#input\_enable\_no\_subscription) | Add and enable the Proxmox VE no-subscription (open-source) repository on each node. | `bool` | `true` | no |
| <a name="input_nodes"></a> [nodes](#input\_nodes) | Set of Proxmox VE node names to configure APT repositories on (e.g. ["pve01"]). | `set(string)` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_ceph_enterprise_repositories"></a> [ceph\_enterprise\_repositories](#output\_ceph\_enterprise\_repositories) | Map of node name to Ceph enterprise repository state. |
| <a name="output_ceph_no_subscription_repositories"></a> [ceph\_no\_subscription\_repositories](#output\_ceph\_no\_subscription\_repositories) | Map of node name to Ceph no-subscription repository state. |
| <a name="output_enterprise_repositories"></a> [enterprise\_repositories](#output\_enterprise\_repositories) | Map of node name to Proxmox VE enterprise repository state. |
| <a name="output_no_subscription_repositories"></a> [no\_subscription\_repositories](#output\_no\_subscription\_repositories) | Map of node name to configured Proxmox VE no-subscription repository details. |
<!-- END_TF_DOCS -->
