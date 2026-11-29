output "efs_name" {
  description = "value of the EFS name"
  value       = aws_efs_file_system.efs.id
}

output "efs_arn" {
  description = "value of the EFS ARN"
  value       = aws_efs_file_system.efs.arn
}

output "efs_id" {
  description = "value of the EFS ID"
  value       = aws_efs_file_system.efs.id
}

output "efs_mount_target_ids" {
  description = "value of the EFS mount target IDs"
  value       = local.mount_target_ids
}

output "efs_mount_target_dns_names" {
  description = "value of the EFS mount target DNS names"
  value       = local.mount_target_dns_names
}

output "efs_ap_id" {
  description = "value of the EFS access point ID"
  value       = aws_efs_access_point.efs_access_point.id
}
