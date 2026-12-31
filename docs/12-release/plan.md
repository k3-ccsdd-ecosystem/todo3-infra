# リリース計画: 個人用 ToDo アプリ

## 参照元

- `docs/07-nfr/inputs.md`
- `docs/10-system-test/inputs.md`
- `docs/08-infra/architecture.md`
- `docs/08-infra/environments.md`
- `docs/08-infra/deploy.md`
- `docs/08-infra/operation.md`
- `docs/09-observability/sli.md`
- `docs/11-security-cost/evaluation.md`
- （入力）2-4 MVP スライス

## 範囲

| 項目 | 値 | 出所 |
|---|---|---|
| 環境 | production | 8-2 環境とデプロイ方式 |
| fe | e2c174a0f7582ccf6d6877890a0707bfd3f8196d | （入力）6-3 接続済み FE |
| be | e534425673ad62c82bc6739c087b9304f4591728 | （入力）5-7 実行環境要件 |
| ストーリー | US-1、US-2、US-3、US-4 | （入力）2-4 MVP スライス |

## 日程

| 項目 | 予定 | 出所 |
|---|---|---|
| リリース日 | 2026-12-31 | 所有者 kokko333（2026-12-31） |
| 次の見直し | 2027-03-31 | 11-8 評価レポート |

## 手順

| 順 | 操作 | 行う人 | workflow | 入力 | job |
|---|---|---|---|---|---|
| 1 | 起動 | 所有者 | .github/workflows/deploy.yml | environment=production | — |
| 2 | 承認 | 所有者 | .github/workflows/deploy.yml | — | deploy-fe |
| 3 | 承認 | 所有者 | .github/workflows/deploy.yml | — | deploy-be |
| 4 | 疎通 | 所有者 | .github/workflows/deploy.yml | — | smoke |
| 5 | 記録 | Claude | — | — | — |

## ロールバック

| 手段 | 戻し先 | 実行の URL | fe | be | 使う条件 |
|---|---|---|---|---|---|
| デプロイの再実行 | 8-8 の稼働記録のデプロイ | https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52814389226 | e2c174a0f7582ccf6d6877890a0707bfd3f8196d | e534425673ad62c82bc6739c087b9304f4591728 | リリースのデプロイか疎通が不合格のとき。2027-01-29まで |
| 前の版に戻す | 7-2 の入力記録の更新履歴 | — | 3772a51b631585f84df1cfea0500f8e5aee3941d | 7e70a192e2672a68be3b3710a9e3d91b4704ba52 | リリースした版の不具合で、前の版に戻すと所有者が決めたとき |

## 告知

なし（利用者は所有者 1 人で、v1 の動作確認のため）

## 判定基準

| 基準 | 出所 | 確かめる人 |
|---|---|---|
| 段階 1〜11 の判定が承認 | gates.md の段階 12 の完了条件 | gate-checker |
| 計画に未決定が無い | gates.md の段階 12 の完了条件 | gate-checker |
| 範囲が 7-2 の固定先 | gates.md の段階 12 の完了条件 | gate-checker |
| 手順とデプロイの workflow の整合 | gates.md の段階 12 の完了条件 | gate-checker |
| 残るリスクを受け入れてリリースする | 11-8 評価レポート | 判定者 |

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
