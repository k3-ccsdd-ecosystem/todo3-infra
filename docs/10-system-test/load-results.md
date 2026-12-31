# 負荷試験結果: 個人用 ToDo アプリ

## 参照元

- `docs/10-system-test/load.md`
- `docs/10-system-test/inputs.md`

## 結果

| シナリオ | SLI | 実測値 | 合格の条件 | 件数 | k6 の参考の値 | 実行の URL | 結果 |
|---|---|---|---|---|---|---|---|
| TST-5 | SLI-1 | 1.732 | `<= 3` | 3 / 3 | 要求 3、失敗の割合 0、p95 212.573 ms、最大 214.261 ms | https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52931261265 | 合格 |
| TST-6 | SLI-2 | 0.00129129 | `<= 1` | 51 / 51 | 要求 51、失敗の割合 0、p95 310.674 ms、最大 316.927 ms | https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52906127093 | 合格 |

## リソース使用量

| シナリオ | 項目 | 値 | 実行の URL |
|---|---|---|---|
| TST-5 | BE のホストの CPU 使用率 | 3.6108324974926735 | https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52931261265 |
| TST-5 | BE のホストのメモリ使用率 | 46.74646838876387 | https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52931261265 |
| TST-6 | BE のホストの CPU 使用率 | 4.0080160320633444 | https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52906127093 |
| TST-6 | BE のホストのメモリ使用率 | 45.90709573639763 | https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52906127093 |

## 実行の履歴

| 実行の URL | シナリオ | 日時 | fe | be | 結果 |
|---|---|---|---|---|---|
| https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52905391509 | TST-5 | 2026-12-31 05:01 | e2c174a0f7582ccf6d6877890a0707bfd3f8196d | e534425673ad62c82bc6739c087b9304f4591728 | 未計測 |
| https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52906127093 | TST-6 | 2026-12-31 05:07 | e2c174a0f7582ccf6d6877890a0707bfd3f8196d | e534425673ad62c82bc6739c087b9304f4591728 | 合格 |
| https://github.com/k3-ccsdd-ecosystem/todo3-infra/actions/runs/52931261265 | TST-5 | 2026-12-31 08:26 | e2c174a0f7582ccf6d6877890a0707bfd3f8196d | e534425673ad62c82bc6739c087b9304f4591728 | 合格 |
