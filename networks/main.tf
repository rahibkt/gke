module "network" {
  source       = "../modules/network"
  network_name = "gke-vpc"
  subnets      = {
    "asia-south1" = "10.2.0.0/20"
  }         
}