resource "aws_s3_bucket" "bucket" {
  count               = var.is_existing_bucket ? 0 : 1
  bucket              = var.bucket_name
  force_destroy       = var.is_force_destroy
  bucket_namespace    = var.bucket_namespace
  bucket_prefix       = var.bucket_prefix
  object_lock_enabled = var.is_object_lock_enabled
  tags                = var.s3_tags
}

resource "aws_s3_bucket_policy" "bucket_policy" {
  count  = var.is_policy ? 1 : 0
  bucket = local.bucket_id
  policy = var.s3_bucket_policy
}

resource "aws_s3_bucket_ownership_controls" "ownership_controls" {
  count  = var.is_set_object_ownership ? 1 : 0
  bucket = local.bucket_id
  rule {
    object_ownership = var.object_ownership # "BucketOwnerEnforced" (default), "BucketOwnerPreferred", "ObjectWriter"
  }

}


resource "aws_s3_bucket_public_access_block" "public_access_block" {
  count  = var.is_enable_public_access_block ? 1 : 0
  bucket = local.bucket_id

  block_public_acls       = var.is_block_public_acls
  block_public_policy     = var.is_block_public_policy
  ignore_public_acls      = var.is_ignore_public_acls
  restrict_public_buckets = var.is_restrict_public_buckets

}

resource "aws_s3_bucket_server_side_encryption_configuration" "server_side_encryption" {
  count  = var.is_enable_sse ? 1 : 0
  bucket = local.bucket_id
  rule {
    bucket_key_enabled = var.sse_bucket_key_enabled
    apply_server_side_encryption_by_default {
      sse_algorithm     = var.sse_algorithm # "AES256" or "aws:kms"
      kms_master_key_id = var.sse_algorithm == "aws:kms" ? var.kms_key_id : null
    }
  }
}

resource "aws_s3_bucket_versioning" "bucket_versioning" {
  count  = var.is_versioning ? 1 : 0
  bucket = local.bucket_id
  versioning_configuration { status = var.s3_versioning_value } # "Enabled" or "Suspended"
}

resource "aws_s3_bucket_lifecycle_configuration" "lifecycle_config" {
  count  = length(var.lifecycle_rules) > 0 ? 1 : 0
  bucket = local.bucket_id

}

resource "aws_s3_bucket_cors_configuration" "cors_config" {
  count  = var.is_cors || length(var.cors_rules) > 0 ? 1 : 0
  bucket = local.bucket_id

  dynamic "cors_rule" {
    for_each = length(var.cors_rules) > 0 ? var.cors_rules : [
      {
        allowed_headers = var.cors_allowed_headers
        allowed_methods = var.cors_allowed_methods
        allowed_origins = var.cors_allowed_origins
        expose_headers  = var.cors_expose_headers
        max_age_seconds = var.cors_max_age_seconds
      }
    ]
    content {
      allowed_headers = try(cors_rule.value.allowed_headers, null)
      allowed_methods = cors_rule.value.allowed_methods
      allowed_origins = cors_rule.value.allowed_origins
      expose_headers  = try(cors_rule.value.expose_headers, null)
      max_age_seconds = try(cors_rule.value.max_age_seconds, null)
    }
  }
}


resource "aws_s3_bucket_website_configuration" "s3_website" {
  count  = var.is_website ? 1 : 0
  bucket = local.bucket_id

  index_document { suffix = var.web_index_document }

  dynamic "error_document" {
    for_each = var.web_error_document != "" ? [1] : []
    content { key = var.web_error_document }
  }

  dynamic "routing_rule" {
    for_each = var.web_routing_rules
    content {
      condition { key_prefix_equals = try(routing_rule.value.condition.key_prefix_equals, null) }
      redirect {
        replace_key_prefix_with = try(routing_rule.value.redirect.replace_key_prefix_with, null)
        host_name               = try(routing_rule.value.redirect.host_name, null)
        protocol                = try(routing_rule.value.redirect.protocol, null)
        http_redirect_code      = try(routing_rule.value.redirect.http_redirect_code, null)
      }
    }
  }
}


resource "aws_s3_bucket_logging" "access_logging" {
  count         = var.is_enable_access_logging ? 1 : 0
  bucket        = local.bucket_id
  target_bucket = var.logging_target_bucket
  target_prefix = var.logging_target_prefix
}
