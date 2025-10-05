resource "google_compute_network" "this" {
  name                    = var.network_name
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "this" {
  for_each = var.subnets

  name          = "${var.network_name}-${each.key}-subnet"
  ip_cidr_range = each.value
  region        = each.key
  network       = google_compute_network.this.id
}
