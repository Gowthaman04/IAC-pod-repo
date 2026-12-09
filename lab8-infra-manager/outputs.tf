output "vpc_name" {
  description = "Created VPC name"
  value       = google_compute_network.lab8_vpc.name
}

output "subnet_name" {
  description = "Created subnet name"
  value       = google_compute_subnetwork.lab8_subnet.name
}

output "subnet_cidr" {
  description = "Subnet IP range"
  value       = google_compute_subnetwork.lab8_subnet.ip_cidr_range
}

output "vm_name" {
  description = "Created VM name"
  value       = google_compute_instance.lab8_vm.name
}

output "vm_internal_ip" {
  description = "VM internal IP address"
  value       = google_compute_instance.lab8_vm.network_interface[0].network_ip
}

output "vm_zone" {
  description = "VM zone"
  value       = google_compute_instance.lab8_vm.zone
}