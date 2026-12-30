# 稼働記録: 個人用 ToDo アプリ

## 参照元

- `docs/08-infra/environments.md`
- `docs/08-infra/deploy.md`

## apply

| 実行の URL | コミット | 日時 | 結果 |
|---|---|---|---|
| https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52706990637 | 0650610ab179d6f563c139682107efcaf5212834 | 2026-12-30T07:55:01Z | 合格 |
| https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52769059322 | 62cf9c6ab2807cdf13b7fd30afbd9dcb2f7159a6 | 2026-12-30T14:22:25Z | 合格 |
| https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52771516126 | 1b6877fd82ab18734ae4fb29d3695a3b02bf0d71 | 2026-12-30T14:36:14Z | 合格 |
| https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52791793632 | 08f763fa78182c3daabc49b3e8318cdfbe5a8505 | 2026-12-30T16:28:18Z | 合格 |

## デプロイ

| 対象 | 実行の URL | コミット | 日時 | 結果 |
|---|---|---|---|---|
| fe | https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52793371840 | 3772a51b631585f84df1cfea0500f8e5aee3941d | 2026-12-30T16:37:03Z | 合格 |
| be | https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52793371840 | 7e70a192e2672a68be3b3710a9e3d91b4704ba52 | 2026-12-30T16:37:03Z | 合格 |

## 疎通

| 確認 | URL | 応答 | 結果 |
|---|---|---|---|
| ヘルスチェック | https://d1s6ngclsxkwhd.cloudfront.net/health | 200（期待: 200） | 合格 |
| 代表画面 | https://dfphdqoz4eynq.cloudfront.net/ | 200（期待: 200） | 合格 |
| 代表 API | https://d1s6ngclsxkwhd.cloudfront.net/todos | 200（期待: 200） | 合格 |
