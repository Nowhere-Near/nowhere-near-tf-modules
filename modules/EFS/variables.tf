variable "region" {
  description = "AWS region"
  default     = "af-south-1"
}

variable "efs_tags" {
  description = "Tags for the EBS volume"
  type        = map(string)
}

variable "efs_creation_token" {
  description = "A unique name for the EFS file system"
  type        = string
}

variable "efs_kms_key_id" {
  description = "The KMS key ID for the EFS file system"
  type        = string
}


variable "security_group_ids" {
  description = "The ID of the security group to add the EFS file system"
  type        = set(string)
}

variable "subnet_ids" {
  description = "The ID of the subnet to add the EBS volume to"
  type        = set(string)
}

variable "availability_zone_name" {
  description = "The name of the availability zone"
  type        = string
}

variable "efs_policy" {
  description = "The policy for the EFS file system"
  type        = string

}

variable "vpc_id" {
  description = "The ID of the VPC endpoint to add the EFS volume to"
  type        = string
}

variable "efs_performance_mode" {
  description = "The performance mode of the EFS file system"
  type        = string
  default     = "generalPurpose"

}

variable "backup_policy_status" {
  description = "Status of the backup policy for the EFS file system"
  type        = string
  default     = "ENABLED"
}

variable "efs_replication_destination_configuration" {
  description = "The destination configuration for EFS replication"
  type = object({
    availability_zone_name = optional(string)
    file_system_id         = optional(string)
    kms_key_id             = optional(string)
    region                 = optional(string)
  })

  default = null
}

variable "efs_lifecycle_policy" {
  description = "The lifecycle policy for the EFS file system"
  type = object({
    transition_to_archive               = optional(string)
    transition_to_ia                    = optional(string)
    transition_to_primary_storage_class = optional(string)
  })

  default = null

  validation {
    condition = var.efs_lifecycle_policy == null || (
      (var.efs_lifecycle_policy.transition_to_archive == null || contains(["AFTER_1_DAY", "AFTER_7_DAYS", "AFTER_14_DAYS", "AFTER_30_DAYS", "AFTER_60_DAYS", "AFTER_90_DAYS", "AFTER_180_DAYS", "AFTER_270_DAYS", "AFTER_365_DAYS"], var.efs_lifecycle_policy.transition_to_archive)) &&
      (var.efs_lifecycle_policy.transition_to_ia == null || contains(["AFTER_1_DAY", "AFTER_7_DAYS", "AFTER_14_DAYS", "AFTER_30_DAYS", "AFTER_60_DAYS", "AFTER_90_DAYS", "AFTER_180_DAYS", "AFTER_270_DAYS", "AFTER_365_DAYS"], var.efs_lifecycle_policy.transition_to_ia)) &&
      (var.efs_lifecycle_policy.transition_to_primary_storage_class == null || contains(["AFTER_1_ACCESS"], var.efs_lifecycle_policy.transition_to_primary_storage_class))
    )
    error_message = "Invalid lifecycle policy configuration. lookup terraform registry for valid values for transition_to_archive, transition_to_ia, and transition_to_primary_storage_class."

  }
}


# =========================================================================================================
# Boolean flags to enable/disable EFS features
# =========================================================================================================

variable "is_efs_backup_enabled" {
  description = "Flag to indicate if EFS backup is enabled"
  type        = bool
  default     = false

}

variable "is_efs_replication" {
  description = "Flag to indicate if EFS replication is enabled"
  type        = bool
  default     = false
}