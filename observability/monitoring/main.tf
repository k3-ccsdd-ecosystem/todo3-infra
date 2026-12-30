locals {
  # 計測元と NRQL が指す名前。SLI 定義・アラート一覧の計測方法と同じ値を返すために揃える
  fe_app_name     = "${var.name_prefix}-fe"        # SLI-1 の PageView の appName
  be_app_name     = "${var.name_prefix}-be"        # SLI-2（ALT-2）の Transaction の appName
  be_monitor_name = "${var.name_prefix}-be-health" # SLI-3 の SyntheticCheck の monitorName
  # SLI-3 の宛先: 8-2 の疎通の確認の BE のヘルスチェック（be_url にパス /health を続けた URL）
  be_health_url = "${var.be_url}/health"
}

# SLI-1 FE のタスク一覧の画面の表示時間の計測元（ブラウザのアプリ）
resource "newrelic_browser_application" "fe" {
  name                        = local.fe_app_name
  cookies_enabled             = true
  distributed_tracing_enabled = true
  loader_type                 = "SPA"
}

# SLI-3 BE のヘルスチェックの外形監視の計測元（Synthetics の ping モニター）
resource "newrelic_synthetics_monitor" "be_health" {
  name             = local.be_monitor_name
  type             = "SIMPLE"
  status           = "ENABLED"
  period           = "EVERY_5_MINUTES"
  uri              = local.be_health_url
  locations_public = ["AP_NORTHEAST_1"] # 東京
  verify_ssl       = true
}

# SLI-4 New Relic の当月のデータ取り込み量は New Relic の使用量（NrMTDConsumption）を見る。
# 新しい計測元のリソースは作らない（ALT-4 の NRQL で参照する）

# アラートのポリシー。1 条件に 1 イシュー（PER_CONDITION）
resource "newrelic_alert_policy" "this" {
  name                = "${var.name_prefix}-monitoring"
  incident_preference = "PER_CONDITION"
}

# ALT-1 FE のタスク一覧の表示時間の超過（SLI-1。3 秒を超える、評価の窓 5 分）
resource "newrelic_nrql_alert_condition" "alt1" {
  policy_id                    = newrelic_alert_policy.this.id
  type                         = "static"
  name                         = "ALT-1 FE のタスク一覧の表示時間の超過"
  enabled                      = true
  aggregation_method           = "event_timer"
  aggregation_timer            = 300
  aggregation_window           = 300
  violation_time_limit_seconds = 259200

  nrql {
    query = "SELECT max(duration) FROM PageView WHERE appName = '${local.fe_app_name}'"
  }

  critical {
    operator              = "above"
    threshold             = lookup(var.alert_test_thresholds, "ALT-1", 3)
    threshold_duration    = 300
    threshold_occurrences = "all"
  }
}

# ALT-2 BE のタスク一覧の取得の応答時間の超過（SLI-2。1 秒を超える、評価の窓 5 分）
resource "newrelic_nrql_alert_condition" "alt2" {
  policy_id                    = newrelic_alert_policy.this.id
  type                         = "static"
  name                         = "ALT-2 BE のタスク一覧の取得の応答時間の超過"
  enabled                      = true
  aggregation_method           = "event_timer"
  aggregation_timer            = 300
  aggregation_window           = 300
  violation_time_limit_seconds = 259200

  nrql {
    query = "SELECT max(duration) FROM Transaction WHERE appName = '${local.be_app_name}' AND request.method = 'GET' AND request.uri = '/todos'"
  }

  critical {
    operator              = "above"
    threshold             = lookup(var.alert_test_thresholds, "ALT-2", 1)
    threshold_duration    = 300
    threshold_occurrences = "all"
  }
}

# ALT-3 BE のヘルスチェックの外形監視の失敗（SLI-3。成功以外が 1 件以上、評価の窓 5 分）
# filter(count(*), ...) で一致が無い窓は 0 を返し、条件が回復する
resource "newrelic_nrql_alert_condition" "alt3" {
  policy_id                    = newrelic_alert_policy.this.id
  type                         = "static"
  name                         = "ALT-3 BE のヘルスチェックの外形監視の失敗"
  enabled                      = true
  aggregation_method           = "event_timer"
  aggregation_timer            = 300
  aggregation_window           = 300
  violation_time_limit_seconds = 259200

  nrql {
    query = "SELECT filter(count(*), WHERE result != 'SUCCESS') FROM SyntheticCheck WHERE monitorName = '${local.be_monitor_name}'"
  }

  critical {
    operator              = "above_or_equals"
    threshold             = lookup(var.alert_test_thresholds, "ALT-3", 1)
    threshold_duration    = 300
    threshold_occurrences = "all"
  }
}

