import assert from 'node:assert/strict';
import test from 'node:test';

globalThis.window = {};
globalThis.location = new URL('http://127.0.0.1:8779/');

const requests = [];
let listCount = 0;
globalThis.fetch = async (url, options = {}) => {
  const path = new URL(url, globalThis.location).pathname;
  requests.push({ path, body: JSON.parse(options.body || '{}') });
  if (path.endsWith('/enqueue')) {
    return new Response(JSON.stringify({ success: true, taskId: 'web-asr-1' }), { status: 200, headers: { 'content-type': 'application/json' } });
  }
  if (path.endsWith('/list')) {
    listCount += 1;
    const task = listCount === 1 ? { taskId: 'web-asr-1', status: 'running' } : {
      taskId: 'web-asr-1', status: 'complete', result: {
        asr: { provider: 'doubao' }, segments: [{ sourceText: '测试' }]
      }
    };
    return new Response(JSON.stringify({ success: true, tasks: [task] }), { status: 200, headers: { 'content-type': 'application/json' } });
  }
  throw new Error(`Unexpected request: ${path}`);
};

const { canUseElectronMediaTask, enqueueElectronMediaTask, waitForElectronMediaTask } = await import('../../source/api/localMediaTaskApi.js');

test('normal-browser Voice Studio falls back to the V12 media-task HTTP API', async () => {
  const task = await enqueueElectronMediaTask({
    kind: 'audioVoiceAnalyze',
    src: 'data/assets/voice.mp3',
    nodeId: 'voice-node-1'
  });
  const result = await waitForElectronMediaTask(task.taskId, { timeout: 2000 });
  assert.equal(result.asr.provider, 'doubao');
  assert.equal(result.segments[0].sourceText, '测试');
  assert.equal(requests[0].path, '/api/v2/desktop/media-task/enqueue');
  assert.equal(requests.filter(request => request.path.endsWith('/list')).length >= 2, true);
});

test('normal-browser Voice Studio submits sentence edits and final composition', async () => {
  assert.equal(canUseElectronMediaTask(), false);
  assert.equal(canUseElectronMediaTask('videoToGif'), false);
  assert.equal(canUseElectronMediaTask('audioVoiceCompose'), true);
  for (const payload of [
    { kind: 'audioCut', src: 'output/voice.mp3', args: { start: 0, end: 1 } },
    { kind: 'audioCompose', srcs: ['output/a.mp3', 'output/b.mp3'] },
    { kind: 'mediaClipExport', src: 'output/source.mp4', args: { videoStart: 0, videoEnd: 1 } },
    { kind: 'videoReverse', src: 'output/source.mp4' },
    { kind: 'audioVoiceCompose', src: 'output/voice.mp4', args: {
      clips: [{ src: 'output/a.mp3', startMs: 0, endMs: 1000 }], sourceKind: 'video'
    } }
  ]) {
    const task = await enqueueElectronMediaTask(payload);
    assert.ok(task?.taskId, `${payload.kind} must not silently return null`);
    assert.deepEqual(requests.at(-1).body, payload);
  }
});
