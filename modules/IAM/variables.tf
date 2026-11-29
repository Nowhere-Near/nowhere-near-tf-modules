variable "iam_role_name" {
  description = "The name of the IAM role to create"
  type        = string
}

variable "iam_assume_role_policy" {
  description = "The assume role policy for the IAM role, passed in as JSON string)"
  type        = string
}

variable "iam_role_description" {
  description = "The description of the IAM role to create"
  type        = string
  default     = null
}

variable "iam_max_session_duration" {
  description = "The maximum session duration (in seconds) for the IAM role"
  type        = number
  default     = 3600
}

variable "iam_permissions_boundary" {
  description = "The ARN of the policy that is used to set the permissions boundary for the IAM role"
  type        = string
  default     = null
}

variable "iam_role_policies" {
  description = "A map of policies for the IAM role, passed in as JSON strings"
  type        = map(string)
  default     = null
}

variable "managed_policy_arns" {
  description = "A list of ARNs of the managed policies to attach to the IAM role"
  type        = list(string)
  default     = []
}

variable "iam_tags" {
  description = "A map of tags to assign to the IAM role"
  type        = map(string)
  default     = {}
}


# =========================================================================================================
# Boolean variables that act as flags to determine the creation of the IAM role and its policies
# =========================================================================================================

variable "is_iam_force_detach_policies" {
  description = "Force detachment of any policies the IAM role has before destroying the role"
  type        = bool
  default     = false
}

variable "is_existing_iam_role" {
  description = "Use an existing IAM role instead of creating a new one"
  type        = bool
  default     = false
}