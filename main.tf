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
      version = "~> 2.8"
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




