resource "aws_iam_role" "iam_role" {
  name               = var.iam_role_name
  description        = var.iam_role_description
  assume_role_policy = var.iam_assume_role_policy

  force_detach_policies = var.is_iam_force_detach_policies
  max_session_duration  = var.iam_max_session_duration

  permissions_boundary = var.iam_permissions_boundary

  tags = var.iam_tags

}

resource "aws_iam_policy" "iam_role_policy" {
  for_each    = var.iam_role_policies != null ? var.iam_role_policies : {}
  name        = each.key
  description = "Policy ${each.key} for IAM role ${local.iam_role_name}"
  policy      = each.value
  tags        = merge(var.iam_tags, { "PolicyName" = each.key })
}

resource "aws_iam_role_policy_attachment" "iam_role_policy_attachment" {
  for_each = var.iam_role_policies != null ? var.iam_role_policies : {}
  role     = local.iam_role_name
  policy_arn = aws_iam_policy.iam_role_policy[each.key].arn
}

resource "aws_iam_role_policy_attachment" "managed_policy_attachment" {
  for_each = toset(var.managed_policy_arns)
  role     = local.iam_role_name
  policy_arn = each.value
}