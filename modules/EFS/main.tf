resource "aws_efs_file_system" "efs" {
  creation_token   = var.efs_creation_token
  performance_mode = var.efs_performance_mode
  encrypted        = true
  kms_key_id       = var.efs_kms_key_id

  dynamic "lifecycle_policy" {
    for_each = var.efs_lifecycle_policy != null ? [1] : []
    content {
      transition_to_ia                    = var.efs_lifecycle_policy.transition_to_ia
      transition_to_primary_storage_class = var.efs_lifecycle_policy.transition_to_primary_storage_class
      transition_to_archive               = var.efs_lifecycle_policy.transition_to_archive
    }
  }

  tags = var.efs_tags
}

resource "aws_efs_mount_target" "efs_mount" {
  for_each        = var.subnet_ids
  file_system_id  = aws_efs_file_system.efs.id
  subnet_id       = each.value
  security_groups = var.security_group_ids

}

resource "aws_efs_access_point" "efs_access_point" {
  file_system_id = aws_efs_file_system.efs.id
  tags           = var.efs_tags
}

resource "aws_efs_file_system_policy" "policy" {
  file_system_id = aws_efs_file_system.efs.id
  policy         = var.efs_policy # pass in the policy as a string
}

resource "aws_efs_backup_policy" "policy" {
  count          = var.is_efs_backup_enabled ? 1 : 0
  file_system_id = aws_efs_file_system.efs.id
  backup_policy {
    status = var.backup_policy_status
  }

}

resource "aws_efs_replication_configuration" "efs_replication" {
  count                 = var.is_efs_replication ? 1 : 0
  source_file_system_id = aws_efs_file_system.efs.id

  destination {
    availability_zone_name = var.efs_replication_destination_configuration.availability_zone_name
    file_system_id         = var.efs_replication_destination_configuration.file_system_id
    kms_key_id             = var.efs_replication_destination_configuration.kms_key_id
    region                 = var.efs_replication_destination_configuration.region
  }

}