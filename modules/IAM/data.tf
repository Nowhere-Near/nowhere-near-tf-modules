data "aws_iam_role" "iam_role" {
  count = var.is_existing_iam_role ? 1 : 0
  name  = var.iam_role_name
}