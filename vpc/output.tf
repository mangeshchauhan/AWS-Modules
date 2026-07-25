output "vpc_id" {
  value = aws_vpc.dev.id
}

output "internet_gateway_id" {
  value = aws_internet_gateway.dev.id
}
output "subnet_ids_map" {
  value = { for k, s in aws_subnet.dev : k => s.id }
}