# ---------------------------------------------------------------------------
# RES-3 BE のネットワーク基盤。BE のホストを置く閉じた経路
# （VPC、サブネット、インターネットゲートウェイ、ルートテーブル）
# BE を単一の実行環境で動かす（NFR-7）。SSH を開けず SSM で運用する経路にする（NFR-19）
# 前段（CloudFront）が BE のオリジンへ到達し、SSM が AWS のエンドポイントへ出るため、
# サブネットは公開サブネット（IGW への経路と自動の公開 IP）にする
# ---------------------------------------------------------------------------

locals {
  # 環境の値はコードに書く（構成規約）。単一のインスタンスのため 1 つのサブネットを置く
  vpc_cidr    = "10.0.0.0/16"
  subnet_cidr = "10.0.0.0/24"
}

# リージョンの最初のアベイラビリティゾーンにサブネットを置く（単一のインスタンスのため 1 つ）
data "aws_availability_zones" "available" {
  state = "available"
}

resource "aws_vpc" "this" {
  cidr_block = local.vpc_cidr

  # SSM と公開 IP の名前解決のため DNS を有効にする
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.name_prefix}-vpc"
  }
}

resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name = "${var.name_prefix}-igw"
  }
}

resource "aws_subnet" "public" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = local.subnet_cidr
  availability_zone = data.aws_availability_zones.available.names[0]

  # 前段からの到達と SSM の疎通のため公開 IP を付ける
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.name_prefix}-public"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name = "${var.name_prefix}-public"
  }
}

resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.this.id
}

resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}
