# Endpoint and API token are read from the environment, injected by `bws run`:
#   PROXMOX_VE_ENDPOINT, PROXMOX_VE_API_TOKEN
# TLS is verified against the Proxmox root CA trusted on the admin workstation.
# The token is read-only (PVEAuditor) during Phase 1.

provider "proxmox" {}
