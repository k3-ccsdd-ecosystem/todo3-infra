# 外部結合試験シナリオ: 個人用 ToDo アプリ

## 参照元

- `docs/10-system-test/inputs.md`
- （入力）2-2 ストーリー群
- （入力）2-4 MVP スライス
- （入力）1-6 制約一覧
- （入力）6-4 E2E 結果
- （入力）4-5 openapi.yaml

## 連携先

なし（外部連携なし。CST-7）

## シナリオ

| ID | ストーリー | 連携先 | 確かめる受け入れ条件 | 確かめること |
|---|---|---|---|---|
| TST-1 | US-1 | なし | US-1-AC1 | FE_URL が HTML を返し、その HTML が読むスクリプトに BE_URL があること。Origin を FE_URL にした要求に BE の CORS が FE_URL を許可すること。API-2 で印付きのタスクを 2 件作成し、API-1 の一覧に作成した 2 件が表示されること |
| TST-2 | US-2 | なし | US-2-AC2 | FE_URL が HTML を返し、その HTML が読むスクリプトに BE_URL があること。Origin を FE_URL にした要求に BE の CORS が FE_URL を許可すること。API-2 で既存のタスクを作成した後にもう 1 件追加し、API-1 の一覧に既存と追加の両方が残ること |
| TST-3 | US-3 | なし | US-3-AC1 | FE_URL が HTML を返し、その HTML が読むスクリプトに BE_URL があること。Origin を FE_URL にした要求に BE の CORS が FE_URL を許可すること。API-2 で作成したタスクを API-3 で完了にし、API-1 の一覧でそのタスクが完了（done=true）で表示されること |
| TST-4 | US-4 | なし | US-4-AC2 | FE_URL が HTML を返し、その HTML が読むスクリプトに BE_URL があること。Origin を FE_URL にした要求に BE の CORS が FE_URL を許可すること。API-2 で印付きのタスクを 2 件作成し、API-4 で 1 件削除して、API-1 の一覧で削除したタスクが消え、残したタスクが表示されること |
