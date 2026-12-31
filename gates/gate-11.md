# GATE-11: 評価承認

## 対象

| 成果物 | パス | コミット |
|---|---|---|
| 11-1 脅威一覧 | `docs/11-security-cost/threats.md` | 5c151093fede000ad48c9c495b3910e57bd904f1 |
| 11-2 対策一覧 | `docs/11-security-cost/countermeasures.md` | 5c151093fede000ad48c9c495b3910e57bd904f1 |
| 11-3 コスト見積 | `docs/11-security-cost/cost.md` | 5c151093fede000ad48c9c495b3910e57bd904f1 |
| 11-4 判断記録 | `docs/11-security-cost/decisions.md` | 5c151093fede000ad48c9c495b3910e57bd904f1 |
| 11-4 脆弱性スキャンの除外 | `.trivyignore.yaml` | 5c151093fede000ad48c9c495b3910e57bd904f1 |
| 11-5 依頼の一覧 | `docs/11-security-cost/requests.md` | 5c151093fede000ad48c9c495b3910e57bd904f1 |
| 11-7 再試験結果 | `docs/11-security-cost/retest.md` | 5c151093fede000ad48c9c495b3910e57bd904f1 |
| 11-8 評価レポート | `docs/11-security-cost/evaluation.md` | 5c151093fede000ad48c9c495b3910e57bd904f1 |

## 機械チェック結果

- 実行日時: 2026-12-31T14:18:13.935Z
- ツール: gate-checker 0.1.0
- 結果: 合格
- 生データ: `gates/gate-11.result.json`

| 検査 | 結果 | 指摘 |
|---|---|---|
| 前の段階 | 合格 | なし |
| 7-2 入力記録 | 合格 | 警告: 5-7 実行環境要件（todo3-be の `docs/05-backend/runtime-requirements.md`）が固定コミットの後に main で変化（1 件。最新: 25fb45a） |
| 10-1 入力記録 | 合格 | 警告: 6-4 E2E 結果（todo3-fe の `docs/06-integration/e2e-results.md`）が固定コミットの後に main で変化（2 件。最新: fb1b97e） |
| 11-1 脅威一覧 | 合格 | なし |
| 11-2 対策一覧 | 合格 | なし |
| 11-2 案の指摘がスキャンの指摘と合う | 合格 | なし |
| 11-3 コスト見積 | 合格 | なし |
| 11-4 判断記録 | 合格 | なし |
| 11-4 選んだ案が対策一覧にある | 合格 | なし |
| 11-4 脆弱性スキャンの除外 | 合格 | なし |
| 11-5 依頼の一覧 | 合格 | なし |
| 11-6 対策のモジュール | 合格 | なし |
| 11-7 再試験結果 | 合格 | なし |
| 11-8 評価レポート | 合格 | なし |
| 11-8 対策の Issue と PR | 合格 | なし |
| ID の形式 | 合格 | なし |
| ID の重複 | 合格 | なし |
| ID 参照の解決 | 合格 | なし |
| 全リソースが要素にある | 合格 | なし |
| 全脅威が検討の結果にある | 合格 | なし |
| 全スキャンの指摘に脅威 | 合格 | なし |
| 全脅威に対策の行 | 合格 | なし |
| 全リソースに見積 | 合格 | なし |
| 全コスト上限に比較 | 合格 | なし |
| 全脅威に判断 | 合格 | なし |
| 全シナリオに再試験 | 対象外 | `docs/11-security-cost/retest.md` の節「対策の適用」が「なし」 |
| 全脅威がレポートにある | 合格 | なし |

### AI レビューの所見

指摘なし

## 人の判定

- 判定: Go
- 判定者: kokko333
- 日付: 2026-12-31
- 条件: なし
- 理由: 機械チェックは合格で、AI レビューの指摘は無い。全脅威に判断があり、対策を採った THR-3 は実装済み、THR-6 は見送り、ほかは受容。コスト見積の合計 15.53 USD は、上限（NFR-29 の月 20 USD。変更の Issue https://github.com/k3-ccsdd-ecosystem/todo3-spec/issues/10 で変えた）の内。適用された予算は、名前 todo3-monthly、上限 月 15 USD、通知は実績が 80% と 100% を超えたときと予測が 100% を超えたときで、コスト見積の予算アラートの行と同じ。予算と費用の実績は、判定者の承認（2026-12-31）で、Claude のセッションが読むだけの aws コマンドで確かめた（AWS の画面では確かめていない）。運用で行う対策は無い。警告 2 件（be の 5-7 実行環境要件と fe の 6-4 E2E 結果の固定先の更新）は、段階 8 の判定の条件の Issue https://github.com/k3-ccsdd-ecosystem/todo3-infra/issues/10 で受け取る。判定者 kokko333 が 2026-12-30 に事前に承認した範囲の判定を、Claude のセッションが判定者に代わって渡した

## 引き渡し物

| 引き渡し物 | パス | 受け取る段階 |
|---|---|---|
| 脅威一覧 | `docs/11-security-cost/threats.md` | 段階 12、見直し |
| 判断記録 | `docs/11-security-cost/decisions.md` | 段階 12、見直し |
| コスト見積 | `docs/11-security-cost/cost.md` | 段階 12 |
| 評価レポート（脅威、対策、コスト、見直し周期） | `docs/11-security-cost/evaluation.md` | 段階 12（リリース計画） |
| 脆弱性スキャンの除外 | `.trivyignore.yaml` | 運用（期限で見直しを促す） |
| IaC コード（対策と予算アラート） | `controls/` | 段階 12 |
