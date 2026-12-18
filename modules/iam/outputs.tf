output "jenkins_service_account_email" {
  value = google_service_account.jenkins_ci_sa.email
}

output "custom_role_id" {
  value = google_project_iam_custom_role.cicd_deployer_role.id
}