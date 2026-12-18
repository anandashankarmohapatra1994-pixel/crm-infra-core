output "cluster_name" {
  value = google_container_cluster.crm_cluster.name
}

output "node_service_account_email" {
  value = google_service_account.gke_node_sa.email
}