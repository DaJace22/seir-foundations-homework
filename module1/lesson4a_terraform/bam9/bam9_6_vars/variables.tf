# variables.tf — BAM_9.6: the two values that changed every run in Section 10.

variable "vpc_name" {
  description = "Name tag for the VPC (the IGW's Name is built from it too)."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,20}$", var.vpc_name))
    error_message = "vpc_name must be 3-21 lowercase letters, numbers, or dashes, starting with a letter."
  }
}

variable "second_octet" {
  description = "Second octet of the VPC CIDR: 10.<second_octet>.0.0/16. Class A only."
  type        = number

  validation {
    condition     = var.second_octet >= 100 && var.second_octet <= 254
    error_message = "second_octet must be between 100 and 254."
  }
}
