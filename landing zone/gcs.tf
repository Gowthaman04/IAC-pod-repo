module "gcs_audit_logs" {
  source         = "github.com/GoogleCloudPlatform/cloud-foundation-fabric//modules/gcs?ref=v38.0.0"
  project_id     = var.project_id
  name           = "${var.project_id}-audit-logs"
  location       = var.region
  storage_class  = "STANDARD"
  force_destroy  = true
  encryption_key = module.kms.keys["storage-key"].id

  retention_policy = {
    retention_period = var.log_retention_seconds
    is_locked        = false
  }
}