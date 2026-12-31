# GATE-8: 構築完了

## 対象

| 成果物 | パス | コミット |
|---|---|---|
| 8-1 構成図とリソース一覧 | `docs/08-infra/architecture.md` | fd61172782cd6866b8b3861a636fafaf7ee3be3e |
| 8-2 環境とデプロイ方式 | `docs/08-infra/environments.md` | fd61172782cd6866b8b3861a636fafaf7ee3be3e |
| 8-3 依頼の一覧 | `docs/08-infra/requests.md` | fd61172782cd6866b8b3861a636fafaf7ee3be3e |
| 8-5 連携の確認記録 | `docs/08-infra/pipeline.md` | fd61172782cd6866b8b3861a636fafaf7ee3be3e |
| 8-7 デプロイ手順 | `docs/08-infra/deploy.md` | fd61172782cd6866b8b3861a636fafaf7ee3be3e |
| 8-8 稼働記録 | `docs/08-infra/operation.md` | fd61172782cd6866b8b3861a636fafaf7ee3be3e |

## 機械チェック結果

- 実行日時: 2026-12-31T13:12:08.662Z
- ツール: gate-checker 0.1.0
- 結果: 合格
- 生データ: `gates/gate-8.result.json`

| 検査 | 結果 | 指摘 |
|---|---|---|
| 7-2 入力記録 | 合格 | 警告 1 件。5-7 実行環境要件（k3-ccsdd-ecosystem/todo3-be の `docs/05-backend/runtime-requirements.md`）が、固定したコミットの後に main で変わっている（最新: `25fb45a docs: 5-7 実行環境要件`） |
| 8-1 構成図とリソース一覧 | 合格 | なし |
| 8-2 環境とデプロイ方式 | 合格 | なし |
| 8-3 依頼の一覧 | 合格 | なし |
| 8-5 連携の確認記録 | 合格 | なし |
| 8-7 デプロイ手順 | 合格 | なし |
| 8-8 稼働記録 | 合格 | なし |
| ID の形式 | 合格 | なし |
| ID の重複 | 合格 | なし |
| ID 参照の解決 | 合格 | なし |
| 全リソースが構成図にある | 合格 | なし |
| 構成図のリソースが一覧にある | 合格 | なし |
| 全非機能要件に対応 | 合格 | なし |

### AI レビューの所見

- 重大度: 中
  - 場所: `docs/08-infra/requests.md:12`、`docs/08-infra/environments.md:36`、`modules/be/user_data.sh.tftpl:96`
  - 反する入力: 固定した入力 5-7（`.ccsdd/inputs/07/todo3-be/docs/05-backend/runtime-requirements.md`、コミット e534425）の実行環境要件と食い違い、requests.md が「依頼なし」の根拠に、固定した入力に無い be の振る舞いを写している
  - 確かめた事実: 5-7 は be の起動を `node src/server.ts`（`package.json` の `scripts.start` が `node src/server.ts`）とし「追加のビルドを前提にしない」と書き、`/health` エンドポイントと graceful shutdown に触れていない。一方 requests.md:12 は be が `npm run build`（`tsc -p tsconfig.build.json`）で `dist/server.js` を出す、`/health` が 200 と本文 `{"status":"ok"}` を返す、SIGINT・SIGTERM で graceful shutdown を持つ、と書き、environments.md:36 は be ビルドを「npm ci の後に npm run build（dist を作る）」、user_data の `ExecStart` は `node ... dist/server.js`。8-8 の疎通（`operation.md:30,32`）は `/health` と `/todos` を 200 で合格と記録している（製品の振る舞いは成り立っているが、根拠の出典が固定した入力と合わない）。機械チェックの警告（5-7 が固定後に main で変わっている）と対応する
- 重大度: 低
  - 場所: `docs/08-infra/operation.md:30`、`docs/08-infra/operation.md:32`
  - 反する規則: テンプレート（`operation.md` の記入の手引き）の「『応答』はステータスと本文の要点」
  - 確かめた事実: 「疎通」の応答欄が、ヘルスチェックと代表 API で `200（期待: 200）` とステータスだけを書き、8-2 の期待する応答にある本文（ヘルスチェックの `{"status":"ok"}`、代表 API のタスクの一覧（JSON 配列））の要点を書いていない

## 人の判定

- 判定: 条件付き Go
- 判定者: kokko333
- 日付: 2026-12-31
- 条件: 前の判定の条件 https://github.com/k3-ccsdd-ecosystem/todo3-infra/issues/10 を引き継ぐ（todo3-be の 5-7 実行環境要件の書き直しを 7-2 の入力記録で受け取り、デプロイをやり直す）
- 理由: 再判定の契機は、制約 CST-5 の予算上限の変更（変更の Issue https://github.com/k3-ccsdd-ecosystem/todo3-spec/issues/10 ）と、段階 7 の再判定（ https://github.com/k3-ccsdd-ecosystem/todo3-infra/pull/24 ）。段階 8 の成果物は予算上限の値を持たないので、作り直していない。機械チェックは合格した。稼働記録の疎通の代表画面の URL は、HTTP の要求で 200 と HTML の応答を確かめた（ブラウザでの表示は確かめていない）。AI レビューの重大度 中の所見（固定先の be の 5-7 実行環境要件に無い起動の形を根拠にしている）は、前の判定の条件の元と同じで、条件の Issue は開いているので、条件を引き継ぐ。判定者 kokko333 が 2026-12-30 に事前に承認した範囲の判定を、Claude のセッションが判定者に代わって渡した

## 引き渡し物

| 引き渡し物 | パス | 受け取る段階 |
|---|---|---|
| 構成図とリソース一覧 | `docs/08-infra/architecture.md` | 段階 9（SLI と監視の対象）、段階 11（脅威モデリング、コスト見積） |
| 環境とデプロイ方式 | `docs/08-infra/environments.md` | 段階 9、段階 12 |
| デプロイ手順 | `docs/08-infra/deploy.md` | 段階 12（リリース計画） |
| 稼働記録（稼働環境の URL、デプロイしたコミット） | `docs/08-infra/operation.md` | 段階 10（試験対象の固定） |
| IaC コード（環境） | `envs/` | 段階 9（監視を IaC で足す） |
| IaC コード（モジュール） | `modules/` | 段階 9（監視を IaC で足す） |
