variable "network_name" {
  description = "Name of the VPC network"
  type        = string
}

variable "subnets" {
  description = "Map of region => CIDR range for subnets"
  type        = map(string)
  default = {}
}
