# 発報試験結果: 個人用 ToDo アプリ

## 参照元

- `docs/09-observability/alerts.md`
- `docs/09-observability/runbook.md`

## 試験

| アラート | 方法 | 発報の操作 | 通知の受信 | 戻した確認 | 結果 |
|---|---|---|---|---|---|
| ALT-1 | しきい値の一時変更 | https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52822632824 | 2026-12-30T19:40:00Z、kokko333、渡した人: kokko333（代行） | https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52900845590（試験のしきい値の変数なし） | 合格 |
| ALT-2 | しきい値の一時変更 | https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52822632824 | 2026-12-30T19:40:00Z、kokko333、渡した人: kokko333（代行） | https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52900845590（試験のしきい値の変数なし） | 合格 |
| ALT-3 | BE の停止 | 2026-12-30T19:38:57Z | 2026-12-30T19:48:00Z、kokko333、渡した人: kokko333（代行） | 2026-12-31T04:21:58Z、SLI の回復を確かめた | 合格 |
| ALT-4 | しきい値の一時変更 | https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52822632824 | 2026-12-30T22:30:00Z、kokko333、渡した人: kokko333（代行） | https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52900845590（試験のしきい値の変数なし） | 合格 |
