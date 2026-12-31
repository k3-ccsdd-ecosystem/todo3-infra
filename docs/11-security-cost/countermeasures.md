# 対策一覧: 個人用 ToDo アプリ

## 参照元

- `docs/11-security-cost/threats.md`
- `docs/11-security-cost/cost.md`
- `docs/08-infra/architecture.md`

## 単価

| サービス | 項目 | 単位 | 単価（USD） | 出所 | 取得日 |
|---|---|---|---|---|---|
| awswaf | Web ACL の作成（USE1-WebACLV2。$5.00 per web ACL created (prorated hourly)） | Month | 5.0000000000 | https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/awswaf/current/us-east-1/index.csv（版 20261203020826） | 2026-12-31 |
| awswaf | ルールの作成（USE1-RuleV2。$1.00 per rule created (prorated hourly)） | Month | 1.0000000000 | https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/awswaf/current/us-east-1/index.csv（版 20261203020826） | 2026-12-31 |
| awswaf | 処理したリクエスト（USE1-RequestV2-Tier1。$0.60 per million requests processed） | Request | 0.0000006000 | https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/awswaf/current/us-east-1/index.csv（版 20261203020826） | 2026-12-31 |
| awskms | 顧客管理鍵（ap-northeast-1-KMS-Keys。$1 per customer managed KMS key version in Asia Pacific (Tokyo)） | Keys | 1.0000000000 | https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/awskms/current/ap-northeast-1/index.csv（版 20261210175552） | 2026-12-31 |
| awskms | KMS リクエスト（ap-northeast-1-KMS-Requests。$0.03 per 10000 KMS requests in Asia Pacific (Tokyo)） | Requests | 0.0000030000 | https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/awskms/current/ap-northeast-1/index.csv（版 20261210175552） | 2026-12-31 |
| AmazonEC2 | NAT ゲートウェイの時間（APN1-NatGateway-Hours。$0.062 per NAT Gateway Hour） | Hrs | 0.0620000000 | https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AmazonEC2/current/ap-northeast-1/index.csv（版 20261229175456） | 2026-12-31 |
| AmazonEC2 | NAT ゲートウェイのデータ処理（APN1-NatGateway-Bytes。$0.062 per GB Data Processed by NAT Gateways） | GB | 0.0620000000 | https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AmazonEC2/current/ap-northeast-1/index.csv（版 20261229175456） | 2026-12-31 |
| AWSELB | Application Load Balancer の時間（APN1-LoadBalancerUsage。$0.0243 per Application LoadBalancer-hour (or partial hour)） | Hrs | 0.0243000000 | https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AWSELB/current/ap-northeast-1/index.csv（版 20261210175411） | 2026-12-31 |
| AWSELB | ALB の容量単位（APN1-LCUUsage。$0.008 per used Application load balancer capacity unit-hour (or partial hour)） | LCU-Hrs | 0.0080000000 | https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AWSELB/current/ap-northeast-1/index.csv（版 20261210175411） | 2026-12-31 |

## 対策

| 脅威 | 案 | 対策 | 置き場 | 月額（USD） | 指摘 | 残存リスク |
|---|---|---|---|---|---|---|
| THR-1 | 案 1 | 追加しない（CloudFront 標準の保護に任せる） | なし | 0.00 | 残る | 前段に WAF が無く L7 の要求を選別できず、配信が遅延または停止しうる |
| THR-1 | 案 2 | AWS WAF v2 の Web ACL（マネージドルールグループ 1 つ）を FE の配信（CloudFront）に関連付ける（1 つの Web ACL を THR-2 と共用し計 70000 件/月を処理） | controls/waf/ | 6.04 | 消える | マネージドルールの範囲外の攻撃 |
| THR-2 | 案 1 | 追加しない（CloudFront 標準の保護に任せる） | なし | 0.00 | 残る | 前段に WAF が無く L7 の要求を選別できず、BE の応答が遅延または停止しうる |
| THR-2 | 案 2 | THR-1 の Web ACL を BE の前段（CloudFront）にも関連付ける（共用のため追加費用なし） | controls/waf/ | 0.00 | 消える | マネージドルールの範囲外の攻撃 |
| THR-3 | 案 1 | 追加しない | なし | 0.00 | 残る | メタデータからロールの資格情報を読まれ権限を昇格されうる |
| THR-3 | 案 2 | BE のホストの metadata_options で http_tokens を required にし IMDSv2 を強制する | modules/be/ | 0.00 | 消える | アプリの欠陥自体は残る（別の脅威で扱う） |
| THR-4 | 案 1 | 追加しない | なし | 0.00 | 残る | 侵害時に任意の宛先へ業務データや資格情報を送り出せる |
| THR-4 | 案 2 | BE のホストの egress を 443/TCP に絞る（SSM・配布物・New Relic への外向きが要るため宛先は 0.0.0.0/0 のまま） | modules/be/ | 0.00 | 残る | 443 以外は閉じるが、任意の宛先への 443 の流出が残る |
| THR-5 | 案 1 | 追加しない（RES-7 の SG が入口を CloudFront のプレフィックスリストと SSM に絞る） | なし | 0.00 | 残る | CloudFront を経由しない公開 IP への直接到達の面が残る |
| THR-5 | 案 2 | BE のホストをプライベートサブネットに移し公開 IP を付けず、NAT ゲートウェイで外向き（SSM・配布物・New Relic）を確保する | modules/network/ | 45.38 | 消える | 直接到達の面は塞がるが、NAT の追加コストが生じ予算を超える |
| THR-6 | 案 1 | 追加しない | なし | 0.00 | 残る | ws の既知の脆弱性が残り、BE の処理を妨げられうる |
| THR-6 | 案 2 | be の依存 ws を修正版へ更新する（be への依頼） | be | 0.00 | 消える | be の他の依存の新たな脆弱性 |
| THR-7 | 案 1 | 追加しない（SSE-S3（AES256）で暗号化し NFR-17 は満たす） | なし | 0.00 | 残る | 鍵の管理の分離が弱い |
| THR-7 | 案 2 | BE の配布物置き場の S3 を顧客管理鍵（KMS CMK）で暗号化する | controls/kms/ | 1.00 | 消える | 鍵の運用コストが生じる |
| THR-8 | 案 1 | 追加しない（SSE-S3（AES256）で暗号化し NFR-17 は満たす） | なし | 0.00 | 残る | 鍵の管理の分離が弱い |
| THR-8 | 案 2 | FE の配信元の S3 を顧客管理鍵（KMS CMK）で暗号化する | controls/kms/ | 1.00 | 消える | 鍵の運用コストが生じる |
| THR-9 | 案 1 | 追加しない（viewer 側は HTTPS。CloudFront からオリジンは AWS 内部の経路） | なし | 0.00 | — | CloudFront からオリジンへの区間が平文で盗聴されうる |
| THR-9 | 案 2 | BE の前段と BE のホストの間に ALB を置き ACM の証明書で HTTPS 終端し、オリジンプロトコルを HTTPS にする（THR-10 と共用） | controls/alb/ | 23.58 | — | 区間は暗号化されるが、ALB の追加コストが生じ予算を超える |
| THR-10 | 案 1 | 追加しない（viewer 側は HTTPS。CloudFront からオリジンは AWS 内部の経路） | なし | 0.00 | — | CloudFront からオリジンへの区間が平文で改ざんされうる |
| THR-10 | 案 2 | THR-9 の ALB を共用し、オリジンプロトコルを HTTPS にする（共用のため追加費用なし） | controls/alb/ | 0.00 | — | 区間は暗号化されるが、ALB の追加コストが生じ予算を超える |
