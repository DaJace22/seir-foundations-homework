# modules/network/outputs.tf — what the module hands back to whoever calls it.
output "vpc_id" {
  description = "ID of the VPC."
  value       = aws_vpc.app1.id
}

output "public_subnet_ids" {
  description = "Public subnet IDs, in AZ order 1a, 1b, 1c."
  value = [
    aws_subnet.public-eu-west-1a.id,
    aws_subnet.public-eu-west-1b.id,
    aws_subnet.public-eu-west-1c.id,
  ]
}

output "private_subnet_ids" {
  description = "Private subnet IDs, in AZ order 1a, 1b, 1c."
  value = [
    aws_subnet.private-eu-west-1a.id,
    aws_subnet.private-eu-west-1b.id,
    aws_subnet.private-eu-west-1c.id,
  ]
}

output "nat_gateway_id" {
  description = "ID of the (single) NAT gateway."
  value       = aws_nat_gateway.nat.id
}
