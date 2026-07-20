data "aws_ami" "found_ami" {
  most_recent = true
  owners      = var.ami_owners

  dynamic "filter" {
    for_each = {
      for key, value in var.ami_filters :
      key => value
    }

    content {
      name   = filter.key
      values = filter.value
    }
  }
}