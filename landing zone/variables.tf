variable "project_id" {
  description = "Your existing GCP project ID"
  type        = string
 // default = "sowndharyaproject"
}

variable "region" {
  description = "Primary region"
  type        = string
 // default     = "asia-south1"
}

variable "log_retention_seconds" {
  description = "Retention for the audit log bucket (30 days)"
  type        = number
  default     = 2592000
}