variable "project_id" {
  type        = string
  description = "GCP Project ID"
}

variable "location" {
  type        = string
  description = "GCP region for the Artifact Registry repository"
}

variable "repository_id" {
  type        = string
  default     = "crm-features-repo"
  description = "Artifact Registry repository ID"
}

variable "description" {
  type        = string
  default     = "Docker repository for CRM microservice images"
  description = "Repository description"
}