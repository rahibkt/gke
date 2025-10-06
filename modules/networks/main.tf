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

# Ingress rules
resource "google_compute_firewall" "ingress" {
  for_each = var.ingress_rules

  name        = each.key
  network     = google_compute_network.this.id
  direction   = "INGRESS"
  priority    = each.value.priority
  source_ranges = each.value.source_ranges
  target_tags   = each.value.target_tags

  dynamic "allow" {
    for_each = each.value.protocols
    content {
      protocol = allow.key
      ports    = allow.value
    }
  }
}


resource "google_compute_firewall" "egress" {
  for_each = var.egress_rules

  name           = each.key
  network        = google_compute_network.this.id
  direction      = "EGRESS"
  priority       = each.value.priority
  destination_ranges = each.value.destination_ranges
  target_tags    = each.value.target_tags

  dynamic "allow" {
    for_each = each.value.protocols
    content {
      protocol = allow.key
      ports    = allow.value
    }
  }
}
