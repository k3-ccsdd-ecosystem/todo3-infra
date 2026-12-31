# コスト見積: 個人用 ToDo アプリ

## 参照元

- `docs/08-infra/architecture.md`
- `docs/07-nfr/requirements.md`
- `docs/10-system-test/load-results.md`
- `docs/11-security-cost/countermeasures.md`

## 単価

| サービス | 項目 | 単位 | 単価（USD） | 出所 | 取得日 |
|---|---|---|---|---|---|
| AmazonEC2 | オンデマンドの t3.micro（Linux、Shared。$0.0136 per On Demand Linux t3.micro Instance Hour。APN1-BoxUsage:t3.micro） | Hrs | 0.0136000000 | https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AmazonEC2/current/ap-northeast-1/index.csv（版 20261229175456） | 2026-12-31 |
| AmazonEC2 | gp3 のプロビジョンドストレージ（$0.096 per GB-month of General Purpose (gp3) provisioned storage。APN1-EBS:VolumeUsage.gp3） | GB-Mo | 0.0960000000 | https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AmazonEC2/current/ap-northeast-1/index.csv（版 20261229175456） | 2026-12-31 |
| AmazonVPC | 使用中のパブリック IPv4 アドレス（$0.005 per In-use public IPv4 address per hour。APN1-PublicIPv4:InUseAddress） | Hrs | 0.0050000000 | https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AmazonVPC/current/ap-northeast-1/index.csv（版 20261214171413） | 2026-12-31 |
| AmazonCloudFront | 日本のエッジのデータ転送アウト（最初の 10 TB/月。$0.114 per GB。JP-DataTransfer-Out-Bytes） | GB | 0.1140000000 | https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AmazonCloudFront/current/aws-other/index.csv（版 20261218175304） | 2026-12-31 |
| AmazonCloudFront | 日本のエッジの HTTPS 要求（$0.012 per 10,000 HTTPS Requests。JP-Requests-Tier2-HTTPS） | Request | 0.0000012000 | https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AmazonCloudFront/current/aws-other/index.csv（版 20261218175304） | 2026-12-31 |
| AmazonCloudFront | 日本のエッジの HTTPS プロキシ要求（$0.012 per 10,000 Proxy HTTPS Requests (Japan)。JP-Requests-HTTPS-Proxy） | Request | 0.0000012000 | https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AmazonCloudFront/current/aws-other/index.csv（版 20261218175304） | 2026-12-31 |
| AmazonS3 | 標準ストレージ（最初の 50 TB/月。$0.025 per GB。APN1-TimedStorage-ByteHrs） | GB-Mo | 0.0250000000 | https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AmazonS3/current/ap-northeast-1/index.csv（版 20261214230727） | 2026-12-31 |
| AmazonS3 | PUT・COPY・POST・LIST 要求（$0.0047 per 1,000 requests。APN1-Requests-Tier1） | Request | 0.0000047000 | https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AmazonS3/current/ap-northeast-1/index.csv（版 20261214230727） | 2026-12-31 |
| AmazonS3 | GET とその他の要求（$0.0037 per 10,000 requests。APN1-Requests-Tier2） | Request | 0.0000003700 | https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AmazonS3/current/ap-northeast-1/index.csv（版 20261214230727） | 2026-12-31 |
| AWSDataTransfer | インターネットへのデータ転送アウト（最初の 10 TB/月。$0.114 per GB。APN1-DataTransfer-Out-Bytes） | GB | 0.1140000000 | https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AWSDataTransfer/current/ap-northeast-1/index.csv（版 20261216201215） | 2026-12-31 |

## 前提

| 項目 | 値 | 決めた人 | 日付 |
|---|---|---|---|
| FE の配信（RES-1）の月間データ転送アウト量（GB） | 1 | kokko333 | 2026-12-31 |
| FE の配信（RES-1）の月間 HTTPS 要求数（件） | 10000 | kokko333 | 2026-12-31 |
| FE の配信元（RES-2）の保存量（GB） | 0.01 | kokko333 | 2026-12-31 |
| FE の配信元（RES-2）の月間要求数（PUT・GET、件） | PUT 100・GET 900 | kokko333 | 2026-12-31 |
| BE の前段（RES-4）の月間データ転送アウト量（GB） | 1 | kokko333 | 2026-12-31 |
| BE の前段（RES-4）の月間 HTTPS プロキシ要求数（件） | 60000 | kokko333 | 2026-12-31 |
| BE のホスト（RES-5）のインターネットへの月間データ転送アウト量（GB） | 1 | kokko333 | 2026-12-31 |
| BE のホスト（RES-5）のルートボリュームの大きさ（GB、gp3） | 8 | kokko333 | 2026-12-31 |
| BE の配布物置き場（RES-9）の保存量（GB） | 0.1 | kokko333 | 2026-12-31 |
| BE の配布物置き場（RES-9）の月間要求数（PUT・GET、件） | PUT 100・GET 900 | kokko333 | 2026-12-31 |
| New Relic の月間データ取り込み量（GB、NFR-31 の無料枠と比較） | 1 | kokko333 | 2026-12-31 |
| New Relic の無料枠の月間データ取り込み量の上限（GB） | 100 | kokko333 | 2026-12-31 |
| 対策の案の AWS WAF の月間要求処理数（件） | 70000 | kokko333 | 2026-12-31 |
| 対策の案の KMS の月間要求数（件） | 2000 | kokko333 | 2026-12-31 |
| 対策の案の NAT ゲートウェイの月間データ処理量（GB） | 2 | kokko333 | 2026-12-31 |
| 対策の案の ALB の月間 LCU 時間（LCU・時） | 730 | kokko333 | 2026-12-31 |

