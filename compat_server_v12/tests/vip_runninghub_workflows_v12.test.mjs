import assert from 'node:assert/strict';
import { test } from 'node:test';

import { generateVideo } from '../../source/api/aiVideoApi.js';
import { generateImage } from '../../source/api/aiImageApi.js';
import { generateAudio } from '../../source/api/aiAudioApi.js';
import { runRunninghubAiApp } from '../../source/api/runninghubWorkflowApi.js';

const site = 'https://www.runninghub.cn';
const key = 'synthetic-test-key';
const videoModels = [
  '2041741496667348994', // V5.4 video edit
  '2062515720147259393', // Bernini replacement
  '2064961300823896065', // Scail 2 V1
  '2065463417577762818', // Scail V2
  '2092941359513694209', // Hailuo H3 audio driven
  '2055639633148563458', // commercial digital human
];

test('former VIP RunningHub workflows submit, poll, and return canvas media with mocked provider responses', async () => {
  const originalFetch = globalThis.fetch;
  const originalWindow = globalThis.window;
  const calls = [];
  globalThis.window = { location: { origin: 'http://127.0.0.1:8779' } };
  globalThis.fetch = async (url, options = {}) => {
    const path = String(url);
    let body = {};
    try { body = options.body ? JSON.parse(options.body) : {}; } catch {}
    calls.push({ path, body, headers: options.headers || {} });
    let response = { success: true };
    if (path.includes('/api/config')) {
      response = {
        providers: { runninghub: { apiKey: key } },
        runningHubWorkflow: { defaultProviderProfileId: 'runninghub' },
      };
    } else if (path.includes('/api/v2/proxy/image')) {
      response = body.taskId
        ? { code: 0, data: { status: 'COMPLETED', results: [{ url: `${site}/sample.mp4` }] } }
        : { code: 0, data: { taskId: 'synthetic-task' } };
      if (body.taskId && body.apiUrl?.includes('/openapi/v2/query') && activeKind === 'image') {
        response.data.results = [{ url: `${site}/sample.png` }];
      }
      if (body.taskId && activeKind === 'audio') {
        response.data.results = [{ url: `${site}/sample.mp3` }];
      }
    } else if (path.includes('/api/v2/runninghubwf/run')) {
      response = { code: 0, data: { taskId: 'synthetic-task' } };
    } else if (path.includes('/api/v2/runninghubwf/query')) {
      response = { code: 0, data: { status: 'COMPLETED', results: [{ url: `${site}/sample.mp4` }] } };
    } else if (path.includes('/api/v2/save_output_from_url')) {
      response = { success: true, localPath: activeKind === 'image' ? 'output/synthetic.png' : 'output/synthetic.mp4' };
    } else if (path.includes('/api/v2/images/derivatives/ensure')) {
      response = {
        success: true,
        localPath: 'output/synthetic.png',
        originalLocalPath: 'output/synthetic.png',
        displayLocalPath: 'output/image-derivatives/display.jpg',
        thumbLocalPath: 'output/image-derivatives/thumb.jpg',
      };
    }
    return new Response(JSON.stringify(response), {
      status: 200,
      headers: { 'Content-Type': 'application/json' },
    });
  };
  let activeKind = 'video';
  const takeCalls = () => calls.splice(0);
  try {
    for (const id of videoModels) {
      const result = await generateVideo({
        model: `runninghub/${id}`,
        apiKey: key,
        providerProfileId: 'runninghub',
        videoUrl: `${site}/sample.mp4`,
        inputVideoUrl: `${site}/sample.mp4`,
        sourceVideoUrl: `${site}/sample.mp4`,
        audioUrl: `${site}/sample.mp3`,
        inputUrls: [`${site}/sample.png`],
        refImageUrl: `${site}/sample.png`,
        referenceImageUrl: `${site}/sample.png`,
        prompt: 'synthetic prompt',
      }, { autoProbeConcurrency: false, pollIntervalMs: 0 });
      const requests = takeCalls();
      const submit = requests.find(call => call.path.endsWith(id === '2092941359513694209' ? '/runninghubwf/run' : '/proxy/image') && !call.body.taskId);
      const poll = requests.find(call => call.body.taskId === 'synthetic-task');
      assert.ok(submit, `${id}: submit request`);
      assert.ok(poll, `${id}: poll request`);
      assert.equal(submit.headers['Content-Type'], 'application/json');
      assert.equal(poll.headers['Content-Type'], 'application/json');
      if (id === '2092941359513694209') {
        assert.equal(submit.body.workflowId, id);
        assert.equal(poll.path, '/api/v2/runninghubwf/query');
      } else {
        assert.equal(submit.body.apiUrl, `${site}/openapi/v2/run/ai-app/${id}`);
        assert.equal(poll.body.apiUrl, `${site}/openapi/v2/query`);
      }
      assert.equal(result.videoUrl, '/output/synthetic.mp4');
    }

    activeKind = 'image';
    const image = await generateImage({
      model: 'runninghub/1989779993284800514',
      apiKey: key,
      providerProfileId: 'runninghub',
      inputUrls: [`${site}/sample.png`],
      prompt: 'synthetic prompt',
    }, { autoProbeConcurrency: false, pollIntervalMs: 0 });
    const imageRequests = takeCalls();
    assert.equal(imageRequests.find(call => call.body.apiUrl?.includes('/run/ai-app/'))?.body.apiUrl,
      `${site}/openapi/v2/run/ai-app/1989779993284800514`);
    assert.ok(imageRequests.some(call => call.path.endsWith('/images/derivatives/ensure')));
    assert.equal(image.imageUrl, '/output/image-derivatives/display.jpg');
    assert.equal(image.thumbUrl, '/output/image-derivatives/thumb.jpg');

    activeKind = 'audio';
    const audio = await generateAudio({
      audioWorkflowKey: 'advanced_voice_clone',
      apiKey: key,
      prompt: 'synthetic prompt',
      textInputs: ['synthetic prompt'],
      audioRefs: [],
      videoRefs: [],
    }, { autoProbeConcurrency: false, pollIntervalMs: 0 });
    const audioRequests = takeCalls();
    assert.equal(audioRequests.find(call => call.body.apiUrl?.includes('/run/ai-app/'))?.body.apiUrl,
      `${site}/openapi/v2/run/ai-app/2050165249344585729`);
    assert.equal(audio.audioUrl, `${site}/sample.mp3`);

    const toolbar = await runRunninghubAiApp({
      apiKey: key,
      providerProfileId: 'runninghub',
      appId: '2047787809091620866',
      nodeInfoList: [],
    }, { autoProbeConcurrency: false });
    const toolbarSubmit = takeCalls().find(call => call.body.apiUrl?.includes('/run/ai-app/'));
    assert.equal(toolbar.data.taskId, 'synthetic-task');
    assert.equal(toolbarSubmit.body.apiUrl, `${site}/openapi/v2/run/ai-app/2047787809091620866`);
    assert.equal(toolbarSubmit.headers['Content-Type'], 'application/json');
  } finally {
    globalThis.fetch = originalFetch;
    if (originalWindow === undefined) delete globalThis.window;
    else globalThis.window = originalWindow;
  }
});