# ALT-4 New Relic の当月のデータ取り込み量の超過（SLI-4。無料枠 100 GB を超える、評価の窓 60 分）
# SINCE で意味が決まる当月の累計は NrMTDConsumption の latest(GigabytesIngested) を使う。
# 評価の窓 3600 秒。集計のタイマーは 1200 を超えないため 1200
resource "newrelic_nrql_alert_condition" "alt4" {
  policy_id                    = newrelic_alert_policy.this.id
  type                         = "static"
  name                         = "ALT-4 New Relic の当月のデータ取り込み量の超過"
  enabled                      = true
  aggregation_method           = "event_timer"
  aggregation_timer            = 1200
  aggregation_window           = 3600
  violation_time_limit_seconds = 259200

  nrql {
    query = "SELECT latest(GigabytesIngested) FROM NrMTDConsumption WHERE productLine = 'DataPlatform'"
  }

  critical {
    operator              = "above"
    threshold             = lookup(var.alert_test_thresholds, "ALT-4", 100)
    threshold_duration    = 3600
    threshold_occurrences = "all"
  }
}

# 通知先（メール）。値は sensitive の変数から渡し、コードに書かない
resource "newrelic_notification_destination" "email" {
  name = "${var.name_prefix}-owner-email"
  type = "EMAIL"

  property {
    key   = "email"
    value = var.alert_email
  }
}

# 通知の経路（メール）
resource "newrelic_notification_channel" "email" {
  name           = "${var.name_prefix}-owner-email"
  type           = "EMAIL"
  product        = "IINT"
  destination_id = newrelic_notification_destination.email.id

  property {
    key   = "subject"
    value = "[${var.name_prefix}] {{ issueTitle }}"
  }
}

# workflow。ポリシーのイシューを通知の経路へ流す
resource "newrelic_workflow" "this" {
  name                  = "${var.name_prefix}-monitoring"
  muting_rules_handling = "NOTIFY_ALL_ISSUES"

  issues_filter {
    name = "${var.name_prefix}-monitoring"
    type = "FILTER"

    predicate {
      attribute = "labels.policyIds"
      operator  = "EXACTLY_MATCHES"
      values    = [newrelic_alert_policy.this.id]
    }
  }

  destination {
    channel_id = newrelic_notification_channel.email.id
  }
}

# ダッシュボード（SLI の値を一覧する）
resource "newrelic_one_dashboard" "this" {
  name = "${var.name_prefix}-monitoring"

  page {
    name = "ToDo monitoring"

    widget_billboard {
      title  = "SLI-1 FE のタスク一覧の表示時間（最大, 秒）"
      row    = 1
      column = 1
      width  = 3
      height = 3

      nrql_query {
        query = "SELECT max(duration) FROM PageView WHERE appName = '${local.fe_app_name}'"
      }
    }

    widget_billboard {
      title  = "SLI-2 BE のタスク一覧の取得の応答時間（最大, 秒）"
      row    = 1
      column = 4
      width  = 3
      height = 3

      nrql_query {
        query = "SELECT max(duration) FROM Transaction WHERE appName = '${local.be_app_name}' AND request.method = 'GET' AND request.uri = '/todos'"
      }
    }

    widget_billboard {
      title  = "SLI-3 BE のヘルスチェックの外形監視の失敗件数"
      row    = 1
      column = 7
      width  = 3
      height = 3

      nrql_query {
        query = "SELECT filter(count(*), WHERE result != 'SUCCESS') FROM SyntheticCheck WHERE monitorName = '${local.be_monitor_name}'"
      }
    }

    widget_billboard {
      title  = "SLI-4 New Relic の当月のデータ取り込み量（GB）"
      row    = 1
      column = 10
      width  = 3
      height = 3

      nrql_query {
        query = "SELECT latest(GigabytesIngested) FROM NrMTDConsumption WHERE productLine = 'DataPlatform'"
      }
    }
  }
}
