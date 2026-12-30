# アラート一覧: 個人用 ToDo アプリ

## 参照元

- `docs/09-observability/sli.md`
- `docs/09-observability/operations.md`

## 通知

| 通知 | 種類 | 値の置き場 | 受ける人 |
|---|---|---|---|
| 所有者のメール | メール | ALERT_EMAIL | kokko333 |

## アラート

| ID | アラート | SLI | 条件 | しきい値 | 評価の窓 | 通知 | モジュール |
|---|---|---|---|---|---|---|---|
| ALT-1 | FE のタスク一覧の表示時間の超過 | SLI-1 | FE のタスク一覧の画面の表示時間の最大値がしきい値を超える | 3 秒を超える | 5 分 | 所有者のメール | `observability/monitoring/` |
| ALT-2 | BE のタスク一覧の取得の応答時間の超過 | SLI-2 | BE のタスク一覧の取得の応答時間の最大値がしきい値を超える | 1 秒を超える | 5 分 | 所有者のメール | `observability/monitoring/` |
| ALT-3 | BE のヘルスチェックの外形監視の失敗 | SLI-3 | ヘルスチェックの外形監視の成功以外の結果が続く | 成功以外が 1 件以上 | 5 分 | 所有者のメール | `observability/monitoring/` |
| ALT-4 | New Relic の当月のデータ取り込み量の超過 | SLI-4 | New Relic の当月のデータ取り込み量がしきい値を超える | 無料枠（100 GB）を超える | 60 分 | 所有者のメール | `observability/monitoring/` |
