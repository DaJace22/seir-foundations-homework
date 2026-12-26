# main.tf — the root module calls the network module once.
module "network" {
  source = "./modules/network"

  vpc_name = "app1"         # same values as the live network,
  vpc_cidr = "10.32.0.0/16" # so NOTHING in AWS should change
}
