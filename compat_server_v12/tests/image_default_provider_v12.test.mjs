import assert from 'node:assert/strict';
import test from 'node:test';
import { clearApiConfig, fetchApiConfigFromServer } from '../../source/api/configApi.js';
import { applyFeatureSelectionsToNodeData } from '../../source/src/modules/featureSelectionMemory.js';
import { createCanvasCommandRegistry } from '../../source/src/modules/canvasCommands/commandRegistry.js';
import { registerGraphCommands } from '../../source/src/modules/canvasCommands/graphCommands.js';
import { sanitizeModelUiSchemaParams } from '../../source/src/manifests/index.js';
import { runninghubSeedance2Video } from '../../source/api/adapters/modelApiResolvers/runningHubVideoResolvers.js';

test('video node created from toolbar leaves model choice to configured-key selection', () => {
  const registry = createCanvasCommandRegistry();
  registerGraphCommands(registry);
  const validation = registry.get('node.create').validate(
    { type: 'ai-video', x: 0, y: 0, width: 288, height: 288 },
    { buildNodeData() {} }
  );
  assert.equal(validation.ok, undefined);
  assert.equal(validation.args.model, undefined);
  assert.equal(validation.args.provider, undefined);
});

test('new RunningHub SparkVideo accepts prompt-only generation', () => {
  const generationParams = sanitizeModelUiSchemaParams('runninghub-model/sparkvideo-2.0-mini', {}, {includeDefaults: true});
  assert.equal(generationParams.rh_seedance_2_mode, 'text2video');
  const body = runninghubSeedance2Video({
    currentBody: {prompt: 'A cat waves its paw'},
    payload: {generationParams},
    inputImages: [], inputVideos: [], inputAudios: [],
    modelToken: 'runninghub-model/sparkvideo-2.0-mini'
  });
  assert.equal(body.prompt, 'A cat waves its paw');
});

