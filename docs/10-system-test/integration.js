// 外部結合試験スクリプト（小項目 10-2）。
// 稼働環境の URL と実行の ID は環境変数で受け取り、スクリプトに書かない。
// 1 VU・1 反復でシナリオ TST-1〜TST-4 を順に行い、各シナリオで
//   1. FE_URL が HTML を返し、その HTML が読むスクリプトに BE_URL があること
//   2. Origin を FE_URL にした BE_URL への要求を CORS が FE_URL に許可すること
//   3. 確かめる受け入れ条件の操作と、続く一覧の取得で結果
// を確かめる。作ったデータは終わりに削除する（API-4 が契約にある）。
import http from 'k6/http';
import { check } from 'k6';

const FE = (__ENV.FE_URL || '').replace(/\/+$/, '');
const BE = (__ENV.BE_URL || '').replace(/\/+$/, '');
// この実行で作ったデータの印。前の実行の残りと見分ける
const MARKER = 'ccsdd-test ' + (__ENV.RUN_ID || '');

export const options = {
  scenarios: {
    integration: {
      executor: 'per-vu-iterations',
      vus: 1,
      iterations: 1,
      maxDuration: '5m',
    },
  },
  thresholds: {
    'checks{tst:TST-1}': ['rate==1'],
    'checks{tst:TST-2}': ['rate==1'],
    'checks{tst:TST-3}': ['rate==1'],
    'checks{tst:TST-4}': ['rate==1'],
  },
};

// 1. FE が HTML を返し、その HTML が読むスクリプトに BE_URL があること
function feLoadsBe(tag) {
  const params = { tags: { tst: tag } };
  const res = http.get(FE + '/', params);
  const isHtml = res.status === 200 && /<html|<!doctype html/i.test(res.body || '');
  check(res, { [tag + ' FE_URL が HTML を返す']: () => isHtml }, { tst: tag });

  const srcs = [];
  const re = /<script[^>]+src=["']([^"']+)["']/gi;
  let m;
  while ((m = re.exec(res.body || '')) !== null) {
    srcs.push(m[1]);
  }
  let beInScript = false;
  for (let i = 0; i < srcs.length; i++) {
    const src = srcs[i];
    const url = src.indexOf('http') === 0 ? src : FE + (src.indexOf('/') === 0 ? '' : '/') + src;
    const s = http.get(url, params);
    if (s.status === 200 && (s.body || '').indexOf(BE) !== -1) {
      beInScript = true;
      break;
    }
  }
  check(null, { [tag + ' FE の読むスクリプトに BE_URL がある']: () => beInScript }, { tst: tag });
}

// 2. Origin を FE_URL にした BE_URL への要求を CORS が FE_URL に許可すること
function corsAllowsFe(tag) {
  const res = http.get(BE + '/todos', { headers: { Origin: FE }, tags: { tst: tag } });
  const allow = res.headers['Access-Control-Allow-Origin'];
  check(res, { [tag + ' BE の CORS が FE_URL を許可する']: () => allow === FE || allow === '*' }, { tst: tag });
}

function createTask(title, tag) {
  return http.post(BE + '/todos', JSON.stringify({ todoTitle: title }), {
    headers: { 'Content-Type': 'application/json' },
    tags: { tst: tag },
  });
}

function listTitles(tag) {
  const res = http.get(BE + '/todos', { tags: { tst: tag } });
  let arr = [];
  try { arr = res.json(); } catch (e) { arr = []; }
  return { res: res, arr: Array.isArray(arr) ? arr : [] };
}

// TST-1 US-1-AC1: 追加済みのタスクが一覧に表示される
function tst1() {
  const tag = 'TST-1';
  feLoadsBe(tag);
  corsAllowsFe(tag);
  const t1 = MARKER + ' US-1 牛乳を買う';
  const t2 = MARKER + ' US-1 部屋を掃除する';
  const r1 = createTask(t1, tag);
  const r2 = createTask(t2, tag);
  check(r1, { 'TST-1 1 件目の作成が 201': (r) => r.status === 201 }, { tst: tag });
  check(r2, { 'TST-1 2 件目の作成が 201': (r) => r.status === 201 }, { tst: tag });
  const list = listTitles(tag);
  const titles = list.arr.map((x) => x.todoTitle);
  check(list.res, {
    'TST-1 一覧に作成した 2 件が表示される': () => titles.indexOf(t1) !== -1 && titles.indexOf(t2) !== -1,
  }, { tst: tag });
}

