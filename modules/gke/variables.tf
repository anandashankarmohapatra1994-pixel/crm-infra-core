variable "project_id" {
  type        = string
  description = "GCP Project ID"
}

variable "region" {
  type        = string
  description = "GCP Region for regional GKE cluster"
}

variable "cluster_name" {
  type        = string
  default     = "crm-gke-cluster"
  description = "GKE cluster name"
}

variable "vpc_name" {
  type        = string
  description = "Target VPC name"
}

variable "subnet_name" {
  type        = string
  description = "Target GKE subnet name"
}

variable "min_node_count" {
  type        = number
  default     = 1
  description = "Minimum nodes per zone"
}

variable "max_node_count" {
  type        = number
  default     = 3
  description = "Maximum nodes per zone"
}

variable "machine_type" {
  type        = string
  default     = "e2-standard-4"
  description = "Compute Engine machine type for GKE nodes"
}

variable "master_ipv4_cidr_block" {
  type        = string
  default     = "172.16.0.0/28"
  description = "Non-overlapping /28 CIDR block for the GKE control plane"
}