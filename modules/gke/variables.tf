

variable "region" {
  description = "GCP Region"
  type        = string
  default     = "asia-south1"
}

variable "cluster_name" {
  description = "Name of the GKE cluster"
  type        = string
}

variable "network" {
  description = "VPC network name"
  type        = string
}

variable "subnetwork" {
  description = "Subnetwork name or self link"
  type        = string
}

variable "node_machine_type" {
  description = "Machine type for the nodes"
  type        = string
  default     = "e2-medium"
}

variable "node_count" {
  description = "Number of nodes in the pool"
  type        = number
  default     = 2
}

variable "enable_private_endpoint" {
  type = bool
  description = "Boolean for seting k8s api private or public"
}

variable "enable_private_nodes" {
  type = bool
  description = "Does node requires public ip"
}

variable "node_disk_size_gb" {
  description = "Size of the node boot disk in GB"
  type        = number
  default     = 100
}

variable "node_disk_type" {
  description = "Type of disk used for nodes (pd-standard, pd-balanced, pd-ssd)"
  type        = string
  default     = "pd-balanced"
}
