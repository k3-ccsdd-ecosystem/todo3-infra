# Runbook: 個人用 ToDo アプリ

## 参照元

- `docs/09-observability/alerts.md`
- `docs/09-observability/sli.md`
- `docs/09-observability/operations.md`

## 初動

### 初動: ALT-1 FE のタスク一覧の表示時間の超過

- 見るもの: SLI-1 FE のタスク一覧の画面の表示時間（ブラウザエージェントで計測。`SELECT max(duration) FROM PageView WHERE appName = 'todo3-fe'`）
- 初動: 所有者が New Relic のブラウザアプリ todo3-fe で、しきい値（3 秒）を超えた PageView の表示時間とその内訳（BE の応答時間、FE の配信）を確かめ、どこで時間がかかっているかを切り分ける。BE の応答が原因なら ALT-2 の初動を行う
- 回復の確かめ方: SLI-1 の `max(duration)` が 3 秒以内に戻ることを確かめる
- 連絡: なし（運用の担当が所有者 1 人で、エスカレーションの連絡先が無い）

### 初動: ALT-2 BE のタスク一覧の取得の応答時間の超過

- 見るもの: SLI-2 BE のタスク一覧の取得の応答時間（APM エージェントで計測。`SELECT max(duration) FROM Transaction WHERE appName = 'todo3-be' AND request.method = 'GET' AND request.uri = '/todos'`）
- 初動: 所有者が New Relic の APM todo3-be で、GET /todos のトランザクションの応答時間とその内訳（アプリの処理、データベースのアクセス）を確かめる。BE のホストの負荷（CPU、メモリ）を Infrastructure エージェントで確かめる
- 回復の確かめ方: SLI-2 の `max(duration)` が 1 秒以内に戻ることを確かめる
- 連絡: なし（運用の担当が所有者 1 人で、エスカレーションの連絡先が無い）

### 初動: ALT-3 BE のヘルスチェックの外形監視の失敗

- 見るもの: SLI-3 BE のヘルスチェックの外形監視の成否（Synthetics の ping で計測。`SELECT filter(count(*), WHERE result != 'SUCCESS') FROM SyntheticCheck WHERE monitorName = 'todo3-be-health'`）
- 初動: 所有者が BE が応答しているかを確かめ、止まっていれば Systems Manager で BE のインスタンスの app ユニットを再開する（`systemctl start app`。コマンドの形は README の BE の停止と再開のコマンド）。ユニットが起動しないときは、ログ（`journalctl -u app`）で原因を確かめる
- 回復の確かめ方: SLI-3 の成功以外の件数が 0 に戻り、Synthetics の監視が SUCCESS を返すことを確かめる
- 連絡: なし（運用の担当が所有者 1 人で、エスカレーションの連絡先が無い）

### 初動: ALT-4 New Relic の当月のデータ取り込み量の超過

- 見るもの: SLI-4 New Relic の当月のデータ取り込み量（New Relic の使用量で計測。`SELECT latest(GigabytesIngested) FROM NrMTDConsumption WHERE productLine = 'DataPlatform'`）
- 初動: 所有者が New Relic の使用量で、当月のデータ取り込み量と内訳（どのデータ種別が多いか）を確かめ、取り込みを減らす（ログの転送量やサンプリングの見直し）か無料枠の扱いを判断する
- 回復の確かめ方: 取り込み量が無料枠内に戻ること、または翌月に当月の累計がリセットされることを確かめる
- 連絡: なし（運用の担当が所有者 1 人で、エスカレーションの連絡先が無い）
