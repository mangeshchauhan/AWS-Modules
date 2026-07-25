resource "aws_vpc" "dev" {
  cidr_block = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support = true
  tags = merge(var.tags, { Name = "Dev-VPC"})
  lifecycle {
    create_before_destroy = true
  }
}
## Creating the Internet Gateway ###
resource "aws_internet_gateway" "dev" {
  vpc_id = aws_vpc.dev.id
  tags = merge(var.tags, { Name = "Dev-IGW"})
}

### Subnets Creation ###

resource "aws_subnet" "dev" {
  for_each = var.subnets
  vpc_id = aws_vpc.dev.id
  cidr_block = each.value.cidr_block
  availability_zone = each.value.availability_zone
  map_public_ip_on_launch = each.value.public
  tags = merge(var.tags, { Name = "${each.key}"})
}

## Creating Route Table for Subnets ##

resource "aws_route_table" "dev" {
  for_each = var.subnets
  vpc_id = aws_vpc.dev.id
  tags = merge(var.tags, { Name = "${each.key}-Route-Table"})
}

### Route Table Associations ###

resource "aws_route_table_association" "dev" {
  for_each = var.subnets
  subnet_id = aws_subnet.dev[each.key].id
  route_table_id = aws_route_table.dev[each.key].id
}

## Route for Internet Gateway in Public Subnets ##

resource "aws_route" "dev" {
  for_each = { for k, v in var.subnets : k => v if v.public }
  route_table_id = aws_route_table.dev[each.key].id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id = aws_internet_gateway.dev.id
}