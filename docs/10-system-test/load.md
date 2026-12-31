# 負荷試験シナリオ: 個人用 ToDo アプリ

## 参照元

- `docs/10-system-test/inputs.md`
- `docs/07-nfr/requirements.md`
- `docs/09-observability/sli.md`
- （入力）4-5 openapi.yaml
- （入力）1-6 制約一覧

## 上限

| 項目 | 上限 | 出所 |
|---|---|---|
| 同時数 | 1 VU | NFR-5 |
| 時間 | 60 秒 | NFR-5 |
| 総リクエスト数 | 300 回 | NFR-5 |

## シナリオ

| ID | 要件 | SLI | 操作 | 負荷 | 計測の NRQL | 件数の NRQL | 合格の条件 |
|---|---|---|---|---|---|---|---|
| TST-5 | NFR-3 | SLI-1 | API-1 | shared-iterations、3 反復、1 VU、maxDuration 55 秒 + gracefulStop 5 秒。ブラウザ（chromium）で FE の画面を開き、ブラウザエージェントが PageView を送るのを待ってから、API-1（BE の GET /todos）の目印の要求を 1 回送り、その後（反復の終わり）にページを閉じる。反復 3 回 + 目印の要求 3 回 = 6 回で総リクエスト数 300 以下。読み取りだけで試験のデータを作らない | `SELECT max(duration) FROM PageView WHERE appName = 'todo3-fe'` | `SELECT count(*) FROM PageView WHERE appName = 'todo3-fe'` | `<= 3` |
| TST-6 | NFR-4 | SLI-2 | API-1 | constant-arrival-rate、1 req/s、50 秒、1 VU | `SELECT max(duration) FROM Transaction WHERE appName = 'todo3-be' AND request.method = 'GET' AND request.uri = '/todos'` | `SELECT count(*) FROM Transaction WHERE appName = 'todo3-be' AND request.method = 'GET' AND request.uri = '/todos'` | `<= 1` |

## リソース使用量

| 項目 | 計測の NRQL |
|---|---|
| BE のホストの CPU 使用率 | `SELECT max(cpuPercent) FROM SystemSample` |
| BE のホストのメモリ使用率 | `SELECT max(memoryUsedPercent) FROM SystemSample` |