test('new image nodes use the configured RunningHub model when APIMart has no key', async () => {
  let config = { providers: { runninghub: { modelApiKey: 'synthetic-model-key' } } };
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
    await fetchApiConfigFromServer();
    const blank = { id: 'new-image', type: 'ai-image' };
    const expected = { model: 'runninghub-model/seedream-v4', provider: 'runninghub' };
    assert.deepEqual((( {model, provider} ) => ({model, provider}))(applyFeatureSelectionsToNodeData(blank, {})), expected);
    assert.deepEqual((( {model, provider} ) => ({model, provider}))(applyFeatureSelectionsToNodeData(blank, {
      'ai-image': { model: 'apimart/nano-banana-2', provider: 'apimart' }
    })), expected);
    assert.deepEqual((( {model, provider} ) => ({model, provider}))(applyFeatureSelectionsToNodeData({ type: 'ai-text' }, {
      'ai-text': { model: 'apimart/kimi-k2-instruct', provider: 'apimart' }
    })), { model: 'deepseek/deepseek-v4-flash', provider: 'runninghub' });
    assert.deepEqual((( {model, provider} ) => ({model, provider}))(applyFeatureSelectionsToNodeData({ type: 'ai-video' }, {
      'ai-video': { model: 'apimart/doubao-seedance-2.0-fast', provider: 'apimart' }
    })), { model: 'runninghub-model/sparkvideo-2.0-mini', provider: 'runninghub' });
    const videoWithOldModeMemory = applyFeatureSelectionsToNodeData({type:'ai-video'}, {
      'ai-video': {
        model:'apimart/doubao-seedance-1-0-pro-fast', provider:'apimart',
        mode:'multimodal2video', dreaminaRouteMode:'multimodal2video',
        generationParamsByModel: {'runninghub-model/sparkvideo-2.0-mini': {rh_seedance_2_mode:'multimodal2video'}}
      }
    });
    assert.equal(videoWithOldModeMemory.model, 'runninghub-model/sparkvideo-2.0-mini');
    assert.equal(videoWithOldModeMemory.generationParams?.rh_seedance_2_mode, 'text2video');
    const videoWithRunningHubModeMemory = applyFeatureSelectionsToNodeData({type:'ai-video'}, {
      'ai-video': {
        model:'runninghub-model/sparkvideo-2.0-mini', provider:'runninghub',
        generationParamsByModel: {'runninghub-model/sparkvideo-2.0-mini': {rh_seedance_2_mode:'multimodal2video'}}
      }
    });
    assert.equal(videoWithRunningHubModeMemory.generationParams?.rh_seedance_2_mode, 'text2video');
    assert.equal(applyFeatureSelectionsToNodeData({ ...blank, model: 'apimart/nano-banana-2', provider: 'apimart' }, {}).provider, 'apimart');
    assert.equal(applyFeatureSelectionsToNodeData(blank, { 'ai-image': { model: 'grsai/flux', provider: 'grsai' } }).provider, 'runninghub');
    secure['apiConfig.providers.apimart.apiKey'] = 'synthetic-apimart-key';
    clearApiConfig();
    await fetchApiConfigFromServer();
    assert.equal(applyFeatureSelectionsToNodeData(blank, {}).provider, 'apimart');
    assert.equal(applyFeatureSelectionsToNodeData({ type: 'ai-video' }, {
      'ai-video': { model: 'apimart/doubao-seedance-2.0-fast', provider: 'apimart' }
    }).provider, 'apimart');
    delete secure['apiConfig.providers.apimart.apiKey'];
    delete secure['apiConfig.providers.runninghub.modelApiKey'];
    clearApiConfig();
    await fetchApiConfigFromServer();
    assert.equal(applyFeatureSelectionsToNodeData(blank, {}).provider, 'apimart');
    for (const [configId, provider, model] of [
      ['bailian', 'bailian', 'bailian/qwen-image-3.0'],
      ['grsai', 'grsai', 'grsai/gpt-image-2.5'],
      ['ppio', 'ppio', 'ppio/seedream-4.0'],
      ['volcengine', 'volcengine', 'volcengine/seedream-4.0'],
      ['agnes-domestic', 'agnes', 'agnes/agnes-image-2.0-flash'],
    ]) {
      Object.keys(secure).forEach(key => delete secure[key]);
      config = { providers: { [configId]: { apiKey: 'synthetic-key' } } };
      clearApiConfig();
      await fetchApiConfigFromServer();
      assert.deepEqual((( {model, provider} ) => ({model, provider}))(applyFeatureSelectionsToNodeData(blank, {})), {model, provider});
    }
    for (const [configId, keyField, provider, model] of [
      ['runninghub', 'modelApiKey', 'runninghub', 'deepseek/deepseek-v4-flash'],
      ['bailian', 'apiKey', 'bailian', 'bailian/qwen3.7-flash'],
      ['ppio', 'apiKey', 'ppio', 'deepseek/deepseek-v3.2'],
      ['volcengine', 'apiKey', 'volcengine', 'volcengine/doubao-seed-2-0-lite-260428'],
      ['agnes-domestic', 'apiKey', 'agnes', 'agnes/agnes-2.5-flash'],
    ]) {
      Object.keys(secure).forEach(key => delete secure[key]);
      config = { providers: { [configId]: { [keyField]: 'synthetic-key' } } };
      clearApiConfig();
      await fetchApiConfigFromServer();
      assert.deepEqual((( {model, provider} ) => ({model, provider}))(applyFeatureSelectionsToNodeData({ id: 'new-text', type: 'ai-text' }, {})), {model, provider});
    }
    assert.equal(applyFeatureSelectionsToNodeData({ id: 'chosen-text', type: 'ai-text', model: 'apimart/kimi-k2-instruct', provider: 'apimart' }, {}).provider, 'apimart');
    for (const [configId, keyField, provider, model] of [
      ['runninghub', 'modelApiKey', 'runninghub', 'runninghub-model/sparkvideo-2.0-mini'],
      ['apimart', 'apiKey', 'apimart', 'apimart/doubao-seedance-2.0-fast'],
      ['bailian', 'apiKey', 'bailian', 'bailian/wan3.0-video'],
      ['minimax', 'apiKey', 'minimax', 'minimax/hailuo-h3'],
      ['volcengine', 'apiKey', 'volcengine', 'volcengine/seedance-2.0-fast'],
    ]) {
      Object.keys(secure).forEach(key => delete secure[key]);
      config = { providers: { [configId]: { [keyField]: 'synthetic-key' } } };
      clearApiConfig();
      await fetchApiConfigFromServer();
      const selected = applyFeatureSelectionsToNodeData({ id: 'new-video', type: 'ai-video' }, {});
      assert.deepEqual((( {model, provider} ) => ({model, provider}))(selected), {model, provider});
      assert.notEqual(selected.resolution, '720p');
    }
    assert.equal(applyFeatureSelectionsToNodeData({ id: 'chosen-video', type: 'ai-video', model: 'other-video', provider: 'other' }, {}).provider, 'other');
  } finally {
    globalThis.fetch = originalFetch;
    clearApiConfig();
  }
});
