variable "project_id" {
  type        = string
  description = "GCP Project ID"
}

variable "jenkins_sa_account_id" {
  type        = string
  default     = "jenkins-ci-deployer"
  description = "Service account ID for Jenkins CI/CD"
}

variable "custom_role_id" {
  type        = string
  default     = "crmCicdDeployer"
  description = "CamelCase custom role ID (no hyphens)"
}
