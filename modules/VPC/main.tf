resource "aws_vpc" "vpc" {
  count                = var.is_create_vpc ? 1 : 0
  cidr_block           = var.vpc_cidr
  enable_dns_support   = var.enable_dns_support
  enable_dns_hostnames = var.enable_dns_hostnames
  instance_tenancy     = var.instance_tenancy

  tags = merge(var.tags, {
    Name = var.name
  })
}

# Use created or provided VPC ID
locals {
  vpc_id = var.is_create_vpc ? aws_vpc.vpc[0].id : var.vpc_id
}

# Internet Gateway (only if asked and we have public subnets)
resource "aws_internet_gateway" "internet_gw" {
  count  = var.create_igw && length(local.public_subnets) > 0 ? 1 : 0
  vpc_id = local.vpc_id

  tags = merge(var.tags, {
    Name = "${var.name}-igw"
  })
}

# ---------- PUBLIC SUBNETS ----------
resource "aws_subnet" "public" {
  for_each = local.public_subnets

  vpc_id                  = local.vpc_id
  cidr_block              = each.value.cidr
  availability_zone       = each.value.az
  map_public_ip_on_launch = true

  tags = merge(var.tags, var.public_subnet_tags, {
    Name = each.value.name
    Tier = "public"
  })
}

resource "aws_route_table" "public" {
  count  = length(local.public_subnets) > 0 ? 1 : 0
  vpc_id = local.vpc_id

  tags = merge(var.tags, var.route_table_tags, {
    Name = "${var.name}-public-rt"
    Tier = "public"
  })
}

resource "aws_route" "public_internet_gateway" {
  count                  = var.create_igw && length(local.public_subnets) > 0 ? 1 : 0
  route_table_id         = aws_route_table.public[0].id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.internet_gw[0].id
}

resource "aws_route_table_association" "public" {
  for_each       = aws_subnet.public
  subnet_id      = each.value.id
  route_table_id = aws_route_table.public[0].id
}

# ---------- PRIVATE SUBNETS ----------
resource "aws_subnet" "private" {
  for_each = local.private_subnets

  vpc_id            = local.vpc_id
  cidr_block        = each.value.cidr
  availability_zone = each.value.az

  tags = merge(var.tags, var.private_subnet_tags, {
    Name = each.value.name
    Tier = "private"
  })
}

resource "aws_route_table" "private" {
  count  = length(local.private_subnets) > 0 ? 1 : 0
  vpc_id = local.vpc_id

  tags = merge(var.tags, var.route_table_tags, {
    Name = "${var.name}-private-rt"
    Tier = "private"
  })
}

resource "aws_route_table_association" "private" {
  for_each       = aws_subnet.private
  subnet_id      = each.value.id
  route_table_id = aws_route_table.private[0].id
}

resource "aws_eip" "nat" {
  count  = var.create_nat_gateway && local.subnet_exists ? 1 : 0
  domain = "vpc"

  tags = merge(var.tags, {
    Name = "${var.name}-nat-eip"
  })
}

resource "aws_nat_gateway" "nat_gw" {
  count         = var.create_nat_gateway && local.subnet_exists ? 1 : 0
  allocation_id = aws_eip.nat[0].id
  # Place NAT in the lexicographically-first public subnet for determinism
  subnet_id = aws_subnet.public[sort(keys(aws_subnet.public))[0]].id

  tags = merge(var.tags, {
    Name = "${var.name}-nat"
  })
}

resource "aws_route" "private_to_nat" {
  count                  = var.create_nat_gateway && length(local.private_subnets) > 0 ? 1 : 0
  route_table_id         = aws_route_table.private[0].id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat_gw[0].id
}
