provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}



resource "google_compute_network" "lab8_vpc" {
  name                    = "lab9-tf-vpc"
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"
  description             = "Lab 9 Infra Manager VPC"
}



resource "google_compute_subnetwork" "lab8_subnet" {
  name                     = "lab9-tf-subnet"
  ip_cidr_range            = "10.10.0.0/24"
  region                   = var.region
  network                  = google_compute_network.lab8_vpc.id
  private_ip_google_access = true
}


resource "google_compute_instance" "lab8_vm" {
  name         = "lab9-tf-vm"
  machine_type = "e2-micro"
  zone         = var.zone

  tags = ["lab8-vm"]

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2404-lts-amd64"
      size  = 10
      type  = "pd-balanced"
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.lab8_subnet.id

    # No external IP
  }

  labels = {
    environment = var.environment
    managed_by  = "infra-manager"
  }

  metadata = {
    lab = "lab8"
  }
}

resource "google_compute_firewall" "lab9_allow_ssh" {
  name    = "lab9-tf-allow-ssh"
  network = google_compute_network.lab8_vpc.id

  direction     = "INGRESS"
  source_ranges = ["10.10.0.0/24"]

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  description = "Lab 9 SSH firewall rule"
}