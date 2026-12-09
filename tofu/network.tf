# olympus host bridges. Real addresses come from the git-ignored schema/ip-schema.yaml
# (fetched from Bitwarden with scripts/fetch-ip-schema.ps1); no literal IPs here.
# Physical ports are pinned by name (lan0, wan0, wan1) since the PVE 9 upgrade.
# Bridge changes are applied only with console access to olympus.

locals {
  schema = yamldecode(file("${path.module}/../schema/ip-schema.yaml"))
  mgmt   = local.schema.segments.management
  mgmt_prefix = split("/", local.mgmt.subnet)[1]
}

resource "proxmox_network_linux_bridge" "vmbr0" {
  node_name  = "olympus"
  name       = "vmbr0"
  comment    = "VLAN"
  ports      = ["lan0"]
  vlan_aware = true
  vids       = "2-4094"
  autostart  = true
  address    = "${local.schema.hosts.olympus.address}/${local.mgmt_prefix}"
  gateway    = local.mgmt.gateway

  lifecycle {
    prevent_destroy = true
  }
}

resource "proxmox_network_linux_bridge" "vmbr1" {
  node_name = "olympus"
  name      = "vmbr1"
  comment   = "WAN"
  ports     = ["wan0"]
  autostart = true

  lifecycle {
    prevent_destroy = true
  }
}

resource "proxmox_network_linux_bridge" "vmbr2" {
  node_name = "olympus"
  name      = "vmbr2"
  comment   = "WAN2"
  ports     = ["wan1"]
  autostart = true

  lifecycle {
    prevent_destroy = true
  }
}
