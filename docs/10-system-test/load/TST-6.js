// 負荷試験スクリプト TST-6（小項目 10-3）。要件 NFR-4 / SLI-2（BE のタスク一覧の取得の応答時間）。
// 稼働環境の URL と実行の ID は環境変数で受け取り、スクリプトに書かない。
// API-1（GET /todos）に負荷を掛け、SLI-2 の実測を APM の Transaction で行う（計測の NRQL）。
// 操作は GET /todos の読み取りだけで、データを作らない（試験のデータを残さない）。
import http from 'k6/http';
import { check } from 'k6';

const BE = (__ENV.BE_URL || '').replace(/\/+$/, '');

export const options = {
  scenarios: {
    load: {
      executor: 'constant-arrival-rate',
      rate: 1,
      timeUnit: '1s',
      duration: '50s',
      preAllocatedVUs: 1,
      maxVUs: 1,
      gracefulStop: '5s',
    },
  },
  thresholds: {
    'checks{tst:TST-6}': ['rate==1'],
    http_reqs: [{ threshold: 'count<=300', abortOnFail: true }],
  },
};

export default function () {
  const tag = 'TST-6';
  const res = http.get(BE + '/todos', { tags: { tst: tag } });
  check(res, { 'TST-6 タスク一覧の取得が 200': (r) => r.status === 200 }, { tst: tag });
}
