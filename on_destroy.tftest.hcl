mock_provider "talos" {}

variables {
  talos_config_version = "v1.13.6"
  cluster_name         = "test"
  cluster_endpoint     = "10.0.0.1"

  cluster_health_check = {
    enabled = false
  }

  control_plane_nodes = {
    cp1 = {
      node = "10.0.0.1"
    }
  }
}

run "reset_disabled_omits_on_destroy" {
  command = plan

  assert {
    condition     = talos_machine_configuration_apply.control_plane["cp1"].on_destroy == null
    error_message = "on_destroy must be omitted when reset is disabled"
  }
}

run "reset_enabled_is_rejected" {
  command = plan

  variables {
    control_plane_nodes = {
      cp1 = {
        node = "10.0.0.1"
        on_destroy = {
          reset = true
        }
      }
    }
  }

  expect_failures = [var.control_plane_nodes]
}
