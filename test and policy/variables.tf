
variable "project_id" {
  description = "Google Cloud project ID"
  type        = string
  default     = "sowndharyaproject"
}

variable "region" {
  description = "GCP region"
  type        = string
  default     = "us-central1"
}

variable "ssh_source_range" {
  description = "Allowed source range for SSH"
  type        = string

  default = "0.0.0.0/0"
}
