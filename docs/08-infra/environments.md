# 環境とデプロイ方式: 個人用 ToDo アプリ

## 参照元

- `docs/07-nfr/requirements.md`
- `docs/07-nfr/inputs.md`
- `docs/08-infra/architecture.md`
- （入力）5-7 実行環境要件
- （入力）5-1 シーケンス図・データフロー
- （入力）6-3 接続済み FE

## 環境

| 環境 | 用途 | リージョン | GitHub の environment | 承認者 |
|---|---|---|---|---|
| production | 稼働環境。試験環境を兼ね、外部連携を持たない（NFR-23） | 東京（ap-northeast-1）（NFR-24） | production | kokko333 |

## 設定値の配置

| 名前 | 用途 | 置き場 | 秘密情報 | 使う所 |
|---|---|---|---|---|
| VITE_API_BASE_URL | FE が呼ぶ BE の URL。ビルド時に埋め込む（IaC の出力 be_url から） | Terraform のコード | いいえ | fe |
| PORT | BE が待ち受けるポート | Terraform のコード | いいえ | be |
| CORS_ORIGIN | BE が許可する送り元（FE の URL） | Terraform のコード | いいえ | be |
| DATABASE_PATH | BE の SQLite のファイルのパス | Terraform のコード | いいえ | be |
| AWS_REGION | AWS を操作するリージョン | GitHub の変数 | いいえ | workflow |
| TF_STATE_BUCKET | Terraform の state のバケット | GitHub の secret | はい | workflow |
| AWS_PLAN_ROLE_ARN | plan 用のロールの ARN | GitHub の secret | はい | workflow |
| AWS_APPLY_ROLE_ARN | apply 用のロールの ARN | GitHub の secret | はい | workflow |

## デプロイ方式

| 対象 | 元のコミット | ビルド | 置き先 | 方式 | ロールバック |
|---|---|---|---|---|---|
| fe | 7-2 の固定先 | npm ci の後に npm run build（Vite が静的ファイルを出す） | RES-2（RES-1 で配信） | ビルド成果物を S3（RES-2）に同期し、CloudFront（RES-1）のキャッシュを無効化する | 前に成功したデプロイの実行を Re-run all jobs で再実行する |
| be | 7-2 の固定先 | npm ci の後に npm run build（dist を作る）。実行に要らない依存を除いてリポジトリの全体を配布物にする | RES-5（RES-9 を経由） | 配布物を S3（RES-9）に置き、SSM Run Command で EC2（RES-5）に展開して /opt/app/current を向け替え、app を再起動する | 前に成功したデプロイの実行を Re-run all jobs で再実行する |

## 疎通の確認

| 確認 | URL の出力 | パス | 期待する応答 |
|---|---|---|---|
| ヘルスチェック | be_url | /health | 200、本文 {"status":"ok"} |
| 代表画面 | fe_url | / | 200、タスク一覧の画面の HTML |
| 代表 API | be_url | /todos（API-1） | 200、タスクの一覧（JSON 配列） |
