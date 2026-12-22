output "file_ids" {
  description = "Map of \"<node>/<image_key>\" to Proxmox volume IDs (e.g. local:vztmpl/debian-12-standard.tar.zst)."
  value = {
    for k, v in proxmox_download_file.this : k => v.id
  }
}
