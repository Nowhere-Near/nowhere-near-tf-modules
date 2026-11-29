output "iam_role_arn" {
  description = "The ARN of the IAM role"
  value       = local.iam_role_arn
}

output "iam_role_id" {
  description = "The ID of the IAM role"
  value       = local.iam_role_id
}

output "iam_policy_arns" {
  description = "The ARNs of the IAM policies attached to the role"
  value       = local.iam_policy_arns
}

output "iam_policy_attachment_count" {
  description = "The count of policy attachments for the IAM role"
  value       = local.iam_policy_attachment_count
}

output "iam_role_creation_date" {
  description = "The creation date of the IAM role"
  value       = local.iam_role_creation_date
}