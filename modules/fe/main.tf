data "aws_caller_identity" "current" {}

locals {
  # S3 バケット名はアカウントをまたいで一意にする必要があるため、アカウント ID を含める
  bucket_name = "${var.name_prefix}-fe-${data.aws_caller_identity.current.account_id}"
  origin_id   = "${var.name_prefix}-fe-s3"
}

# ---------------------------------------------------------------------------
# RES-2 FE の配信元。静的ファイルの保管（S3 バケットと CloudFront の OAC）
# OAC で CloudFront からだけ読み、直接公開しない（NFR-20）。保存するデータは暗号化する（NFR-17）
# ---------------------------------------------------------------------------

resource "aws_s3_bucket" "fe" {
  bucket = local.bucket_name
}

resource "aws_s3_bucket_public_access_block" "fe" {
  bucket = aws_s3_bucket.fe.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "fe" {
  bucket = aws_s3_bucket.fe.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_cloudfront_origin_access_control" "fe" {
  name                              = "${var.name_prefix}-fe-oac"
  description                       = "OAC for the FE S3 origin"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

# CloudFront からだけ OAC で読めるようにする。SourceArn で配信を絞る
data "aws_iam_policy_document" "fe_bucket" {
  statement {
    sid       = "AllowCloudFrontServicePrincipalReadOnly"
    effect    = "Allow"
    actions   = ["s3:GetObject"]
    resources = ["${aws_s3_bucket.fe.arn}/*"]

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    condition {
      test     = "StringEquals"
      variable = "AWS:SourceArn"
      values   = [aws_cloudfront_distribution.fe.arn]
    }
  }
}

resource "aws_s3_bucket_policy" "fe" {
  bucket = aws_s3_bucket.fe.id
  policy = data.aws_iam_policy_document.fe_bucket.json

  # パブリックアクセスのブロックを先に効かせてからポリシーを付ける
  depends_on = [aws_s3_bucket_public_access_block.fe]
}

# ---------------------------------------------------------------------------
# RES-1 FE の配信。利用者へ画面を HTTPS で配る CDN（CloudFront の配信）
# viewer は HTTPS へ寄せる（NFR-16）。一覧を速く表示する（NFR-3）
# ---------------------------------------------------------------------------

data "aws_cloudfront_cache_policy" "caching_optimized" {
  name = "Managed-CachingOptimized"
}

resource "aws_cloudfront_distribution" "fe" {
  enabled             = true
  default_root_object = "index.html"
  comment             = "${var.name_prefix} FE distribution"

  origin {
    domain_name              = aws_s3_bucket.fe.bucket_regional_domain_name
    origin_id                = local.origin_id
    origin_access_control_id = aws_cloudfront_origin_access_control.fe.id
  }

  default_cache_behavior {
    target_origin_id       = local.origin_id
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]
    cache_policy_id        = data.aws_cloudfront_cache_policy.caching_optimized.id
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = true
  }
}
