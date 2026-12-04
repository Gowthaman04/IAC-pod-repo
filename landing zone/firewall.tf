module "firewall" {
  source     = "github.com/GoogleCloudPlatform/cloud-foundation-fabric//modules/net-vpc-firewall?ref=v38.0.0"
  project_id = var.project_id
  network    = module.vpc.name

  default_rules_config = {
    disabled = true
  }

  ingress_rules = {
    allow-iap-ssh = {
      description   = "SSH only through Identity-Aware Proxy"
      deny          = false
      priority      = 1000
      source_ranges = ["35.235.240.0/20"]
      rules         = [{ protocol = "tcp", ports = ["22"] }]
    }
    deny-all-ingress = {
      description   = "Explicit deny-all ingress"
      deny          = true
      priority      = 65000
      source_ranges = ["0.0.0.0/0"]
      rules         = [{ protocol = "all" }]
    }
  }
}