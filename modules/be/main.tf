data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

locals {
  # 環境の値はコードに書く（構成規約）。設定値 PORT・DATABASE_PATH は Terraform のコードに置く
  # （環境とデプロイ方式の「設定値の配置」）。SQLite のファイルは /opt/app/releases の外に置く
  port          = 3000
  database_path = "/var/lib/app/todo.sqlite"

  # S3 バケット名はアカウントをまたいで一意にする必要があるため、アカウント ID を含める
  artifact_bucket_name = "${var.name_prefix}-be-artifacts-${data.aws_caller_identity.current.account_id}"

  # SLI-2 の計装。APM と Infrastructure エージェントのアプリ名（SLI-2 の NRQL の appName = todo3-be）
  newrelic_app_name = "${var.name_prefix}-be"

  # ライセンスキーの SSM Parameter Store のパラメータ名（所有者が SecureString で置く）。
  # Terraform はパラメータを作らず、値を読むデータソースを使わない（state に値を入れない）。
  # インスタンスのロールに、この ARN だけに絞った ssm:GetParameter を足す
  license_key_parameter_name = "/newrelic/license-key"
  license_key_parameter_arn  = "arn:aws:ssm:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:parameter${local.license_key_parameter_name}"
}

# ---------------------------------------------------------------------------
# RES-9 BE の配布物置き場。デプロイの成果物を置く（S3 バケット）
# 保存するデータは暗号化する（NFR-17）。直接公開しない
# ---------------------------------------------------------------------------

resource "aws_s3_bucket" "artifact" {
  bucket = local.artifact_bucket_name
}

