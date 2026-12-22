locals {
  sorted_nodes = sort(tolist(var.nodes))
  primary_node = local.sorted_nodes[0]

  downloads = merge([
    for image_key, img in var.images : {
      for node in(img.shared ? [local.primary_node] : local.sorted_nodes) :
      "${node}/${image_key}" => merge(img, {
        node_name = node
      })
    }
  ]...)
}

resource "proxmox_download_file" "this" {
  for_each = local.downloads

  node_name               = each.value.node_name
  datastore_id            = each.value.datastore_id
  content_type            = each.value.content_type
  url                     = each.value.url
  file_name               = each.value.file_name
  decompression_algorithm = each.value.decompression_algorithm
  checksum                = each.value.checksum
  checksum_algorithm      = each.value.checksum_algorithm
  overwrite               = each.value.overwrite
  overwrite_unmanaged     = each.value.overwrite_unmanaged
  upload_timeout          = each.value.upload_timeout
  verify                  = each.value.verify
}
