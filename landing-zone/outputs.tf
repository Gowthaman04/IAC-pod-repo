output "kms_keys" {
  value = { for k, v in module.kms.keys : k => v.id }
}

output "audit_log_bucket" {
  value = module.gcs_audit_logs.name
}

output "audit_log_dataset" {
  value = module.bq_audit_logs.id
}

output "billing_export_dataset" {
  value = module.bq_billing_export.id
}

output "vpc" {
  value = module.vpc.name
}