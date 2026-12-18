resource "google_service_account" "jenkins_ci_sa" {
  account_id   = var.jenkins_sa_account_id
  display_name = "Jenkins CI/CD Pipeline Service Account"
  project      = var.project_id
}

resource "google_project_iam_custom_role" "cicd_deployer_role" {
  project     = var.project_id
  role_id     = var.custom_role_id
  title       = "CRM CI/CD Deployer Role"
  description = "Custom role for reading GKE cluster metadata and managing deployments"
  stage       = "GA"

  permissions = [
    "container.clusters.get",
    "container.deployments.get",
    "container.deployments.list",
    "container.deployments.create",
    "container.deployments.update",
    "container.pods.list"
  ]
}

resource "google_project_iam_member" "bind_custom_deployer_role" {
  project = var.project_id
  role    = google_project_iam_custom_role.cicd_deployer_role.id
  member  = "serviceAccount:${google_service_account.jenkins_ci_sa.email}"
}

resource "google_project_iam_member" "jenkins_artifact_writer" {
  project = var.project_id
  role    = "roles/artifactregistry.writer"
  member  = "serviceAccount:${google_service_account.jenkins_ci_sa.email}"
}
