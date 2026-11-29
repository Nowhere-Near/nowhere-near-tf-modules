## Requirements

No requirements.

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | n/a |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [aws_efs_access_point.efs_access_point](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/efs_access_point) | resource |
| [aws_efs_file_system.efs](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/efs_file_system) | resource |
| [aws_efs_file_system_policy.policy](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/efs_file_system_policy) | resource |
| [aws_efs_mount_target.efs_mount](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/efs_mount_target) | resource |
| [aws_iam_policy_document.policy](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_availability_zone_name"></a> [availability\_zone\_name](#input\_availability\_zone\_name) | The name of the availability zone | `string` | n/a | yes |
| <a name="input_efs_creation_token"></a> [efs\_creation\_token](#input\_efs\_creation\_token) | A unique name for the EBS volume | `string` | n/a | yes |
| <a name="input_efs_policy"></a> [efs\_policy](#input\_efs\_policy) | The policy for the EFS file system | `string` | n/a | yes |
| <a name="input_efs_tags"></a> [efs\_tags](#input\_efs\_tags) | Tags for the EBS volume | `map(string)` | n/a | yes |
| <a name="input_security_group_id"></a> [security\_group\_id](#input\_security\_group\_id) | The ID of the security group to add the EBS volume to | `string` | n/a | yes |
| <a name="input_subnet_ids"></a> [subnet\_ids](#input\_subnet\_ids) | The ID of the subnet to add the EBS volume to | `set(string)` | n/a | yes |
| <a name="input_vpc_id"></a> [vpc\_id](#input\_vpc\_id) | The ID of the VPC endpoint to add the EFS volume to | `string` | n/a | yes |
| <a name="input_efs_performance_mode"></a> [efs\_performance\_mode](#input\_efs\_performance\_mode) | The performance mode of the EFS file system | `string` | `"generalPurpose"` | no |
| <a name="input_pvt_dns"></a> [pvt\_dns](#input\_pvt\_dns) | Enable private DNS for the VPC endpoint | `bool` | `true` | no |
| <a name="input_region"></a> [region](#input\_region) | AWS region | `string` | `"af-south-1"` | no |

## Outputs

No outputs.

<!-- BEGIN_TF_DOCS -->
## Requirements

No requirements.

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | n/a |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [aws_efs_access_point.efs_access_point](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/efs_access_point) | resource |
| [aws_efs_backup_policy.policy](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/efs_backup_policy) | resource |
| [aws_efs_file_system.efs](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/efs_file_system) | resource |
| [aws_efs_file_system_policy.policy](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/efs_file_system_policy) | resource |
| [aws_efs_mount_target.efs_mount](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/efs_mount_target) | resource |
| [aws_efs_replication_configuration.efs_replication](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/efs_replication_configuration) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_availability_zone_name"></a> [availability\_zone\_name](#input\_availability\_zone\_name) | The name of the availability zone | `string` | n/a | yes |
| <a name="input_efs_creation_token"></a> [efs\_creation\_token](#input\_efs\_creation\_token) | A unique name for the EFS file system | `string` | n/a | yes |
| <a name="input_efs_kms_key_id"></a> [efs\_kms\_key\_id](#input\_efs\_kms\_key\_id) | The KMS key ID for the EFS file system | `string` | n/a | yes |
| <a name="input_efs_policy"></a> [efs\_policy](#input\_efs\_policy) | The policy for the EFS file system | `string` | n/a | yes |
| <a name="input_efs_tags"></a> [efs\_tags](#input\_efs\_tags) | Tags for the EBS volume | `map(string)` | n/a | yes |
| <a name="input_security_group_ids"></a> [security\_group\_ids](#input\_security\_group\_ids) | The ID of the security group to add the EFS file system | `set(string)` | n/a | yes |
| <a name="input_subnet_ids"></a> [subnet\_ids](#input\_subnet\_ids) | The ID of the subnet to add the EBS volume to | `set(string)` | n/a | yes |
| <a name="input_vpc_id"></a> [vpc\_id](#input\_vpc\_id) | The ID of the VPC endpoint to add the EFS volume to | `string` | n/a | yes |
| <a name="input_backup_policy_status"></a> [backup\_policy\_status](#input\_backup\_policy\_status) | Status of the backup policy for the EFS file system | `string` | `"ENABLED"` | no |
| <a name="input_efs_lifecycle_policy"></a> [efs\_lifecycle\_policy](#input\_efs\_lifecycle\_policy) | The lifecycle policy for the EFS file system | <pre>object({<br/>    transition_to_archive               = optional(string)<br/>    transition_to_ia                    = optional(string)<br/>    transition_to_primary_storage_class = optional(string)<br/>  })</pre> | `null` | no |
| <a name="input_efs_performance_mode"></a> [efs\_performance\_mode](#input\_efs\_performance\_mode) | The performance mode of the EFS file system | `string` | `"generalPurpose"` | no |
| <a name="input_efs_replication_destination_configuration"></a> [efs\_replication\_destination\_configuration](#input\_efs\_replication\_destination\_configuration) | The destination configuration for EFS replication | <pre>object({<br/>    availability_zone_name = optional(string)<br/>    file_system_id         = optional(string)<br/>    kms_key_id             = optional(string)<br/>    region                 = optional(string)<br/>  })</pre> | `null` | no |
| <a name="input_is_efs_backup_enabled"></a> [is\_efs\_backup\_enabled](#input\_is\_efs\_backup\_enabled) | Flag to indicate if EFS backup is enabled | `bool` | `false` | no |
| <a name="input_is_efs_replication"></a> [is\_efs\_replication](#input\_is\_efs\_replication) | Flag to indicate if EFS replication is enabled | `bool` | `false` | no |
| <a name="input_region"></a> [region](#input\_region) | AWS region | `string` | `"af-south-1"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_efs_ap_id"></a> [efs\_ap\_id](#output\_efs\_ap\_id) | value of the EFS access point ID |
| <a name="output_efs_arn"></a> [efs\_arn](#output\_efs\_arn) | value of the EFS ARN |
| <a name="output_efs_id"></a> [efs\_id](#output\_efs\_id) | value of the EFS ID |
| <a name="output_efs_mount_target_dns_names"></a> [efs\_mount\_target\_dns\_names](#output\_efs\_mount\_target\_dns\_names) | value of the EFS mount target DNS names |
| <a name="output_efs_mount_target_ids"></a> [efs\_mount\_target\_ids](#output\_efs\_mount\_target\_ids) | value of the EFS mount target IDs |
| <a name="output_efs_name"></a> [efs\_name](#output\_efs\_name) | value of the EFS name |
<!-- END_TF_DOCS -->