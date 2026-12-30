variable "name_prefix" {
  description = "リソース名の接頭辞。環境のルートモジュールから渡す"
  type        = string
}

variable "be_url" {
  description = "BE の URL。外形監視（SLI-3）の宛先のヘルスチェックの URL の組み立てに使う"
  type        = string
}

variable "alert_email" {
  description = "アラートの通知先のメールアドレス。値はコードに書かず、secret から渡す"
  type        = string
  sensitive   = true
}

variable "alert_test_thresholds" {
  description = "発報試験でアラート条件のしきい値を一時的に変える値（ALT の ID → しきい値）。既定は空"
  type        = map(number)
  default     = {}
}
