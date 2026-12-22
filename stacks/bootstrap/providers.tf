# By default, bpg/proxmox reads authentication from environment variables:
#   PROXMOX_VE_ENDPOINT  (e.g. "https://192.168.1.10:8006/")
#   PROXMOX_VE_API_TOKEN (e.g. "opentofu@pve!bootstrap=<secret>")
#   PROXMOX_VE_INSECURE  (e.g. "true" while using self-signed certificates)
#
# When using mise, these are loaded automatically from ~/.mise/.env.
# Any non-null variables below override the corresponding environment variable.
provider "proxmox" {
  endpoint  = var.proxmox_endpoint
  api_token = var.proxmox_api_token
  insecure  = var.proxmox_insecure
}
