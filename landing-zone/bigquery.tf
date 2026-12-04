module "bq_audit_logs" {
  source         = "github.com/GoogleCloudPlatform/cloud-foundation-fabric//modules/bigquery-dataset?ref=v38.0.0"
  project_id     = var.project_id
  id             = "audit_logs"
  location       = var.region
  encryption_key = module.kms.keys["bigquery-key"].id
}

module "bq_billing_export" {
  source     = "github.com/GoogleCloudPlatform/cloud-foundation-fabric//modules/bigquery-dataset?ref=v38.0.0"
  project_id = var.project_id
  id         = "billing_export"
  location   = var.region
}