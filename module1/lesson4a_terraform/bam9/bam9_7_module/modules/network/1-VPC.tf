# this  makes  vpc.id which is aws_vpc.app1.id
resource "aws_vpc" "app1" {
  cidr_block = var.vpc_cidr

  tags = {
    Name    = var.vpc_name
    Service = "application1"
    Owner   = "Chewbacca"
    Planet  = "Mustafar"
  }
}