# Single source of truth for refs
locals {
  bucket_id   = var.is_existing_bucket ? data.aws_s3_bucket.bucket[0].id : aws_s3_bucket.bucket[0].id
  bucket_name = var.is_existing_bucket ? data.aws_s3_bucket.bucket[0].bucket : aws_s3_bucket.bucket[0].bucket
  bucket_arn  = var.is_existing_bucket ? data.aws_s3_bucket.bucket[0].arn : aws_s3_bucket.bucket[0].arn
}