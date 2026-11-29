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
| [aws_s3_bucket.bucket](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket) | resource |
| [aws_s3_bucket_cors_configuration.cors_config](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_cors_configuration) | resource |
| [aws_s3_bucket_policy.bucket_policy](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_policy) | resource |
| [aws_s3_bucket_versioning.bucket_versioning](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_versioning) | resource |
| [aws_s3_bucket_website_configuration.s3_website](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_website_configuration) | resource |
| [aws_s3_bucket.bucket](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/s3_bucket) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_bucket_name"></a> [bucket\_name](#input\_bucket\_name) | A unique name for Jenkins | `string` | n/a | yes |
| <a name="input_s3_tags"></a> [s3\_tags](#input\_s3\_tags) | Tags for the S3 bucket | `map(string)` | n/a | yes |
| <a name="input_bucket_policy"></a> [bucket\_policy](#input\_bucket\_policy) | The policy for the S3 bucket | `string` | `null` | no |
| <a name="input_cors_allowed_headers"></a> [cors\_allowed\_headers](#input\_cors\_allowed\_headers) | Allowed headers for the S3 bucket | `set(string)` | <pre>[<br>  "*"<br>]</pre> | no |
| <a name="input_cors_allowed_methods"></a> [cors\_allowed\_methods](#input\_cors\_allowed\_methods) | Allowed methods for the S3 bucket | `set(string)` | <pre>[<br>  "GET",<br>  "PUT",<br>  "POST",<br>  "DELETE"<br>]</pre> | no |
| <a name="input_cors_allowed_origins"></a> [cors\_allowed\_origins](#input\_cors\_allowed\_origins) | Allowed origins for the S3 bucket | `set(string)` | <pre>[<br>  "*"<br>]</pre> | no |
| <a name="input_cors_max_age_seconds"></a> [cors\_max\_age\_seconds](#input\_cors\_max\_age\_seconds) | The maximum age for the S3 bucket | `number` | `2000` | no |
| <a name="input_is_cors"></a> [is\_cors](#input\_is\_cors) | Enable CORS for the S3 bucket | `bool` | `false` | no |
| <a name="input_is_existing_bucket"></a> [is\_existing\_bucket](#input\_is\_existing\_bucket) | Use an existing S3 bucket | `bool` | `false` | no |
| <a name="input_is_policy"></a> [is\_policy](#input\_is\_policy) | Create a policy for the S3 bucket | `bool` | `false` | no |
| <a name="input_is_public"></a> [is\_public](#input\_is\_public) | Make the S3 bucket public | `bool` | `false` | no |
| <a name="input_is_versioning"></a> [is\_versioning](#input\_is\_versioning) | Enable versioning for the S3 bucket | `bool` | `false` | no |
| <a name="input_is_website"></a> [is\_website](#input\_is\_website) | Enable website hosting for the S3 bucket | `bool` | `false` | no |
| <a name="input_region"></a> [region](#input\_region) | AWS region | `string` | `"af-south-1"` | no |
| <a name="input_s3_bucket_policy_actions"></a> [s3\_bucket\_policy\_actions](#input\_s3\_bucket\_policy\_actions) | Actions for the S3 bucket policy | `set(string)` | <pre>[<br>  "s3:GetObject",<br>  "s3:PutObject"<br>]</pre> | no |
| <a name="input_s3_policy_principal_type"></a> [s3\_policy\_principal\_type](#input\_s3\_policy\_principal\_type) | The principal type for the S3 bucket policy | `string` | `"AWS"` | no |
| <a name="input_s3_versioning_value"></a> [s3\_versioning\_value](#input\_s3\_versioning\_value) | The versioning status of the S3 bucket | `string` | `"Enabled"` | no |
| <a name="input_web_error_document"></a> [web\_error\_document](#input\_web\_error\_document) | The error document for the S3 bucket | `string` | `"error.html"` | no |
| <a name="input_web_index_document"></a> [web\_index\_document](#input\_web\_index\_document) | The index document for the S3 bucket | `string` | `"index.html"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_bucket_arn"></a> [bucket\_arn](#output\_bucket\_arn) | value of the S3 bucket ARN |
| <a name="output_bucket_name"></a> [bucket\_name](#output\_bucket\_name) | value of the S3 bucket name |
| <a name="output_bucket_regional_domain_name"></a> [bucket\_regional\_domain\_name](#output\_bucket\_regional\_domain\_name) | value of the S3 bucket regional domain name |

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
| [aws_s3_bucket.bucket](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket) | resource |
| [aws_s3_bucket_cors_configuration.cors_config](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_cors_configuration) | resource |
| [aws_s3_bucket_lifecycle_configuration.lifecycle_config](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_lifecycle_configuration) | resource |
| [aws_s3_bucket_logging.access_logging](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_logging) | resource |
| [aws_s3_bucket_ownership_controls.ownership_controls](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_ownership_controls) | resource |
| [aws_s3_bucket_policy.bucket_policy](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_policy) | resource |
| [aws_s3_bucket_public_access_block.public_access_block](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_public_access_block) | resource |
| [aws_s3_bucket_server_side_encryption_configuration.server_side_encryption](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_server_side_encryption_configuration) | resource |
| [aws_s3_bucket_versioning.bucket_versioning](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_versioning) | resource |
| [aws_s3_bucket_website_configuration.s3_website](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_website_configuration) | resource |
| [aws_s3_bucket.bucket](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/s3_bucket) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_bucket_name"></a> [bucket\_name](#input\_bucket\_name) | A unique name for Jenkins | `string` | n/a | yes |
| <a name="input_s3_tags"></a> [s3\_tags](#input\_s3\_tags) | Tags for the S3 bucket | `map(string)` | n/a | yes |
| <a name="input_bucket_namespace"></a> [bucket\_namespace](#input\_bucket\_namespace) | Namespace for the S3 bucket | `string` | `null` | no |
| <a name="input_bucket_policy"></a> [bucket\_policy](#input\_bucket\_policy) | The policy for the S3 bucket | `string` | `null` | no |
| <a name="input_bucket_prefix"></a> [bucket\_prefix](#input\_bucket\_prefix) | Prefix for the S3 bucket name | `string` | `null` | no |
| <a name="input_cors_allowed_headers"></a> [cors\_allowed\_headers](#input\_cors\_allowed\_headers) | Allowed headers for the S3 bucket | `set(string)` | <pre>[<br/>  "*"<br/>]</pre> | no |
| <a name="input_cors_allowed_methods"></a> [cors\_allowed\_methods](#input\_cors\_allowed\_methods) | Allowed methods for the S3 bucket | `set(string)` | <pre>[<br/>  "GET",<br/>  "PUT",<br/>  "POST",<br/>  "DELETE"<br/>]</pre> | no |
| <a name="input_cors_allowed_origins"></a> [cors\_allowed\_origins](#input\_cors\_allowed\_origins) | Allowed origins for the S3 bucket | `set(string)` | <pre>[<br/>  "*"<br/>]</pre> | no |
| <a name="input_cors_expose_headers"></a> [cors\_expose\_headers](#input\_cors\_expose\_headers) | Exposed headers for the S3 bucket | `set(string)` | <pre>[<br/>  "ETag"<br/>]</pre> | no |
| <a name="input_cors_max_age_seconds"></a> [cors\_max\_age\_seconds](#input\_cors\_max\_age\_seconds) | The maximum age for the S3 bucket | `number` | `2000` | no |
| <a name="input_cors_rules"></a> [cors\_rules](#input\_cors\_rules) | CORS rules for the S3 bucket | <pre>list(object({<br/>    allowed_headers = optional(list(string))<br/>    allowed_methods = list(string)<br/>    allowed_origins = list(string)<br/>    expose_headers  = optional(list(string))<br/>    max_age_seconds = optional(number)<br/>  }))</pre> | `[]` | no |
| <a name="input_is_block_public_acls"></a> [is\_block\_public\_acls](#input\_is\_block\_public\_acls) | Block public ACLs for the S3 bucket | `bool` | `true` | no |
| <a name="input_is_block_public_policy"></a> [is\_block\_public\_policy](#input\_is\_block\_public\_policy) | Block public policies for the S3 bucket | `bool` | `true` | no |
| <a name="input_is_cors"></a> [is\_cors](#input\_is\_cors) | Enable CORS for the S3 bucket | `bool` | `false` | no |
| <a name="input_is_enable_access_logging"></a> [is\_enable\_access\_logging](#input\_is\_enable\_access\_logging) | Enable access logging for the S3 bucket | `bool` | `false` | no |
| <a name="input_is_enable_public_access_block"></a> [is\_enable\_public\_access\_block](#input\_is\_enable\_public\_access\_block) | Enable public access block for the S3 bucket | `bool` | `true` | no |
| <a name="input_is_enable_sse"></a> [is\_enable\_sse](#input\_is\_enable\_sse) | Enable server-side encryption for the S3 bucket | `bool` | `true` | no |
| <a name="input_is_existing_bucket"></a> [is\_existing\_bucket](#input\_is\_existing\_bucket) | Use an existing S3 bucket | `bool` | `false` | no |
| <a name="input_is_force_destroy"></a> [is\_force\_destroy](#input\_is\_force\_destroy) | Force destroy the S3 bucket, even if it contains objects | `bool` | `false` | no |
| <a name="input_is_ignore_public_acls"></a> [is\_ignore\_public\_acls](#input\_is\_ignore\_public\_acls) | Ignore public ACLs for the S3 bucket | `bool` | `true` | no |
| <a name="input_is_object_lock_enabled"></a> [is\_object\_lock\_enabled](#input\_is\_object\_lock\_enabled) | Enable object lock for the S3 bucket | `bool` | `false` | no |
| <a name="input_is_policy"></a> [is\_policy](#input\_is\_policy) | Create a policy for the S3 bucket | `bool` | `false` | no |
| <a name="input_is_public"></a> [is\_public](#input\_is\_public) | Make the S3 bucket public | `bool` | `false` | no |
| <a name="input_is_restrict_public_buckets"></a> [is\_restrict\_public\_buckets](#input\_is\_restrict\_public\_buckets) | Restrict public buckets for the S3 bucket | `bool` | `true` | no |
| <a name="input_is_set_object_ownership"></a> [is\_set\_object\_ownership](#input\_is\_set\_object\_ownership) | Set object ownership for the S3 bucket | `bool` | `true` | no |
| <a name="input_is_versioning"></a> [is\_versioning](#input\_is\_versioning) | Enable versioning for the S3 bucket | `bool` | `false` | no |
| <a name="input_is_website"></a> [is\_website](#input\_is\_website) | Enable website hosting for the S3 bucket | `bool` | `false` | no |
| <a name="input_kms_key_id"></a> [kms\_key\_id](#input\_kms\_key\_id) | KMS key ID for server-side encryption (if using aws:kms) | `string` | `null` | no |
| <a name="input_lifecycle_rules"></a> [lifecycle\_rules](#input\_lifecycle\_rules) | List of lifecycle rules for the S3 bucket | <pre>list(object({<br/>    id                                = string<br/>    status                            = string<br/>    filter                            = optional(object({ prefix = optional(string), tags = optional(map(string)) }))<br/>    transition                        = optional(object({ days = optional(number), storage_class = optional(string) }))<br/>    expiration                        = optional(object({ days = optional(number) }))<br/>    noncurrent_version_expiration     = optional(object({ noncurrent_days = optional(number) }))<br/>    abort_incomplete_multipart_upload = optional(object({ days_after_initiation = optional(number) }))<br/>  }))</pre> | `[]` | no |
| <a name="input_logging_target_bucket"></a> [logging\_target\_bucket](#input\_logging\_target\_bucket) | Target bucket for access logs | `string` | `null` | no |
| <a name="input_logging_target_prefix"></a> [logging\_target\_prefix](#input\_logging\_target\_prefix) | Prefix for the access log files in the target bucket | `string` | `null` | no |
| <a name="input_object_ownership"></a> [object\_ownership](#input\_object\_ownership) | n/a | `string` | `"BucketOwnerEnforced"` | no |
| <a name="input_region"></a> [region](#input\_region) | AWS region | `string` | `"af-south-1"` | no |
| <a name="input_s3_bucket_policy"></a> [s3\_bucket\_policy](#input\_s3\_bucket\_policy) | The policy for the S3 bucket | `string` | `null` | no |
| <a name="input_s3_bucket_policy_actions"></a> [s3\_bucket\_policy\_actions](#input\_s3\_bucket\_policy\_actions) | Actions for the S3 bucket policy | `set(string)` | <pre>[<br/>  "s3:GetObject",<br/>  "s3:PutObject"<br/>]</pre> | no |
| <a name="input_s3_policy_principal_type"></a> [s3\_policy\_principal\_type](#input\_s3\_policy\_principal\_type) | The principal type for the S3 bucket policy | `string` | `"AWS"` | no |
| <a name="input_s3_versioning_value"></a> [s3\_versioning\_value](#input\_s3\_versioning\_value) | n/a | `string` | `"Enabled"` | no |
| <a name="input_sse_algorithm"></a> [sse\_algorithm](#input\_sse\_algorithm) | The server-side encryption algorithm for the S3 bucket | `string` | `"AES256"` | no |
| <a name="input_sse_bucket_key_enabled"></a> [sse\_bucket\_key\_enabled](#input\_sse\_bucket\_key\_enabled) | Enable bucket key for server-side encryption | `bool` | `true` | no |
| <a name="input_web_error_document"></a> [web\_error\_document](#input\_web\_error\_document) | The error document for the S3 bucket | `string` | `"error.html"` | no |
| <a name="input_web_index_document"></a> [web\_index\_document](#input\_web\_index\_document) | The index document for the S3 bucket | `string` | `"index.html"` | no |
| <a name="input_web_routing_rules"></a> [web\_routing\_rules](#input\_web\_routing\_rules) | Website routing rules for the S3 bucket | <pre>list(object({<br/>    condition = optional(object({ key_prefix_equals = optional(string) }))<br/>    redirect = object({<br/>      replace_key_prefix_with = optional(string)<br/>      host_name               = optional(string)<br/>      protocol                = optional(string)<br/>      http_redirect_code      = optional(string)<br/>    })<br/>  }))</pre> | `[]` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_bucket_arn"></a> [bucket\_arn](#output\_bucket\_arn) | value of the S3 bucket ARN |
| <a name="output_bucket_name"></a> [bucket\_name](#output\_bucket\_name) | value of the S3 bucket name |
| <a name="output_bucket_regional_domain_name"></a> [bucket\_regional\_domain\_name](#output\_bucket\_regional\_domain\_name) | value of the S3 bucket regional domain name |
<!-- END_TF_DOCS -->