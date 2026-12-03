
run "verify_vm_name" {
  command = plan

  assert {
    condition     = google_compute_instance.lab5_vm.name == "lab5-security-vm"
    error_message = "VM name must be lab5-security-vm."
  }
}


run "verify_vm_machine_type" {
  command = plan

  assert {
    condition     = google_compute_instance.lab5_vm.machine_type == "e2-medium"
    error_message = "VM must use e2-medium machine type."
  }
}


run "verify_vm_zone" {
  command = plan

  assert {
    condition     = google_compute_instance.lab5_vm.zone == "${var.region}-b"
    error_message = "VM must be deployed in the expected zone."
  }
}


run "verify_vm_disk_size" {
  command = plan

  assert {
    condition     = google_compute_instance.lab5_vm.boot_disk[0].initialize_params[0].size == 10
    error_message = "VM boot disk must be 10 GB."
  }
}


run "verify_vm_disk_type" {
  command = plan

  assert {
    condition     = google_compute_instance.lab5_vm.boot_disk[0].initialize_params[0].type == "pd-balanced"
    error_message = "VM must use pd-balanced disk."
  }
}


run "verify_vm_os" {
  command = plan

  assert {
    condition = strcontains(
      google_compute_instance.lab5_vm.boot_disk[0].initialize_params[0].image,
      "debian-12"
    )
    error_message = "VM must use Debian 12."
  }
}


run "verify_vm_subnet" {
  command = plan

  assert {
    condition = (
      google_compute_subnetwork.lab5_subnet.name == "lab5-security-subnet"
    )
    error_message = "VM must use the Lab 5 custom subnet."
  }
}


run "verify_vm_no_external_ip" {
  command = plan

  assert {
    condition = (
      length(
        google_compute_instance.lab5_vm.network_interface[0].access_config
      ) == 0
    )
    error_message = "VM must not have a public external IP."
  }
}

run "verify_vm_environment_label" {
  command = plan

  assert {
    condition = (
      google_compute_instance.lab5_vm.labels["environment"] == "dev"
    )
    error_message = "VM must have dev environment label."
  }
}

run "verify_vm_project_label" {
  command = plan

  assert {
    condition = (
      google_compute_instance.lab5_vm.labels["project"] == "terraform-lab5"
    )
    error_message = "VM must have project label."
  }
}


run "verify_vm_owner_label" {
  command = plan

  assert {
    condition = (
      google_compute_instance.lab5_vm.labels["owner"] == "devops"
    )
    error_message = "VM must have owner label."
  }
}


/*run "verify_vm_automatic_restart" {
  command = plan

  assert {
    condition = (
      google_compute_instance.lab5_vm.scheduling[0].automatic_restart == false
    )
    error_message = "VM must not allow stopping for updates."
  }
}
*/