## 見積

| リソース | 課金の項目 | 使用量 | 使用量の出所 | 単価 | 月額（USD） | 負荷試験の実測 |
|---|---|---|---|---|---|---|
| RES-1 | CloudFront の日本のエッジのデータ転送アウト | 1 GB | 前提 | 0.1140000000 USD/GB | 0.11 | — |
| RES-1 | CloudFront の日本のエッジの HTTPS 要求 | 10000 件 | 前提 | 0.0000012000 USD/Request | 0.01 | — |
| RES-2 | S3 の標準ストレージ | 0.01 GB | 前提 | 0.0250000000 USD/GB-Mo | 0.00 | — |
| RES-2 | S3 の PUT・GET 要求 | PUT 100・GET 900 件 | 前提 | PUT 0.0000047000・GET 0.0000003700 USD/Request | 0.00 | — |
| RES-3 | 課金なし（VPC・サブネット・インターネットゲートウェイ・ルートテーブル） | — | 構成（modules/network/main.tf） | — | 0.00 | — |
| RES-4 | CloudFront の日本のエッジのプロキシのデータ転送アウト | 1 GB | 前提 | 0.1140000000 USD/GB | 0.11 | — |
| RES-4 | CloudFront の日本のエッジの HTTPS プロキシ要求 | 60000 件 | 前提 | 0.0000012000 USD/Request | 0.07 | — |
| RES-5 | EC2 の t3.micro の時間 | 730 Hrs | 構成（modules/be/main.tf、730 時間） | 0.0136000000 USD/Hrs | 9.93 | CPU 使用率 最大 4.01%、メモリ使用率 最大 46.75% |
| RES-5 | 使用中のパブリック IPv4 アドレスの時間 | 730 Hrs | 構成（modules/network/main.tf map_public_ip_on_launch、730 時間） | 0.0050000000 USD/Hrs | 3.65 | — |
| RES-5 | インターネットへのデータ転送アウト（New Relic への監視データ） | 1 GB | 前提 | 0.1140000000 USD/GB | 0.11 | — |
| RES-5 | EBS gp3 のルートボリューム（root_block_device。大きさの指定が無く AMI の既定で作られる） | 8 GB-Mo | 前提 | 0.0960000000 USD/GB-Mo | 0.77 | — |
| RES-6 | EBS gp3 のプロビジョンドストレージ | 8 GB-Mo | 構成（modules/be/main.tf、size = 8） | 0.0960000000 USD/GB-Mo | 0.77 | — |
| RES-7 | 課金なし（セキュリティグループ） | — | 構成（modules/be/main.tf） | — | 0.00 | — |
| RES-8 | 課金なし（IAM ロール・インスタンスプロファイル） | — | 構成（modules/be/main.tf） | — | 0.00 | — |
| RES-9 | S3 の標準ストレージ | 0.1 GB | 前提 | 0.0250000000 USD/GB-Mo | 0.00 | — |
| RES-9 | S3 の PUT・GET 要求 | PUT 100・GET 900 件 | 前提 | PUT 0.0000047000・GET 0.0000003700 USD/Request | 0.00 | — |

## 予算との比較

| 上限 | 出所 | 見積の合計 | 判定 |
|---|---|---|---|
| 15 USD/月 | NFR-29 | 15.53 | 超過 |
| 100 GB/月 | NFR-31 | 1 GB/月 | 以内 |

## 予算アラート

| 予算アラート | 根拠 | 対象 | 上限 | 通知の条件 | 置き場 |
|---|---|---|---|---|---|
| `${var.name_prefix}-monthly`（aws_budgets_budget） | NFR-30 | アカウント全体（COST、MONTHLY） | 15 USD/月（`var.budget_limit_usd` で設定） | 実績が上限の 80%・100% を超過、または予測が上限の 100% を超過したときにメール通知 | bootstrap/budget.tf |
