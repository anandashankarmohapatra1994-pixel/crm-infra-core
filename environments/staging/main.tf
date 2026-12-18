terraform {
  required_version = ">= 1.5.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
  backend "gcs" {
    bucket = "crm-staging-terraform-state-bucket"
    prefix = "state/staging"
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

module "networking" {
  source              = "../../modules/networking"
  project_id          = var.project_id
  region              = var.region
  network_name        = "crm-staging-vpc"
  subnet_name         = "crm-staging-subnet"
  primary_subnet_cidr = "10.110.0.0/20"
  pods_ip_cidr        = "10.120.0.0/16"
  services_ip_cidr    = "10.130.0.0/20"
}

module "iam" {
  source                = "../../modules/iam"
  project_id            = var.project_id
  jenkins_sa_account_id = "jenkins-staging-deployer"
  custom_role_id        = "crmStagingDeployer"
}

module "artifact_registry" {
  source        = "../../modules/artifact_registry"
  project_id    = var.project_id
  location      = var.region
  repository_id = "crm-staging-repo"
}

module "gke" {
  source                 = "../../modules/gke"
  project_id             = var.project_id
  region                 = var.region
  cluster_name           = "crm-staging-cluster"
  vpc_name               = module.networking.vpc_name
  subnet_name            = module.networking.subnet_name
  min_node_count         = 1
  max_node_count         = 2
  machine_type           = "e2-medium"
  master_ipv4_cidr_block = "172.17.0.0/28"
  depends_on             = [module.artifact_registry]
}