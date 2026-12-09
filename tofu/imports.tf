# Phase 1: bring existing guests under OpenTofu without changing them.
# fafnir (101) is deliberately not imported; it is removed later via the MCP (P7).

import {
  to = proxmox_virtual_environment_vm.hermes
  id = "olympus/100"
}

import {
  to = proxmox_network_linux_bridge.vmbr0
  id = "olympus:vmbr0"
}

import {
  to = proxmox_network_linux_bridge.vmbr1
  id = "olympus:vmbr1"
}

import {
  to = proxmox_network_linux_bridge.vmbr2
  id = "olympus:vmbr2"
}


# Storage is deferred: Proxmox requires Datastore.Allocate (a write privilege) just to
# read a storage definition, and the token is read-only in Phase 1. Import the four
# storages (Performance, backups, local, local-zfs) when write scope is granted (G1).
