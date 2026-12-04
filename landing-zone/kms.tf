module "kms" {
  source     = "github.com/GoogleCloudPlatform/cloud-foundation-fabric//modules/kms?ref=v38.0.0"
  project_id = var.project_id

  keyring = {
    location = var.region
    name     = "lz-keyring"
  }

  keys = {
    storage-key = {
      rotation_period = "7776000s" # 90 days
      iam = {
        "roles/cloudkms.cryptoKeyEncrypterDecrypter" = [local.gcs_agent]
      }
    }
    bigquery-key = {
      rotation_period = "7776000s"
      iam = {
        "roles/cloudkms.cryptoKeyEncrypterDecrypter" = [local.bq_agent]
      }
    }
  }
}