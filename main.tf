terraform {
  required_version = ">= 1.6.0"

  backend "gcs" {
    bucket = "rahib-tf-state"
    prefix = "terraform/state"
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.16"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
  credentials = file(var.credentials_file)
}


module "networks" {
  source = "./modules/networks"
  
  network_name = "gke-vpc"
  subnets = {
    "asia-south1" = "10.2.0.0/20"
  }
  ingress_rules = {
    allow-internal = {
      priority      = 1000
      source_ranges = ["10.2.0.0/20"]
      protocols     = { all = [] }
      target_tags   = ["gke-public-node"]
    }
  }

  egress_rules = {
    allow-internet = {
      priority           = 1000
      destination_ranges = ["0.0.0.0/0"]
      protocols          = { all = [] }
      target_tags        = ["gke-public-node"]
    }
  }
}


module "gke" {
  source = "./modules/gke"

  cluster_name           = "gke-test-cluster"
  region                 = "asia-south1-a"
  network                = module.networks.network_name
  subnetwork             = element(module.networks.subnet_ids, 0)
  node_machine_type      = "e2-medium"
  node_count             = 1
  enable_private_nodes    = false
  enable_private_endpoint = false
  node_disk_size_gb       = 20
}



provider "helm" {
  alias = "gke"

  kubernetes {
    host                   = module.gke.endpoint
    cluster_ca_certificate = base64decode(module.gke.cluster_ca_certificate)
    token                  = data.google_client_config.default.access_token
  }
}
data "google_client_config" "default" {}

module "prometheus" {
  source       = "./modules/helm-charts"
  release_name = "prometheus"
  repository   = "https://prometheus-community.github.io/helm-charts"
  chart        = "prometheus"
  chart_version     = "27.23.0"
  namespace    = "monitoring"
  create_namespace = true
  values_file  = "./prometheus-values.yaml"

  providers = {
    helm = helm.gke
  }
}



