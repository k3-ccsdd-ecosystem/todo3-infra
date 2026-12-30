# GATE-8: 構築完了

## 対象

| 成果物 | パス | コミット |
|---|---|---|
| 8-1 構成図とリソース一覧 | `docs/08-infra/architecture.md` | e8e888d6c8b36be3761af1e61ee74c53f191a028 |
| 8-2 環境とデプロイ方式 | `docs/08-infra/environments.md` | e8e888d6c8b36be3761af1e61ee74c53f191a028 |
| 8-3 依頼の一覧 | `docs/08-infra/requests.md` | e8e888d6c8b36be3761af1e61ee74c53f191a028 |
| 8-5 連携の確認記録 | `docs/08-infra/pipeline.md` | e8e888d6c8b36be3761af1e61ee74c53f191a028 |
| 8-7 デプロイ手順 | `docs/08-infra/deploy.md` | e8e888d6c8b36be3761af1e61ee74c53f191a028 |
| 8-8 稼働記録 | `docs/08-infra/operation.md` | e8e888d6c8b36be3761af1e61ee74c53f191a028 |

## 機械チェック結果

- 実行日時: 2026-12-30T18:46:08.468Z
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

- 重大度: 低
  - 場所: `docs/08-infra/architecture.md:60`、`docs/08-infra/architecture.md:67`（「非機能要件との対応」の表）
  - 次の段階への影響: なし（NFR の網羅と記入の形式は機械チェックで合格。読みやすさの指摘）
  - 確かめた事実: 構成に対応するリソースが無い非機能要件の対応欄に、`段階 10（負荷試験の上限で、構成に対応するリソースは無い）`・`段階 11（個人情報を扱わない前提で、構成に対応するリソースは無く、評価は段階 11）` のように「段階 n（理由）」の形で書かれた行と、「環境とデプロイ方式」で書かれた行が混在する。どちらも 8-1 の記入の規定（`RES-<n>` ／「環境とデプロイ方式」／「段階 n（理由）」のいずれか）に沿っており、形式違反ではない。基準を一貫させると読み手が追いやすいが、修正は必須ではない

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
