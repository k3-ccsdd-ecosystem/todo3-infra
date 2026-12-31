# GATE-10: 試験完了

## 対象

| 成果物 | パス | コミット |
|---|---|---|
| 10-1 入力記録 | `docs/10-system-test/inputs.md` | aebd23a12f2f0db3de63583389fbdaf60c6e6fd3 |
| 10-2 外部結合試験シナリオ | `docs/10-system-test/integration.md` | aebd23a12f2f0db3de63583389fbdaf60c6e6fd3 |
| 10-2 外部結合試験のスクリプト | `docs/10-system-test/integration.js` | aebd23a12f2f0db3de63583389fbdaf60c6e6fd3 |
| 10-3 負荷試験シナリオ | `docs/10-system-test/load.md` | aebd23a12f2f0db3de63583389fbdaf60c6e6fd3 |
| 10-3 負荷試験のスクリプト | `docs/10-system-test/load/` | aebd23a12f2f0db3de63583389fbdaf60c6e6fd3 |
| 10-4 外部結合試験結果 | `docs/10-system-test/integration-results.md` | aebd23a12f2f0db3de63583389fbdaf60c6e6fd3 |
| 10-5 負荷試験結果 | `docs/10-system-test/load-results.md` | aebd23a12f2f0db3de63583389fbdaf60c6e6fd3 |
| 10-6 不具合の一覧 | `docs/10-system-test/defects.md` | aebd23a12f2f0db3de63583389fbdaf60c6e6fd3 |

## 機械チェック結果

- 実行日時: 2026-12-31T08:41:42.644Z
- ツール: gate-checker 0.1.0
- 結果: 合格
- 生データ: `gates/gate-10.result.json`

| 検査 | 結果 | 指摘 |
|---|---|---|
| 前の段階 | 合格 | なし |
| 10-1 試験の対象（8-8 のデプロイと 10-1 の固定先） | 合格 | なし |
| 10-1 入力記録 | 合格 | なし |
| 10-2 外部結合試験シナリオ | 合格 | なし |
| 10-3 負荷試験シナリオ | 合格 | なし |
| 10-4 外部結合試験結果 | 合格 | なし |
| 10-5 負荷試験結果 | 合格 | なし |
| 10-6 不具合の一覧 | 合格 | なし |
| ID の形式 | 合格 | なし |
| ID の重複 | 合格 | なし |
| ID 参照の解決 | 合格 | なし |
| 全 MVP ストーリーに外部結合試験 | 合格 | なし |
| 全性能目標に負荷試験 | 合格 | なし |
| 全外部結合試験シナリオに結果 | 合格 | なし |
| 全負荷試験シナリオに結果 | 合格 | なし |
| 外部結合試験の全不合格に不具合の行 | 合格 | なし |
| 負荷試験の全不合格に不具合の行 | 合格 | なし |
| 負荷試験の全未計測に不具合の行 | 合格 | なし |
| 解消の行の結果が合格 | 合格 | なし |
| 外部結合試験の受け入れ条件が、そのストーリーのもの | 合格 | なし |
| 負荷試験の SLI が要件の SLI | 合格 | なし |

### AI レビューの所見

- 重大度: 低
  - 場所: `docs/10-system-test/integration.md`:20-23
  - 反する規則か入力か次の段階への影響: `language.md` の「一文に一つの事柄を書く」。体裁の観点で、次の段階・製品の振る舞いには影響しない
  - 場所で確かめた事実: 各シナリオの「確かめること」が 1 セル内に 3 つの確認事項（FE の HTML・CORS・操作と一覧）を句点で連ね、TST-1 では約 110 字の長文になっている。内容は stage-10 の該当箇所の 3 点に対応し、過不足はない

## 人の判定

- 判定: {{Go / 条件付き Go / 保留 / No-Go}}
- 判定者: {{GitHub アカウント}}
- 日付: {{YYYY-MM-DD}}
- 条件: {{条件付き Go の条件、なければ「なし」}}
- 理由: {{判定の理由}}

## 引き渡し物

| 引き渡し物 | パス | 受け取る段階 |
|---|---|---|
| 入力記録（段階 10） | `docs/10-system-test/inputs.md` | 段階 11 |
| 外部結合試験シナリオ | `docs/10-system-test/integration.md` | 段階 11（対策の後の再試験） |
| 外部結合試験のスクリプト | `docs/10-system-test/integration.js` | 段階 11（対策の後の再試験） |
| 負荷試験シナリオ | `docs/10-system-test/load.md` | 段階 11（対策の後の再試験） |
| 負荷試験のスクリプト | `docs/10-system-test/load/` | 段階 11（対策の後の再試験） |
| 外部結合試験結果 | `docs/10-system-test/integration-results.md` | 段階 11 |
| 負荷試験結果（SLI の実測値、リソース使用量） | `docs/10-system-test/load-results.md` | 段階 11（コストの見積の実測使用量） |
| 不具合の一覧 | `docs/10-system-test/defects.md` | 段階 12 |
