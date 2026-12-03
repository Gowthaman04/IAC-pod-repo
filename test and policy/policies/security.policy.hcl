
resource_policy "google_compute_firewall" "no_public_ssh" {
  enforcement_level = "mandatory"

  enforce {
    condition = (
      !contains(attrs.source_ranges, "0.0.0.0/0")
    )

    error_message = "Public SSH access is prohibited."
  }
}
