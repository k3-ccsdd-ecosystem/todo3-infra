// 負荷試験スクリプト TST-5（小項目 10-3）。要件 NFR-3 / SLI-1（FE のタスク一覧の画面の表示時間）。
// 稼働環境の URL と実行の ID は環境変数で受け取り、スクリプトに書かない。
// SLI-1 の計測の NRQL は FE の画面の表示（PageView）を見る。PageView は、ブラウザが FE の画面を開き
// ブラウザエージェントが計測して初めて生じる。HTTP の要求だけでは生じないため、k6 の組み込みの
// ブラウザ（chromium）で FE の画面を開いて負荷を掛け、計測の NRQL が見るデータ（PageView）を生じさせる。
// 画面の表示は API-1（GET /todos）でタスク一覧を取得する。読み取りだけで、データを作らない（試験のデータを残さない）。
// 件数の NRQL（PageView）が、tst を付けて送る目印の HTTP 要求の数に届くことで、SLI の取り込みの完了を待つ。
// 目印の要求は、操作 API-1（BE の GET /todos）へ 1 反復 1 回だけ送り、ブラウザの要求には tst を付けない
// （件数と要求の数を一致させる）。目印の要求の後（反復の終わり）にページを閉じる。
// 不具合 TST-5「未計測」への直し: 画面を開いた直後にページを閉じると、ブラウザエージェントが PageView の
// ビーコンを送る前にページが終わり、PageView が取り込まれず件数が目印の要求の数に届かない（未計測）。
// ページを閉じる前に待って、ブラウザエージェントが PageView を送る時間を作る。反復は 3 回に抑え、待ちを入れても
// maxDuration 55 秒に収める（3 反復 + 目印の要求 3 回 = 6 回で総リクエスト数の上限 300 以下）。
import { browser } from 'k6/browser';
import http from 'k6/http';
import { check, sleep } from 'k6';

const FE = (__ENV.FE_URL || '').replace(/\/+$/, '');
const BE = (__ENV.BE_URL || '').replace(/\/+$/, '');

export const options = {
  scenarios: {
    load: {
      executor: 'shared-iterations',
      vus: 1,
      iterations: 3,
      maxDuration: '55s',
      gracefulStop: '5s',
      options: {
        browser: { type: 'chromium' },
      },
    },
  },
  thresholds: {
    'checks{tst:TST-5}': ['rate==1'],
    http_reqs: [{ threshold: 'count<=300', abortOnFail: true }],
  },
};

export default async function () {
  const tag = 'TST-5';
  // ブラウザで FE の画面を開き、SLI-1 の PageView を生じさせる（ブラウザの要求には tst を付けない）
  const page = await browser.newPage();
  try {
    const res = await page.goto(FE + '/', { waitUntil: 'networkidle' });
    const shown = res !== null && res.status() === 200;
    check(res, { 'TST-5 FE の画面が表示される（PageView を生じる）': () => shown }, { tst: tag });
    // ページを閉じる前に待ち、ブラウザエージェントが PageView のビーコンを送る時間を作る（未計測を防ぐ）
    sleep(5);
    // PageView を生じた後に、操作 API-1（BE の GET /todos）へ tst を付けた目印の要求を 1 回送る。
    // 件数の NRQL（PageView の数）がこの要求の数に届くことで、計測の取り込みの完了を待つ
    const mark = http.get(BE + '/todos', { tags: { tst: tag } });
    check(mark, { 'TST-5 計測の目印の要求が応答する': (r) => r.status === 200 }, { tst: tag });
  } finally {
    // 目印の要求の後（反復の終わり）にページを閉じる
    await page.close();
  }
}
