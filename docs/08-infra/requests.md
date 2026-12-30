# 依頼の一覧: 個人用 ToDo アプリ

## 参照元

- `docs/08-infra/architecture.md`
- `docs/08-infra/environments.md`
- （入力）5-7 実行環境要件
- （入力）6-3 接続済み FE

## 依頼

なし（8-1・8-2 の構成が要する be と fe の変更は、5-7 と 6-3 の固定先で既に満たしている。be は、`/health` が 200 と本文 `{"status":"ok"}` を返し（疎通の確認に一致）、SIGINT・SIGTERM で server と db を閉じる graceful shutdown を持ち、設定値を環境変数 `PORT`・`CORS_ORIGIN`・`DATABASE_PATH` で受け取り、`npm run build`（`tsc -p tsconfig.build.json`）が `dist/server.js` を出す。fe は、`VITE_API_BASE_URL` をビルド時に読み、`npm run build`（`vite build`）が静的ファイルを出す。構造化ログは NFR-15 とともに段階 9 で扱う）