resource "aws_s3_bucket_public_access_block" "artifact" {
  bucket = aws_s3_bucket.artifact.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "artifact" {
  bucket = aws_s3_bucket.artifact.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# ---------------------------------------------------------------------------
# RES-8 BE のインスタンスのロール。SSM と配布物の読み取りの権限（IAM ロール、インスタンスプロファイル）
# SSH を開けず SSM で運用する（NFR-19）
# ---------------------------------------------------------------------------

data "aws_iam_policy_document" "assume" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "be" {
  name               = "${var.name_prefix}-be"
  assume_role_policy = data.aws_iam_policy_document.assume.json
}

# SSM で運用する（SSM Agent と Systems Manager の管理対象）
resource "aws_iam_role_policy_attachment" "ssm" {
  role       = aws_iam_role.be.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# 配布物置き場（RES-9）だけを読む権限に絞る
data "aws_iam_policy_document" "artifact_read" {
  statement {
    sid       = "ReadArtifactObjects"
    effect    = "Allow"
    actions   = ["s3:GetObject"]
    resources = ["${aws_s3_bucket.artifact.arn}/*"]
  }

  statement {
    sid       = "ListArtifactBucket"
    effect    = "Allow"
    actions   = ["s3:ListBucket"]
    resources = [aws_s3_bucket.artifact.arn]
  }
}

resource "aws_iam_role_policy" "artifact_read" {
  name   = "${var.name_prefix}-be-artifact-read"
  role   = aws_iam_role.be.id
  policy = data.aws_iam_policy_document.artifact_read.json
}

# SLI-2 の計装。ライセンスキーの SSM パラメータ（SecureString）だけを読む権限に絞る。
# BE のホストが起動のたびにこの値を読み、/run の root だけが読めるファイルに書く
data "aws_iam_policy_document" "newrelic_license_read" {
  statement {
    sid       = "ReadNewRelicLicenseParameter"
    effect    = "Allow"
    actions   = ["ssm:GetParameter"]
    resources = [local.license_key_parameter_arn]
  }
}

resource "aws_iam_role_policy" "newrelic_license_read" {
  name   = "${var.name_prefix}-be-newrelic-license-read"
  role   = aws_iam_role.be.id
  policy = data.aws_iam_policy_document.newrelic_license_read.json
}

resource "aws_iam_instance_profile" "be" {
  name = "${var.name_prefix}-be"
  role = aws_iam_role.be.name
}

# ---------------------------------------------------------------------------
# RES-7 BE のネットワーク制御。SSH を開けず、前段と SSM の通信だけを許す（セキュリティグループ）
# SSH の口を開けない（NFR-19）。前段（CloudFront）だけを入口にする（NFR-20）
# ---------------------------------------------------------------------------

# 前段（CloudFront）のオリジンへ向かう IP の範囲（AWS 管理のプレフィックスリスト）
data "aws_ec2_managed_prefix_list" "cloudfront" {
  name = "com.amazonaws.global.cloudfront.origin-facing"
}

resource "aws_security_group" "be" {
  name        = "${var.name_prefix}-be"
  description = "BE host: allow only CloudFront origin-facing ingress; SSM uses egress"
  vpc_id      = var.vpc_id

  tags = {
    Name = "${var.name_prefix}-be"
  }
}

# 入口は前段（CloudFront）からアプリのポートだけ。SSH は開けない（NFR-19）
resource "aws_vpc_security_group_ingress_rule" "from_cloudfront" {
  security_group_id = aws_security_group.be.id
  description       = "App port from CloudFront origin-facing prefix list"
  ip_protocol       = "tcp"
  from_port         = local.port
  to_port           = local.port
  prefix_list_id    = data.aws_ec2_managed_prefix_list.cloudfront.id
}

# 出口は全許可。SSM の疎通（AWS のエンドポイントへ 443）と配布物の取得に使う
resource "aws_vpc_security_group_egress_rule" "all" {
  security_group_id = aws_security_group.be.id
  description       = "All egress for SSM endpoints and artifact download"
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
}

# ---------------------------------------------------------------------------
# RES-5 BE のホスト。アプリ（Node.js）を単一のインスタンスで動かす（EC2 のインスタンス）
# 単一の実行環境・単一テナント（NFR-7、NFR-9）。前段から 1 秒以内に応答する（NFR-4）
# ---------------------------------------------------------------------------

# 最新の Amazon Linux 2023（x86_64）。配布物は x86_64 の runner で作るため CPU を合わせる
data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

resource "aws_instance" "be" {
  ami                    = data.aws_ssm_parameter.al2023.value
  instance_type          = "t3.micro"
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [aws_security_group.be.id]
  iam_instance_profile   = aws_iam_instance_profile.be.name

  user_data = templatefile("${path.module}/user_data.sh.tftpl", {
    port                       = local.port
    cors_origin                = var.cors_origin
    database_path              = local.database_path
    newrelic_app_name          = local.newrelic_app_name
    license_key_parameter_name = local.license_key_parameter_name
    region                     = data.aws_region.current.region
  })

  # ユーザーデータ（ユニットを作る）が変わったらホストを入れ替える。
  # 既定ではユーザーデータの変更は初回の起動でだけ反映され、ユニットの変更が届かない
  user_data_replace_on_change = true

  # THR-3 の対策（案 2）。インスタンスメタデータに IMDSv2 を強制し、トークン無しの
  # 取得（IMDSv1）を拒む。SSRF 等でメタデータからロールの資格情報を読まれるのを防ぐ
  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  # ルートボリュームも暗号化する（NFR-17）
  root_block_device {
    encrypted = true
  }

  tags = {
    Name = "${var.name_prefix}-be"
  }

  # 作った後の AMI の変化ではホストを入れ替えない。最新の AMI の公開の後の関係の無い apply で
  # ホストが入れ替わり、デプロイの実行の再実行まで BE が止まるのを避ける
  lifecycle {
    ignore_changes = [ami]
  }
}

# ---------------------------------------------------------------------------
# RES-6 BE のデータ用ボリューム。SQLite のファイルを置き、ホストの入れ替えでも残す
# （EBS ボリュームとボリュームのアタッチ）。保存するデータは暗号化する（NFR-17）
# ---------------------------------------------------------------------------

# ボリュームの AZ は、ホストに依存しない値（BE のサブネットの AZ）から取る。
# ホスト（aws_instance.be）の AZ を参照すると、ホストを入れ替える変更で AZ が plan の時点で
# 未確定になり、データ用のボリュームも置き換え（削除と作成）になる。ホストの入れ替えの後も
# データを残す要件（NFR-10）に反するため、ホストと同じ AZ をサブネットから独立して取る
data "aws_subnet" "be" {
  id = var.subnet_id
}

resource "aws_ebs_volume" "data" {
  availability_zone = data.aws_subnet.be.availability_zone
  size              = 8
  type              = "gp3"
  encrypted         = true

  tags = {
    Name = "${var.name_prefix}-be-data"
  }
}

resource "aws_volume_attachment" "data" {
  device_name = "/dev/sdf"
  volume_id   = aws_ebs_volume.data.id
  instance_id = aws_instance.be.id

  # 入れ替えでボリュームを古いホストから切り離す。マウントしたままの切り離しは止まることがある
  stop_instance_before_detaching = true
}

# ---------------------------------------------------------------------------
# RES-4 BE の前段。HTTPS を終端し BE のオリジンへ中継する CDN（CloudFront の配信）
# 通信を HTTPS にする（NFR-16）。API はキャッシュせず、要求をそのままオリジンへ渡す
# ---------------------------------------------------------------------------

data "aws_cloudfront_cache_policy" "caching_disabled" {
  name = "Managed-CachingDisabled"
}

data "aws_cloudfront_origin_request_policy" "all_viewer_except_host" {
  name = "Managed-AllViewerExceptHostHeader"
}

resource "aws_cloudfront_distribution" "be" {
  enabled = true
  comment = "${var.name_prefix} BE distribution"

  origin {
    domain_name = aws_instance.be.public_dns
    origin_id   = "${var.name_prefix}-be-origin"

    custom_origin_config {
      http_port              = local.port
      https_port             = 443
      origin_protocol_policy = "http-only"
      origin_ssl_protocols   = ["TLSv1.2"]
    }
  }

  default_cache_behavior {
    target_origin_id         = "${var.name_prefix}-be-origin"
    viewer_protocol_policy   = "redirect-to-https"
    allowed_methods          = ["DELETE", "GET", "HEAD", "OPTIONS", "PATCH", "POST", "PUT"]
    cached_methods           = ["GET", "HEAD"]
    cache_policy_id          = data.aws_cloudfront_cache_policy.caching_disabled.id
    origin_request_policy_id = data.aws_cloudfront_origin_request_policy.all_viewer_except_host.id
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
