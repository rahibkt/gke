variable "release_name" {
  type        = string
  description = "Name of the Helm release"
}

variable "repository" {
  type        = string
  description = "Helm chart repository URL"
}

variable "chart" {
  type        = string
  description = "Helm chart name"
}

variable "chart_version" {
  type        = string
  description = "Helm chart version"
}

variable "namespace" {
  type        = string
  description = "Kubernetes namespace to deploy"
  default     = "default"
}

variable "create_namespace" {
  type    = bool
  default = true
}

variable "values_file" {
  type        = string
  description = "Path to custom values.yaml"
  default = null
}
