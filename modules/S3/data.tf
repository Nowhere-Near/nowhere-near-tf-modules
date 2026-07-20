data "aws_s3_bucket" "bucket" {
  count  = var.is_existing_bucket ? 1 : 0
  bucket = var.bucket_name
}