locals {
  mount_target_ids       = [for mt in aws_efs_mount_target.efs_mount_target : mt.id]
  mount_target_dns_names = [for mt in aws_efs_mount_target.efs_mount_target : mt.dns_name]
}