# 連携の確認記録: 個人用 ToDo アプリ

## 参照元

- `docs/08-infra/environments.md`

## 確認

| 確認 | 対象 | 結果 | 確かめたコマンド |
|---|---|---|---|
| state のバケットの値の置き場 | TF_STATE_BUCKET（GitHub の secret） | 合格 | `gh secret list` |
| plan 用のロールの値の置き場 | AWS_PLAN_ROLE_ARN（GitHub の secret） | 合格 | `gh secret list` |
| apply 用のロールの値の置き場 | AWS_APPLY_ROLE_ARN（production の environment の secret） | 合格 | `gh secret list --env production` |
| リージョンの値の置き場 | AWS_REGION（GitHub の変数） | 合格 | `gh variable list` |
| environment の承認者 | production（承認者 kokko333） | 合格 | `gh api repos/k3-ccsdd-ecosystem/todo3-infra/environments/production` |
| デプロイできるブランチ | production（main だけ） | 合格 | `gh api repos/k3-ccsdd-ecosystem/todo3-infra/environments/production/deployment-branch-policies` |
| 外部の貢献者の workflow の承認 | all_external_contributors | 合格 | `gh api repos/k3-ccsdd-ecosystem/todo3-infra/actions/permissions/fork-pr-contributor-approval` |
