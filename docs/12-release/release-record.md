# リリース記録: 個人用 ToDo アプリ

## 参照元

- `docs/12-release/plan.md`
- `docs/08-infra/environments.md`
- `gates/gate-12.md`

## 実施

| 項目 | 値 |
|---|---|
| 実行の URL | https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52984362567 |
| 試行 | 1 |
| 環境 | production |
| infra のコミット | f1d9374495e5230b705d22094dbc67e255211849 |
| fe のコミット | e2c174a0f7582ccf6d6877890a0707bfd3f8196d |
| be のコミット | e534425673ad62c82bc6739c087b9304f4591728 |
| 開始日時 | 2026-12-31T14:45:40Z |
| 承認した人 | kokko333 |
| 結果 | 合格 |
| ロールバック | なし |

## 疎通

| 確認 | URL | 応答 | 結果 |
|---|---|---|---|
| ヘルスチェック | https://d1s6ngclsxkwhd.cloudfront.net/health | 200 | 合格 |
| 代表画面 | https://dfphdqoz4eynq.cloudfront.net/ | 200 | 合格 |
| 代表 API | https://d1s6ngclsxkwhd.cloudfront.net/todos | 200 | 合格 |

## 実施の履歴

| 種類 | 実行の URL | 試行 | fe | be | 開始日時 | 承認した人 | 結果 |
|---|---|---|---|---|---|---|---|
| リリース | https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52984362567 | 1 | e2c174a0f7582ccf6d6877890a0707bfd3f8196d | e534425673ad62c82bc6739c087b9304f4591728 | 2026-12-31T14:45:40Z | kokko333 | 合格 |

## 不具合

なし（リリースとロールバックに不合格の実行が無い）
