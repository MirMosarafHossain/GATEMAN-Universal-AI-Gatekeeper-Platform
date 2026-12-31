import test from 'node:test';
import assert from 'node:assert/strict';
import { spawn } from 'node:child_process';
import { setTimeout as delay } from 'node:timers/promises';

test('health endpoint returns development scaffold status', async (t) => {
  const port = 3317;
  const child = spawn(process.execPath, ['apps/server/server.js'], { env: { ...process.env, PORT: String(port), HOST: '127.0.0.1' }, stdio: 'ignore' });
  t.after(() => child.kill());
  let response;
  for (let i = 0; i < 30; i++) {
    try { response = await fetch(`http://127.0.0.1:${port}/api/health`); break; }
    catch { await delay(100); }
  }
  assert.ok(response, 'server did not start');
  assert.equal(response.status, 200);
  const json = await response.json();
  assert.equal(json.status, 'ok');
  assert.equal(json.physical_hardware_connected, false);
});
