# hermes (VM 100): OPNsense firewall and router. Imported in Phase 1.
# OPNsense's own configuration is NOT managed here (D34: via the OPNsense MCP).
# MAC addresses are deliberately omitted: the provider keeps them as computed values,
# so they stay out of the public repo and never change.

resource "proxmox_virtual_environment_vm" "hermes" {
  node_name = "olympus"
  vm_id     = 100
  name      = "hermes"

  bios          = "ovmf"
  machine       = "q35"
  scsi_hardware = "virtio-scsi-single"
  boot_order    = ["scsi0"]

  on_boot    = true
  started    = true
  protection = true

  # hermes is the router: never reboot it implicitly. Changes that need a
  # shutdown fail instead, and are done in a planned window.
  reboot_after_update = false

  agent {
    enabled = true
  }

  cpu {
    cores   = 2
    sockets = 1
    type    = "x86-64-v2-AES"
    flags   = ["+aes"]
  }

  memory {
    dedicated = 4096
    floating  = 2048
  }

  disk {
    datastore_id = "Performance"
    interface    = "scsi0"
    size         = 64
    file_format  = "raw"
    iothread     = true
  }

  efi_disk {
    datastore_id      = "Performance"
    file_format       = "raw"
    type              = "4m"
    pre_enrolled_keys = true
  }

  network_device {
    bridge = "vmbr0"
    model  = "virtio"
    queues = 4
  }

  network_device {
    bridge = "vmbr1"
    model  = "virtio"
    queues = 4
  }

  network_device {
    bridge = "vmbr2"
    model  = "virtio"
    queues = 4
  }

  operating_system {
    type = "l26"
  }

  startup {
    order = 1
  }

  lifecycle {
    prevent_destroy = true
  }
}
