variable "name_prefix" {
  description = "リソース名の接頭辞。環境のルートモジュールから渡す"
  type        = string
}

variable "vpc_id" {
  description = "BE のホストとセキュリティグループを置く VPC の ID（RES-3 のネットワーク基盤から渡す）"
  type        = string
}

variable "subnet_id" {
  description = "BE のホストを置く公開サブネットの ID（RES-3 のネットワーク基盤から渡す）"
  type        = string
}

variable "cors_origin" {
  description = "BE が許可する送り元（FE の URL）。環境のルートモジュールが FE の配信の URL を渡す"
  type        = string
}
