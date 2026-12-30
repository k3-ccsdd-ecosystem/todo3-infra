variable "alert_email" {
  description = "アラートの通知先のメールアドレス。値はコードに書かず、secret ALERT_EMAIL から TF_VAR_alert_email で渡す"
  type        = string
  sensitive   = true
}

variable "alert_test_thresholds" {
  description = "発報試験でアラート条件のしきい値を一時的に変える値（ALT の ID → しきい値）。変数 ALERT_TEST_THRESHOLDS（無ければ {}）から TF_VAR_alert_test_thresholds で渡す"
  type        = map(number)
  default     = {}
}
