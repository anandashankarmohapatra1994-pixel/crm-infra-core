variable "project_id" {
  type        = string
  description = "GCP Project ID"
}

variable "region" {
  type        = string
  description = "GCP Region for regional resources"
}

variable "network_name" {
  type        = string
  default     = "crm-vpc-network"
  description = "Name of the custom VPC"
}

variable "subnet_name" {
  type        = string
  default     = "crm-gke-subnet"
  description = "Name of the GKE regional subnet"
}

variable "primary_subnet_cidr" {
  type        = string
  default     = "10.10.0.0/20"
  description = "Primary IP range for GKE nodes"
}

variable "pods_ip_cidr" {
  type        = string
  default     = "10.20.0.0/16"
  description = "Secondary IP range for GKE Pods"
}

variable "services_ip_cidr" {
  type        = string
  default     = "10.30.0.0/20"
  description = "Secondary IP range for GKE Services"
}