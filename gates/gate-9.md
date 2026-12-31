# GATE-9: 可観測性承認

## 対象

| 成果物 | パス | コミット |
|---|---|---|
| 9-1 運用設計書 | `docs/09-observability/operations.md` | f775fbc9662448745c8095819086e15561770597 |
| 9-2 SLI 定義 | `docs/09-observability/sli.md` | f775fbc9662448745c8095819086e15561770597 |
| 9-3 アラート一覧 | `docs/09-observability/alerts.md` | f775fbc9662448745c8095819086e15561770597 |
| 9-4 計装の依頼の一覧 | `docs/09-observability/requests.md` | f775fbc9662448745c8095819086e15561770597 |
| 9-7 Runbook | `docs/09-observability/runbook.md` | f775fbc9662448745c8095819086e15561770597 |
| 9-7 発報試験結果 | `docs/09-observability/alert-tests.md` | f775fbc9662448745c8095819086e15561770597 |

## 機械チェック結果

- 実行日時: 2026-12-31T13:24:54.698Z
- ツール: gate-checker 0.1.0
- 結果: 合格
- 生データ: `gates/gate-9.result.json`

| 検査 | 結果 | 指摘 |
|---|---|---|
| 前の段階 | 合格 | なし |
| 7-2 入力記録 | 合格 | 警告 1 件。5-7 実行環境要件（k3-ccsdd-ecosystem/todo3-be の `docs/05-backend/runtime-requirements.md`）が、固定したコミットの後に main で変わっている（最新: 25fb45a） |
| 9-1 運用設計書 | 合格 | なし |
| 9-2 SLI 定義 | 合格 | なし |
| 9-3 アラート一覧 | 合格 | なし |
| 9-4 計装の依頼の一覧 | 合格 | なし |
| 9-7 Runbook | 合格 | なし |
| 9-7 発報試験結果 | 合格 | なし |
| ID の形式 | 合格 | なし |
| ID の重複 | 合格 | なし |
| ID 参照の解決 | 合格 | なし |
| 全非機能要件に区分 | 合格 | なし |
| 全目標値に SLI | 合格 | なし |
| 全 SLI にアラート | 合格 | なし |
| 全アラートに Runbook | 合格 | なし |
| 全アラートに発報試験 | 合格 | なし |

### AI レビューの所見

指摘なし

## 人の判定

- 判定: Go
- 判定者: kokko333
- 日付: 2026-12-31
- 条件: なし
- 理由: 再判定の契機は、制約 CST-5 の予算上限の変更（変更の Issue https://github.com/k3-ccsdd-ecosystem/todo3-spec/issues/10 ）と、段階 8 の再判定（ https://github.com/k3-ccsdd-ecosystem/todo3-infra/pull/25 ）。段階 9 の成果物は予算上限の値を持たないので、作り直していない。機械チェックは合格で、AI レビューの指摘は無い。警告の、be の 5-7 実行環境要件の固定先の更新は、段階 8 の判定の条件の Issue https://github.com/k3-ccsdd-ecosystem/todo3-infra/issues/10 で受け取る。判定者 kokko333 が 2026-12-30 に事前に承認した範囲の判定を、Claude のセッションが判定者に代わって渡した

## 引き渡し物

| 引き渡し物 | パス | 受け取る段階 |
|---|---|---|
| 運用設計書 | `docs/09-observability/operations.md` | 段階 12（リリース計画の運用の体制） |
| SLI 定義 | `docs/09-observability/sli.md` | 段階 10（負荷試験で計測する SLI） |
| アラート一覧 | `docs/09-observability/alerts.md` | 段階 10、段階 11（脅威への対策の検知） |
| Runbook | `docs/09-observability/runbook.md` | 段階 12 |
| 発報試験結果 | `docs/09-observability/alert-tests.md` | 段階 12 |
| IaC コード（監視の設定） | `observability/` | 段階 10（ダッシュボードでの実測） |
