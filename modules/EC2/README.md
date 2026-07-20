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
| [aws_eip_association.my_eip_association](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/eip_association) | resource |
| [aws_instance.ec2_instance](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/instance) | resource |
| [aws_ami.found_ami](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/ami) | data source |
| [aws_eip.ec2_instance_eip](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/eip) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_ec2_name"></a> [ec2\_name](#input\_ec2\_name) | Prefix for naming EC2. | `string` | n/a | yes |
| <a name="input_iam_instance_profile"></a> [iam\_instance\_profile](#input\_iam\_instance\_profile) | IAM instance profile to associate with the EC2 instance. | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Tags to apply to the EC2 instance. | `map(string)` | n/a | yes |
| <a name="input_vpc_security_group_ids"></a> [vpc\_security\_group\_ids](#input\_vpc\_security\_group\_ids) | List of security group IDs to associate with the EC2 instance. | `set(string)` | n/a | yes |
| <a name="input_vpc_subnet_id"></a> [vpc\_subnet\_id](#input\_vpc\_subnet\_id) | The ID of the VPC subnet to launch the EC2 instance in. | `string` | n/a | yes |
| <a name="input_ami_filters"></a> [ami\_filters](#input\_ami\_filters) | Filters to apply when searching for AMIs. | `map(list(string))` | `{}` | no |
| <a name="input_ami_owners"></a> [ami\_owners](#input\_ami\_owners) | List of AWS account IDs that own the AMIs to search for. | `list(string)` | <pre>[<br>  "amazon"<br>]</pre> | no |
| <a name="input_ebs_optimized"></a> [ebs\_optimized](#input\_ebs\_optimized) | Whether to enable EBS optimization for the instance. | `bool` | `false` | no |
| <a name="input_instance_type"></a> [instance\_type](#input\_instance\_type) | The type of instance to launch. | `string` | `"t2.micro"` | no |
| <a name="input_isEIP"></a> [isEIP](#input\_isEIP) | Flag to indicate if an Elastic IP should be associated with the EC2 instance | `bool` | `false` | no |
| <a name="input_public_eip"></a> [public\_eip](#input\_public\_eip) | Public Elastic IP to associate with the EC2 instance. | `string` | `""` | no |
| <a name="input_root_volume_size"></a> [root\_volume\_size](#input\_root\_volume\_size) | Size of the root EBS volume in GB. | `number` | `8` | no |
| <a name="input_user_data_base64"></a> [user\_data\_base64](#input\_user\_data\_base64) | Base64 encoded user data script to run on instance launch. | `string` | `""` | no |
| <a name="input_volume_type"></a> [volume\_type](#input\_volume\_type) | The type of EBS volume to use for the root device. | `string` | `"gp3"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_ami-id"></a> [ami-id](#output\_ami-id) | value of the AMI ID used for the EC2 instance |
| <a name="output_ec2-arn"></a> [ec2-arn](#output\_ec2-arn) | value of the EC2 instance ARN |
| <a name="output_ec2-id"></a> [ec2-id](#output\_ec2-id) | value of the EC2 instance ID |
