import assert from 'node:assert/strict';
import test from 'node:test';
import { createVideoNodeTaskOrchestrationModule } from '../../source/src/components/video-node/taskOrchestrationModule.js';
import { SourceVideoNode } from '../../source/src/components/SourceVideoNode.js';

const prototype = createVideoNodeTaskOrchestrationModule({ store: { getState: () => ({ nodes: {} }) } });

function recoveryNode() {
  const node = Object.create(prototype);
  node._isRunninghubWorkflowModel = () => true;
  node._inferAsyncProviderFromModel = () => 'runninghub';
  return node;
}

const localSaveError = '视频已返回，但保存到本地失败：V12 safe mode blocks external output downloads';

test('a failed RunningHub workflow can recover its already generated video', () => {
  const node = recoveryNode();
  assert.equal(node._isRunningHubRecoverableRunningTask({ rhTaskId: 'existing-task', rhTaskStatus: 'failed', jobError: localSaveError }), true);
  assert.equal(node._isRunningHubRecoverableRunningTask({ rhTaskId: 'existing-task', rhTaskStatus: 'failed', jobError: 'Provider generation failed' }), false);
});

test('a failed RunningHub model API task can recover without submitting generation again', () => {
  const node = recoveryNode();
  assert.equal(node._isAsyncRecoverableRunningTask({ asyncTaskId: 'existing-task', asyncTaskStatus: 'failed', provider: 'runninghub', jobError: localSaveError }), true);
  assert.equal(node._isAsyncRecoverableRunningTask({ asyncTaskId: 'existing-task', asyncTaskStatus: 'failed', provider: 'runninghub', jobError: 'Provider generation failed' }), false);
  assert.equal(node._isAsyncRecoverableRunningTask({ asyncTaskStatus: 'failed', provider: 'runninghub', jobError: localSaveError }), false);
});

test('an existing source video node retries only local save failures with a task ID', () => {
  const node = Object.create(SourceVideoNode.prototype);
  assert.equal(node._isRunningHubRecoverableTask({ rhTaskId: 'existing-task', rhTaskStatus: 'failed', provider: 'runninghubwf', jobError: localSaveError }), true);
  assert.equal(node._isRunningHubRecoverableTask({ rhTaskId: 'existing-task', rhTaskStatus: 'failed', provider: 'runninghubwf', jobError: 'Provider generation failed' }), false);
  assert.equal(node._isAsyncRecoverableTask({ asyncTaskId: 'existing-task', asyncTaskStatus: 'failed', asyncTaskProvider: 'runninghub', jobError: localSaveError }), true);
  assert.equal(node._isAsyncRecoverableTask({ asyncTaskId: 'existing-task', asyncTaskStatus: 'failed', asyncTaskProvider: 'runninghub', jobError: 'Provider generation failed' }), false);
});
