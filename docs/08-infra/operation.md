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
| https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52806040286 | e8207a451ccb891e7c09de6f2a32b3c30d7705d8 | 2026-12-30T17:47:50Z | 合格 |
| https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52809786226 | 79a41aebc052563a6f0b44e48d0a2ccb3b944564 | 2026-12-30T18:09:09Z | 合格 |

## デプロイ

| 対象 | 実行の URL | コミット | 日時 | 結果 |
|---|---|---|---|---|
| fe | https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52814389226 | e2c174a0f7582ccf6d6877890a0707bfd3f8196d | 2026-12-30T18:35:15Z | 合格 |
| be | https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52814389226 | e534425673ad62c82bc6739c087b9304f4591728 | 2026-12-30T18:35:15Z | 合格 |

## 疎通

| 確認 | URL | 応答 | 結果 |
|---|---|---|---|
| ヘルスチェック | https://d1s6ngclsxkwhd.cloudfront.net/health | 200（期待: 200） | 合格 |
| 代表画面 | https://dfphdqoz4eynq.cloudfront.net/ | 200（期待: 200） | 合格 |
| 代表 API | https://d1s6ngclsxkwhd.cloudfront.net/todos | 200（期待: 200） | 合格 |
