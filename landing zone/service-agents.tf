data "google_project" "this" {
  project_id = var.project_id
}

data "google_storage_project_service_account" "gcs" {
  project = var.project_id
}

data "google_bigquery_default_service_account" "bq" {
  project = var.project_id
}

locals {
  gcs_agent = "serviceAccount:${data.google_storage_project_service_account.gcs.email_address}"
  bq_agent  = "serviceAccount:${data.google_bigquery_default_service_account.bq.email}"
}