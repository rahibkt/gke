variable "network_name" {
  description = "Name of the VPC network"
  type        = string
}

variable "subnets" {
  description = "Map of region => CIDR range for subnets"
  type        = map(string)
  default = {}
}

variable "ingress_rules" {
  description = "Map of ingress firewall rules"
  type = map(object({
    priority      = number
    source_ranges = list(string)
    protocols     = map(list(string)) 
    target_tags   = list(string)
  }))
  default = {}
}

variable "egress_rules" {
  description = "Map of egress firewall rules"
  type = map(object({
    priority           = number
    destination_ranges = list(string)
    protocols          = map(list(string)) 
    target_tags        = list(string)
  }))
  default = {}
}
