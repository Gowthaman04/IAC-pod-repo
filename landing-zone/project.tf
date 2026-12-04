module "project" {
  source = "github.com/GoogleCloudPlatform/cloud-foundation-fabric//modules/project?ref=v38.0.0"
  name   = var.project_id

  project_reuse = {}

  services = [
    "cloudkms.googleapis.com",
    "compute.googleapis.com",
    "logging.googleapis.com",
    "bigquery.googleapis.com",
    "storage.googleapis.com",
    "orgpolicy.googleapis.com",
    "iam.googleapis.com",
  ]

  /* org_policies = {
    "iam.disableServiceAccountKeyCreation"  = { rules = [{ enforce = true }] }
    "storage.uniformBucketLevelAccess"      = { rules = [{ enforce = true }] }
    "compute.requireOsLogin"                = { rules = [{ enforce = true }] }
    "compute.disableSerialPortAccess"       = { rules = [{ enforce = true }] }
    "sql.restrictPublicIp"                  = { rules = [{ enforce = true }] }
    "compute.vmExternalIpAccess"            = { rules = [{ deny = { all = true } }] }
    "gcp.resourceLocations" = {
      rules = [{
        allow = {
          values = ["in:asia-south1-locations", "in:asia-south2-locations"]
        }
      }]
    }
  } */

  logging_sinks = {
    audit-to-gcs = {
      type        = "storage"
      destination = module.gcs_audit_logs.name
      filter      = "logName:\"cloudaudit.googleapis.com\""
    }
    audit-to-bq = {
      type                  = "bigquery"
      destination           = module.bq_audit_logs.id
      filter                = "logName:\"cloudaudit.googleapis.com\""
      bq_partitioned_table  = true
    }
  }
}