# 評価レポート: 個人用 ToDo アプリ

## 参照元

- `docs/11-security-cost/decisions.md`
- `docs/11-security-cost/countermeasures.md`
- `docs/11-security-cost/cost.md`
- `docs/11-security-cost/requests.md`
- `docs/11-security-cost/retest.md`

## 脅威と判断

| 脅威 | 種類 | 判断 | 対策 | Issue | PR |
|---|---|---|---|---|---|
| THR-1 | D | 受容 | — | — | — |
| THR-2 | D | 受容 | — | — | — |
| THR-3 | E | 対策 | BE のホストの metadata_options で http_tokens を required にし IMDSv2 を強制する | https://github.com/k3-ccsdd-ecosystem/todo3-infra/issues/22 | https://github.com/k3-ccsdd-ecosystem/todo3-infra/pull/23 |
| THR-4 | I | 受容 | — | — | — |
| THR-5 | D | 受容 | — | — | — |
| THR-6 | D | 見送り | — | — | — |
| THR-7 | I | 受容 | — | — | — |
| THR-8 | I | 受容 | — | — | — |
| THR-9 | I | 受容 | — | — | — |
| THR-10 | T | 受容 | — | — | — |

## コスト

| 項目 | 金額（USD） | 出所 |
|---|---|---|
| 見積の合計 | 15.53 | `docs/11-security-cost/cost.md` |
| 採った対策の月額 | 0.00 | `docs/11-security-cost/countermeasures.md` |
| 見積の総額 | 15.53 | `docs/11-security-cost/cost.md` |
| 上限 | 20.00 | NFR-29 |
| 実績 | 0.21 | 実績（2026-12-30〜2026-12-31、確かめた人: kokko333（事前承認の範囲で代行）） |
| 同じ期間の見積 | 1.02 | 2 日（見積の総額 15.53 ÷ 30.42 日/月（730 時間）× 2 日） |
| 差 | -0.81 | 実績 0.21 − 同じ期間の見積 1.02 |

## 残るリスク

| 脅威 | 判断 | 残存リスク |
|---|---|---|
| THR-1 | 受容 | 前段に WAF が無く L7 の要求を選別できず、配信が遅延または停止しうる |
| THR-2 | 受容 | 前段に WAF が無く L7 の要求を選別できず、BE の応答が遅延または停止しうる |
| THR-4 | 受容 | 侵害時に任意の宛先へ業務データや資格情報を送り出せる |
| THR-5 | 受容 | CloudFront を経由しない公開 IP への直接到達の面が残る |
| THR-6 | 見送り | ws の既知の脆弱性が残り、BE の処理を妨げられうる |
| THR-7 | 受容 | 鍵の管理の分離が弱い |
| THR-8 | 受容 | 鍵の管理の分離が弱い |
| THR-9 | 受容 | CloudFront からオリジンへの区間が平文で盗聴されうる |
| THR-10 | 受容 | CloudFront からオリジンへの区間が平文で改ざんされうる |

## 見直し

| 項目 | 値 |
|---|---|
| 周期 | 3 か月 |
| 次の見直し | 2027-03-31 |
| 契機 | 次の見直しの日（2027-03-31）、`.trivyignore.yaml` の除外の期限切れ（`expired_at` 2027-03-31）での CI の job `security-scan` の失敗、新しい脆弱性スキャンの指摘、段階 8 の構成の変更、予算アラートの通知 |
