# iam

Manages datacenter-level Proxmox VE resource pools, custom least-privilege roles, users, API tokens, and ACL bindings.

## Usage

```hcl
module "iam" {
  source = "../../modules/iam"

  pools = {
    infra      = { comment = "Core infrastructure (DNS, reverse proxy)" }
    kubernetes = { comment = "Talos Linux Kubernetes cluster" }
    workloads  = { comment = "General VMs and LXC containers" }
    templates  = { comment = "Base VM templates" }
  }

  roles = {
    Provisioner = {
      privileges = [
        "Datastore.Allocate",
        "Datastore.AllocateSpace",
        "Datastore.AllocateTemplate",
        "Datastore.Audit",
        "Pool.Allocate",
        "Pool.Audit",
        "SDN.Use",
        "Sys.Audit",
        "VM.Allocate",
        "VM.Audit",
        "VM.Clone",
        "VM.Config.CDROM",
        "VM.Config.Cloudinit",
        "VM.Config.CPU",
        "VM.Config.Disk",
        "VM.Config.HWType",
        "VM.Config.Memory",
        "VM.Config.Network",
        "VM.Config.Options",
        "VM.PowerMgmt",
      ]
    }
  }

  users = {
    "provisioner@pve" = {
      comment = "Scoped workload provisioning user"
    }
  }

  tokens = {
    provisioner_tofu = {
      user_id               = "provisioner@pve"
      token_name            = "tofu"
      comment               = "OpenTofu workload provisioning token"
      privileges_separation = true
    }
  }

  acls = {
    provisioner_user = {
      path    = "/"
      role_id = "Provisioner"
      user_id = "provisioner@pve"
    }
    provisioner_token = {
      path     = "/"
      role_id  = "Provisioner"
      token_id = "provisioner@pve!tofu"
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
| [proxmox_acl.this](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/acl) | resource |
| [proxmox_user_token.this](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/user_token) | resource |
| [proxmox_virtual_environment_pool.this](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/virtual_environment_pool) | resource |
| [proxmox_virtual_environment_role.this](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/virtual_environment_role) | resource |
| [proxmox_virtual_environment_user.this](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/virtual_environment_user) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_acls"></a> [acls](#input\_acls) | Map of logical keys to Proxmox ACL assignments (specify exactly one of user\_id, token\_id, or group\_id). | <pre>map(object({<br/>    path      = string<br/>    role_id   = string<br/>    user_id   = optional(string)<br/>    token_id  = optional(string)<br/>    group_id  = optional(string)<br/>    propagate = optional(bool, true)<br/>  }))</pre> | `{}` | no |
| <a name="input_pools"></a> [pools](#input\_pools) | Map of Proxmox resource pool IDs to their configuration (e.g. infra, kubernetes, workloads, templates). | <pre>map(object({<br/>    comment = optional(string)<br/>  }))</pre> | `{}` | no |
| <a name="input_roles"></a> [roles](#input\_roles) | Map of custom Proxmox role IDs to their privilege sets. | <pre>map(object({<br/>    privileges = set(string)<br/>  }))</pre> | `{}` | no |
| <a name="input_tokens"></a> [tokens](#input\_tokens) | Map of logical keys to Proxmox API token configurations. | <pre>map(object({<br/>    user_id               = string<br/>    token_name            = string<br/>    comment               = optional(string)<br/>    expiration_date       = optional(string)<br/>    privileges_separation = optional(bool, true)<br/>  }))</pre> | `{}` | no |
| <a name="input_users"></a> [users](#input\_users) | Map of Proxmox user IDs (e.g. "provisioner@pve") to their configuration. | <pre>map(object({<br/>    comment         = optional(string)<br/>    email           = optional(string)<br/>    enabled         = optional(bool, true)<br/>    groups          = optional(set(string))<br/>    expiration_date = optional(string)<br/>  }))</pre> | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_pool_ids"></a> [pool\_ids](#output\_pool\_ids) | Map of created Proxmox resource pool IDs. |
| <a name="output_role_ids"></a> [role\_ids](#output\_role\_ids) | Map of created Proxmox role IDs. |
| <a name="output_token_ids"></a> [token\_ids](#output\_token\_ids) | Map of logical token keys to their full Proxmox token IDs (user@realm!token-name). |
| <a name="output_token_values"></a> [token\_values](#output\_token\_values) | Map of logical token keys to their full API token values (user@realm!token-name=secret). |
| <a name="output_user_ids"></a> [user\_ids](#output\_user\_ids) | Map of created Proxmox user IDs. |
<!-- END_TF_DOCS -->
