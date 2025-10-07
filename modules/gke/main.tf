resource "google_container_cluster" "this" {
  name     = var.cluster_name
  location = var.region
  network    = var.network
  subnetwork = var.subnetwork

  remove_default_node_pool = true
  initial_node_count       = 1
  deletion_protection = false
  private_cluster_config {
    enable_private_nodes    = var.enable_private_nodes 
    enable_private_endpoint = var.enable_private_endpoint
  }

  logging_service    = "logging.googleapis.com/kubernetes"
  monitoring_service = "monitoring.googleapis.com/kubernetes"

 
  addons_config {
    http_load_balancing {
      disabled = true
    }
   
  }

  release_channel {
    channel = "STABLE"
  }
}



resource "google_container_node_pool" "default" {
  name       = "${var.cluster_name}-node-pool"
  location   = var.region
  cluster    = google_container_cluster.this.name
  node_count = var.node_count

  node_config {
    preemptible  = false
    machine_type = var.node_machine_type
    disk_size_gb = var.node_disk_size_gb
    disk_type    = var.node_disk_type

    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]

   
    tags = ["gke-public-node"]

    metadata = {
      disable-legacy-endpoints = "true"
    }
  }

  management {
    auto_repair  = true
    auto_upgrade = true
  }

  upgrade_settings {
    max_surge       = 1
    max_unavailable = 0
  }
}

