# modules/network/variables.tf — the module's inputs.
variable "vpc_name" {
  description = "Name tag for the VPC; the IGW's Name is built from it."
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block, a /16. Subnets are carved from it with cidrsubnet()."
  type        = string
}
