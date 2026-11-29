locals {
  iam_role_name = var.is_existing_iam_role ? data.aws_iam_role.iam_role[0].name : aws_iam_role.iam_role.name
  iam_role_arn  = var.is_existing_iam_role ? data.aws_iam_role.iam_role[0].arn : aws_iam_role.iam_role.arn
  iam_role_id   = var.is_existing_iam_role ? data.aws_iam_role.iam_role[0].id : aws_iam_role.iam_role.id
  iam_role_creation_date = var.is_existing_iam_role ? data.aws_iam_role.iam_role[0].create_date : aws_iam_role.iam_role.create_date

  iam_policy_arns = var.iam_role_policies != null ? [for policy_name in keys(var.iam_role_policies) : aws_iam_policy.iam_role_policy[policy_name].arn] : []
  iam_policy_attachment_count = var.iam_role_policies != null ? [for policy_name in keys(var.iam_role_policies) : aws_iam_policy.iam_role_policy[policy_name].attachment_count] : []
}