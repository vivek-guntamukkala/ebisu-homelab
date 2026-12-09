variable "state_passphrase" {
  description = "Passphrase for state and plan encryption (TF_VAR_state_passphrase, min 16 characters)."
  type        = string
  sensitive   = true
}
