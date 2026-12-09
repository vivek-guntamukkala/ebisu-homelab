# Read-only connectivity check: endpoint, TLS and token.
data "proxmox_version" "olympus" {}

output "pve_version" {
  value = data.proxmox_version.olympus.version
}
