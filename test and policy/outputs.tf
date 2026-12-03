output "vm_name" {
  value = google_compute_instance.lab5_vm.name
}

output "vm_internal_ip" {
  value = google_compute_instance.lab5_vm.network_interface[0].network_ip
}

output "vm_zone" {
  value = google_compute_instance.lab5_vm.zone
}