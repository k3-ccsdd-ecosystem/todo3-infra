# デプロイ手順: 個人用 ToDo アプリ

## 参照元

- `docs/07-nfr/inputs.md`
- `docs/08-infra/environments.md`

## デプロイ

| 対象 | 元のコミット | workflow | 読む出力 | 確かめ方 |
|---|---|---|---|---|
| fe | e2c174a0f7582ccf6d6877890a0707bfd3f8196d | `.github/workflows/deploy.yml`（`build-fe`、`deploy-fe`） | be_url（`read-outputs` が `build-fe` のビルドに渡す `VITE_API_BASE_URL`）、fe_bucket_name、fe_distribution_id（`deploy-fe`） | `smoke` が fe_url の `/` を 200・タスク一覧の画面の HTML で確かめる（8-2 の「疎通の確認」の代表画面） |
| be | e534425673ad62c82bc6739c087b9304f4591728 | `.github/workflows/deploy.yml`（`build-be`、`deploy-be`） | be_instance_id、be_artifact_bucket_name（`deploy-be`） | `smoke` が be_url の `/health` を 200・本文 `{"status":"ok"}`、`/todos`（API-1）を 200・タスクの一覧で確かめる（8-2 の「疎通の確認」のヘルスチェックと代表 API） |

## ロールバック

所有者が、前に成功したデプロイの実行（workflow `deploy`）を Re-run all jobs で再実行する。再実行は元の実行のコミットの入力記録（7-2 の `docs/07-nfr/inputs.md`）を読み直してビルドからやり直すため、artifact の保持期限を過ぎていても動く。前に成功したデプロイから 30 日を過ぎて再実行できないときは、7-2 の入力記録の固定先を戻したコミットをマージして（段階 7 の再判定を通る）、デプロイの実行をやり直す。