// TST-2 US-2-AC2: 既にタスクがあるときに追加しても既存のタスクが残る
function tst2() {
  const tag = 'TST-2';
  feLoadsBe(tag);
  corsAllowsFe(tag);
  const existing = MARKER + ' US-2 既存のタスク';
  const added = MARKER + ' US-2 追加のタスク';
  const re = createTask(existing, tag);
  check(re, { 'TST-2 既存のタスクの作成が 201': (r) => r.status === 201 }, { tst: tag });
  const ra = createTask(added, tag);
  check(ra, { 'TST-2 追加のタスクの作成が 201': (r) => r.status === 201 }, { tst: tag });
  const list = listTitles(tag);
  const titles = list.arr.map((x) => x.todoTitle);
  check(list.res, {
    'TST-2 追加後も既存と追加の両方が一覧に残る': () => titles.indexOf(existing) !== -1 && titles.indexOf(added) !== -1,
  }, { tst: tag });
}

// TST-3 US-3-AC1: 未完了のタスクを完了にすると完了の状態になる
function tst3() {
  const tag = 'TST-3';
  feLoadsBe(tag);
  corsAllowsFe(tag);
  const title = MARKER + ' US-3 完了にするタスク';
  const rc = createTask(title, tag);
  check(rc, { 'TST-3 タスクの作成が 201': (r) => r.status === 201 }, { tst: tag });
  let created = {};
  try { created = rc.json(); } catch (e) { created = {}; }
  const id = created.id;
  const rp = http.patch(BE + '/todos/' + id, JSON.stringify({ done: true }), {
    headers: { 'Content-Type': 'application/json' },
    tags: { tst: tag },
  });
  check(rp, { 'TST-3 完了への更新が 200': (r) => r.status === 200 }, { tst: tag });
  const list = listTitles(tag);
  const found = list.arr.filter((x) => x.id === id)[0];
  check(list.res, {
    'TST-3 一覧で対象タスクが完了の状態で表示される': () => found !== undefined && found.done === true,
  }, { tst: tag });
}

// TST-4 US-4-AC2: 複数のタスクのうち 1 件だけを削除する
function tst4() {
  const tag = 'TST-4';
  feLoadsBe(tag);
  corsAllowsFe(tag);
  const keep = MARKER + ' US-4 残すタスク';
  const del = MARKER + ' US-4 削除するタスク';
  const rk = createTask(keep, tag);
  const rd = createTask(del, tag);
  check(rk, { 'TST-4 残すタスクの作成が 201': (r) => r.status === 201 }, { tst: tag });
  check(rd, { 'TST-4 削除するタスクの作成が 201': (r) => r.status === 201 }, { tst: tag });
  let dj = {};
  try { dj = rd.json(); } catch (e) { dj = {}; }
  const rdel = http.del(BE + '/todos/' + dj.id, null, { tags: { tst: tag } });
  check(rdel, { 'TST-4 削除が 204': (r) => r.status === 204 }, { tst: tag });
  const list = listTitles(tag);
  const titles = list.arr.map((x) => x.todoTitle);
  check(list.res, {
    'TST-4 削除したタスクが消え、残したタスクが一覧に残る': () => titles.indexOf(del) === -1 && titles.indexOf(keep) !== -1,
  }, { tst: tag });
}

export default function () {
  tst1();
  tst2();
  tst3();
  tst4();
}

// 作ったデータだけを消す。印 ccsdd-test を名前に含むデータ（前の実行の残りを含む）を削除する
export function teardown() {
  const res = http.get(BE + '/todos');
  let arr = [];
  try { arr = res.json(); } catch (e) { arr = []; }
  if (!Array.isArray(arr)) {
    return;
  }
  for (let i = 0; i < arr.length; i++) {
    const t = arr[i];
    if (t && typeof t.todoTitle === 'string' && t.todoTitle.indexOf('ccsdd-test') !== -1) {
      http.del(BE + '/todos/' + t.id);
    }
  }
}
