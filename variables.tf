variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
  default     = "asia-south1"
}

variable "credentials_file" {
  description = "Path to GCP service account key file"
  type        = string
  default     = "key.json"
}

variable "gcs_bucket_name" {
  description = "GCS bucket name for storing Terraform state"
  type        = string
}

