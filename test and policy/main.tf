resource "google_compute_network" "lab5_vpc" {
  name                    = "lab5-security-vpc"
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"
}

resource "google_compute_subnetwork" "lab5_subnet" {
  name          = "lab5-security-subnet"
  region        = var.region
  network       = google_compute_network.lab5_vpc.id
  ip_cidr_range = "10.10.0.0/24"
}

resource "google_compute_firewall" "allow_ssh" {
  name      = "lab5-allow-ssh"
  network   = google_compute_network.lab5_vpc.name
  direction = "INGRESS"

  source_ranges = [var.ssh_source_range]

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}

resource "google_compute_instance" "lab5_vm" {
  name         = "lab5-security-vm"
  machine_type = "e2-medium"
  zone         = "${var.region}-b"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = 10
      type  = "pd-balanced"
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.lab5_subnet.id
  }

  labels = {
    environment = "dev"
    project     = "terraform-lab5"
    owner       = "devops"
  }
}
