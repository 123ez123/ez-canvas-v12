import assert from 'node:assert/strict';
import test from 'node:test';
import { clearApiConfig, fetchApiConfigFromServer } from '../../source/api/configApi.js';

test('web config migrates a saved provider key and reloads it from secure settings', async () => {
  let config = { providers: { runninghub: { apiUrl: 'https://www.runninghub.cn', apiKey: 'synthetic-test-key' } } };
  const secure = {};
  const originalFetch = globalThis.fetch;
  globalThis.fetch = async (url, options = {}) => {
    const path = String(url);
    const body = options.body ? JSON.parse(options.body) : {};
    let result;
    if (path === '/api/config' && options.method === 'GET') result = config;
    else if (path === '/api/config' && options.method === 'POST') result = (config = body);
    else if (path.endsWith('/secure-settings/get')) result = { ok: true, available: true, values: Object.fromEntries((body.keys || []).filter(k => k in secure).map(k => [k, secure[k]])) };
    else if (path.endsWith('/secure-settings/set')) result = (secure[body.key] = body.value, { ok: true, available: true });
    else if (path.endsWith('/secure-settings/delete')) result = (delete secure[body.key], { ok: true, available: true });
    else throw new Error(`Unexpected request: ${path}`);
    return new Response(JSON.stringify(result), { status: 200, headers: { 'Content-Type': 'application/json' } });
  };
  try {
    clearApiConfig();
    const first = await fetchApiConfigFromServer();
    assert.equal(first.providers.runninghub.apiKey, 'synthetic-test-key');
    assert.equal(secure['apiConfig.providers.runninghub.apiKey'], 'synthetic-test-key');
    assert.equal(config.providers.runninghub.apiKey, undefined);
    clearApiConfig();
    const second = await fetchApiConfigFromServer();
    assert.equal(second.providers.runninghub.apiKey, 'synthetic-test-key');
  } finally {
    globalThis.fetch = originalFetch;
    clearApiConfig();
  }
});
