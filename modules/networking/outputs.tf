output "vpc_name" {
  value = google_compute_network.crm_vpc.name
}

output "subnet_name" {
  value = google_compute_subnetwork.crm_gke_subnet.name
}