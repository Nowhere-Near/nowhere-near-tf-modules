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
| [aws_iam_policy.iam_role_policy](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_policy) | resource |
| [aws_iam_role.iam_role](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role) | resource |
| [aws_iam_role_policy_attachment.iam_role_policy_attachment](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_iam_role_policy_attachment.managed_policy_attachment](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_iam_role.iam_role](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_role) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_iam_assume_role_policy"></a> [iam\_assume\_role\_policy](#input\_iam\_assume\_role\_policy) | The assume role policy for the IAM role, passed in as JSON string) | `string` | n/a | yes |
| <a name="input_iam_role_name"></a> [iam\_role\_name](#input\_iam\_role\_name) | The name of the IAM role to create | `string` | n/a | yes |
| <a name="input_iam_max_session_duration"></a> [iam\_max\_session\_duration](#input\_iam\_max\_session\_duration) | The maximum session duration (in seconds) for the IAM role | `number` | `3600` | no |
| <a name="input_iam_permissions_boundary"></a> [iam\_permissions\_boundary](#input\_iam\_permissions\_boundary) | The ARN of the policy that is used to set the permissions boundary for the IAM role | `string` | `null` | no |
| <a name="input_iam_role_description"></a> [iam\_role\_description](#input\_iam\_role\_description) | The description of the IAM role to create | `string` | `null` | no |
| <a name="input_iam_role_policies"></a> [iam\_role\_policies](#input\_iam\_role\_policies) | A map of policies for the IAM role, passed in as JSON strings | `map(string)` | `null` | no |
| <a name="input_iam_tags"></a> [iam\_tags](#input\_iam\_tags) | A map of tags to assign to the IAM role | `map(string)` | `{}` | no |
| <a name="input_is_existing_iam_role"></a> [is\_existing\_iam\_role](#input\_is\_existing\_iam\_role) | Use an existing IAM role instead of creating a new one | `bool` | `false` | no |
| <a name="input_is_iam_force_detach_policies"></a> [is\_iam\_force\_detach\_policies](#input\_is\_iam\_force\_detach\_policies) | Force detachment of any policies the IAM role has before destroying the role | `bool` | `false` | no |
| <a name="input_managed_policy_arns"></a> [managed\_policy\_arns](#input\_managed\_policy\_arns) | A list of ARNs of the managed policies to attach to the IAM role | `list(string)` | `[]` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_iam_policy_arns"></a> [iam\_policy\_arns](#output\_iam\_policy\_arns) | The ARNs of the IAM policies attached to the role |
| <a name="output_iam_policy_attachment_count"></a> [iam\_policy\_attachment\_count](#output\_iam\_policy\_attachment\_count) | The count of policy attachments for the IAM role |
| <a name="output_iam_role_arn"></a> [iam\_role\_arn](#output\_iam\_role\_arn) | The ARN of the IAM role |
| <a name="output_iam_role_creation_date"></a> [iam\_role\_creation\_date](#output\_iam\_role\_creation\_date) | The creation date of the IAM role |
| <a name="output_iam_role_id"></a> [iam\_role\_id](#output\_iam\_role\_id) | The ID of the IAM role |
<!-- END_TF_DOCS -->