# images

Downloads OS ISOs, LXC templates (`vztmpl`), and VM disk images (`import`) directly onto Proxmox VE nodes via the Proxmox `download-url` API (`proxmox_download_file`).

- When `shared = false` (default, e.g. `datastore_id = "local"`), each image is downloaded to **every** node in `var.nodes`.
- When `shared = true` (e.g. a shared TrueNAS NFS datastore), each image is downloaded **once** via the first node.

## Usage

```hcl
module "images" {
  source = "../../modules/images"

  nodes = ["pve01"]

  images = {
    debian-12-lxc = {
      url          = "http://download.proxmox.com/images/system/debian-12-standard_12.12-1_amd64.tar.zst"
      content_type = "vztmpl"
      datastore_id = "local"
    }
    talos-linux = {
      url          = "https://factory.talos.dev/image/ce4c980550dd2ab1b17bbf2b08801c7eb59418eafe8f279833297925d67c7515/v1.9.5/metal-amd64.iso"
      content_type = "iso"
      datastore_id = "local"
      file_name    = "talos-v1.9.5-nocloud-amd64.iso"
    }
    fedora-coreos = {
      url                     = "https://builds.coreos.fedoraproject.org/prod/streams/stable/builds/41.20250302.3.2/x86_64/fedora-coreos-41.20250302.3.2-proxmoxve.x86_64.qcow2.xz"
      content_type            = "import"
      datastore_id            = "local"
      file_name               = "fedora-coreos-41.20250302.3.2-proxmoxve.x86_64.qcow2"
      decompression_algorithm = "xz"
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
| [proxmox_download_file.this](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/download_file) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_images"></a> [images](#input\_images) | Map of logical image names to their download configuration (ISOs, LXC templates, or cloud/disk images). | <pre>map(object({<br/>    url                     = string<br/>    content_type            = string<br/>    datastore_id            = optional(string, "local")<br/>    file_name               = optional(string)<br/>    decompression_algorithm = optional(string)<br/>    checksum                = optional(string)<br/>    checksum_algorithm      = optional(string)<br/>    overwrite               = optional(bool, true)<br/>    overwrite_unmanaged     = optional(bool, false)<br/>    upload_timeout          = optional(number, 600)<br/>    verify                  = optional(bool, true)<br/>    shared                  = optional(bool, false)<br/>  }))</pre> | `{}` | no |
| <a name="input_nodes"></a> [nodes](#input\_nodes) | Set of Proxmox VE node names in the cluster. Local images are downloaded to every node; shared images are downloaded once via the first node. | `set(string)` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_file_ids"></a> [file\_ids](#output\_file\_ids) | Map of "<node>/<image\_key>" to Proxmox volume IDs (e.g. local:vztmpl/debian-12-standard.tar.zst). |
<!-- END_TF_DOCS -->
