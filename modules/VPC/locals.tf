locals {
  azs = var.azs != [] ? var.azs : data.aws_availability_zones.available.names

  # Build keyed maps for for_each
  public_subnets = {
    for idx, cidr in var.public_subnet_cidrs :
    format("%s-public-%02d", var.name, idx + 1) => {
      cidr = cidr
      az   = local.azs[idx % length(local.azs)]
      name = format("%s-public-%s", var.name, local.azs[idx % length(local.azs)])
    } if var.create_public_subnets
  }

  private_subnets = {
    for idx, cidr in var.private_subnet_cidrs :
    format("%s-private-%02d", var.name, idx + 1) => {
      cidr = cidr
      az   = local.azs[idx % length(local.azs)]
      name = format("%s-private-%s", var.name, local.azs[idx % length(local.azs)])
    } if var.create_private_subnets
  }

  subnet_exists = length(local.private_subnets) > 0 || length(local.public_subnets) > 0

}
