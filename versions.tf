
terraform {
  required_version = ">= 1.6"
  required_providers {
    talos = {
      source = "siderolabs/talos"
      # v0.11.0 currently rejects the on_destroy object in
      # talos_machine_configuration_apply with a Value Conversion Error.
      version = ">= 0.7, < 0.11"
    }
  }
}
