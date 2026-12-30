# GATE-8: 構築完了

## 対象

| 成果物 | パス | コミット |
|---|---|---|
| 8-1 構成図とリソース一覧 | `docs/08-infra/architecture.md` | dac8fc8240f7728deeeb35d76677148a13588065 |
| 8-2 環境とデプロイ方式 | `docs/08-infra/environments.md` | dac8fc8240f7728deeeb35d76677148a13588065 |
| 8-3 依頼の一覧 | `docs/08-infra/requests.md` | dac8fc8240f7728deeeb35d76677148a13588065 |
| 8-5 連携の確認記録 | `docs/08-infra/pipeline.md` | dac8fc8240f7728deeeb35d76677148a13588065 |
| 8-7 デプロイ手順 | `docs/08-infra/deploy.md` | dac8fc8240f7728deeeb35d76677148a13588065 |
| 8-8 稼働記録 | `docs/08-infra/operation.md` | dac8fc8240f7728deeeb35d76677148a13588065 |

## 機械チェック結果

- 実行日時: 2026-12-30T16:46:03.433Z
- ツール: gate-checker 0.1.0
- 結果: 合格
- 生データ: `gates/gate-8.result.json`

| 検査 | 結果 | 指摘 |
|---|---|---|
| 7-2 入力記録 docs/07-nfr/inputs.md | 合格 | なし |
| 8-1 構成図とリソース一覧 docs/08-infra/architecture.md | 合格 | なし |
| 8-2 環境とデプロイ方式 docs/08-infra/environments.md | 合格 | なし |
| 8-3 依頼の一覧 docs/08-infra/requests.md | 合格 | なし |
| 8-5 連携の確認記録 docs/08-infra/pipeline.md | 合格 | なし |
| 8-7 デプロイ手順 docs/08-infra/deploy.md | 合格 | なし |
| 8-8 稼働記録 docs/08-infra/operation.md | 合格 | なし |
| ID の形式 | 合格 | なし |
| ID の重複 | 合格 | なし |
| ID 参照の解決 | 合格 | なし |
| 全リソースが構成図にある | 合格 | なし |
| 構成図のリソースが一覧にある | 合格 | なし |
| 全非機能要件に対応 | 合格 | なし |

### AI レビューの所見

- 重大度: 中
  - 場所: `docs/08-infra/requests.md:12`、`docs/08-infra/environments.md:36`、`docs/08-infra/deploy.md:13`、`modules/be/user_data.sh.tftpl:42`
  - 反する入力: 固定入力 5-7 実行環境要件（`.ccsdd/inputs/07/todo3-be/docs/05-backend/runtime-requirements.md`）と食い違う。be の実行方式に関わり、次段階（段階 10 の試験は稼働環境を使う）にも影響する
  - 確かめた事実: `requests.md:12` に be の `npm run build`（`tsc -p tsconfig.build.json`）が `dist/server.js` を出し「5-7 と 6-3 の固定先で既に満たしている」とある。`environments.md:36` のビルドは「`npm run build`（`dist` を作る）」、`deploy.md:13` も `build-be`、`user_data.sh.tftpl:42` は `ExecStart=/usr/bin/node dist/server.js`。一方、固定入力 5-7 は be の起動を「`node src/server.ts` で起動」「追加のビルドを前提にしない」とし、`scripts.start` を `node src/server.ts` とする。build・`tsc`・`dist` の記述は無い。エクスポートされた be 入力は `docs/05-backend/` の 2 ファイルのみで、be の `package.json`・`tsconfig.build.json` は固定先に含まれず照合できないため、「be に build が実在するか」自体は所見にしていない。`operation.md` の疎通は 3 種すべて合格で、稼働環境では `node dist/server.js` が動いた形跡がある

- 重大度: 低
  - 場所: `docs/08-infra/environments.md:22`
  - 次の段階への影響: なし（テンプレート 8-2「設定値の配置」の「置き場」の精度）
  - 確かめた事実: `environments.md:22` は `VITE_API_BASE_URL` の置き場を「Terraform のコード」とし、用途欄に「IaC の出力 `be_url` から」と注記する。構成規約「デプロイの workflow が読む出力」では `be_url` を `read-outputs` が `build-fe` の `VITE_API_BASE_URL` へ渡すとあり、値の実体は IaC の出力で Terraform のコードに直接は無い

## 人の判定

- 判定: {{Go / 条件付き Go / 保留 / No-Go}}
- 判定者: {{GitHub アカウント}}
- 日付: {{YYYY-MM-DD}}
- 条件: {{条件付き Go の条件、なければ「なし」}}
- 理由: {{判定の理由}}

## 引き渡し物

| 引き渡し物 | パス | 受け取る段階 |
|---|---|---|
| 構成図とリソース一覧 | `docs/08-infra/architecture.md` | 段階 9（SLI と監視の対象）、段階 11（脅威モデリング、コスト見積） |
| 環境とデプロイ方式 | `docs/08-infra/environments.md` | 段階 9、段階 12 |
| デプロイ手順 | `docs/08-infra/deploy.md` | 段階 12（リリース計画） |
| 稼働記録（稼働環境の URL、デプロイしたコミット） | `docs/08-infra/operation.md` | 段階 10（試験対象の固定） |
| IaC コード（環境） | `envs/` | 段階 9（監視を IaC で足す） |
| IaC コード（モジュール） | `modules/` | 段階 9（監視を IaC で足す） |
