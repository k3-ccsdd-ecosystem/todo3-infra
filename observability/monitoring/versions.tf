# 監視のモジュール（observability/）は required_providers に newrelic を書き、
# provider のブロックは持たない（認証の値は envs/<環境>/ の provider と workflow の環境変数で渡す）
terraform {
  required_version = ">= 1.14, < 2.0"

  required_providers {
    newrelic = {
      source  = "newrelic/newrelic"
      version = ">= 3.102, < 4.0"
    }
  }
}
