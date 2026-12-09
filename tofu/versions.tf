# OpenTofu root for olympus (Proxmox VE 9.x).
# Secrets come from Bitwarden via `bws run` (see docs/secrets.md); nothing secret lives here.

terraform {
  required_version = ">= 1.13.0"

  required_providers {
    proxmox = {
      source = "bpg/proxmox"
      # Patch updates only; .terraform.lock.hcl pins the exact build.
      version = "~> 0.125.2"
    }
  }

  # Client-side state and plan encryption. The passphrase is TF_VAR_state_passphrase
  # in the iac-deploy project. State files stay git-ignored even though encrypted.
  encryption {
    key_provider "pbkdf2" "main" {
      passphrase = var.state_passphrase
    }

    method "aes_gcm" "main" {
      keys = key_provider.pbkdf2.main
    }

    state {
      method   = method.aes_gcm.main
      enforced = true
    }

    plan {
      method   = method.aes_gcm.main
      enforced = true
    }
  }
}
