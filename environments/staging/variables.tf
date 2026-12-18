variable "project_id" {
  type        = string
  description = "GCP Project ID for staging"
}

variable "region" {
  type        = string
  default     = "asia-south1"
  description = "GCP Region"
}