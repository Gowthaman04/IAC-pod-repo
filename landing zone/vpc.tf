module "vpc" {
  source     = "github.com/GoogleCloudPlatform/cloud-foundation-fabric//modules/net-vpc?ref=v38.0.0"
  project_id = var.project_id
  name       = "lz-vpc"

  subnets = [
    {
      name                  = "snet-app"
      region                = var.region
      ip_cidr_range         = "10.10.0.0/24"
      enable_private_access = true
      flow_logs_config = {
        aggregation_interval = "INTERVAL_10_MIN"
        flow_sampling        = 0.5
      }
    },
    {
      name                  = "snet-data"
      region                = var.region
      ip_cidr_range         = "10.10.1.0/24"
      enable_private_access = true
      flow_logs_config = {
        aggregation_interval = "INTERVAL_10_MIN"
        flow_sampling        = 0.5
      }
    }
  ]
}