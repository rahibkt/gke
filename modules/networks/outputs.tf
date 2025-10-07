output "network_id" {
  value = google_compute_network.this.network_id
}

output "id" {
  value = google_compute_network.this.id
}

output "gateway_ipv4" {
  value = google_compute_network.this.gateway_ipv4
}

output "subnet_ids" {
  description = "List of subnet IDs created in the VPC"
  value       = [for subnet in google_compute_subnetwork.this : subnet.id]
}

output "network_name" {
  value = google_compute_network.this.name
}