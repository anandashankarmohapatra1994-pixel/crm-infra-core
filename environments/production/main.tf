terraform {
  required_version = ">= 1.5.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
  backend "gcs" {
    bucket = "crm-prod-terraform-state-bucket"
    prefix = "state/production"
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

module "networking" {
  source     = "../../modules/networking"
  project_id = var.project_id
  region     = var.region
}

module "iam" {
  source     = "../../modules/iam"
  project_id = var.project_id
}

module "artifact_registry" {
  source        = "../../modules/artifact_registry"
  project_id    = var.project_id
  location      = var.region
  repository_id = "crm-features-repo"
}

module "gke" {
  source         = "../../modules/gke"
  project_id     = var.project_id
  region         = var.region
  cluster_name   = "crm-prod-cluster"
  vpc_name       = module.networking.vpc_name
  subnet_name    = module.networking.subnet_name
  min_node_count = 2
  max_node_count = 5
  machine_type   = "e2-standard-4"
  depends_on     = [module.artifact_registry]
}
