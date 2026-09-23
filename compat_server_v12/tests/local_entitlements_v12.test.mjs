import test from 'node:test';
import assert from 'node:assert/strict';
import { readFile } from 'node:fs/promises';
import { fileURLToPath } from 'node:url';
import { canUseFeature, isFeatureLocked, requiresUpgrade } from '../../source/src/modules/localEntitlements.js';
import { createDefaultSubscriptionState, isModelAllowed, isSubscriptionActive, normalizeSubscriptionPayload } from '../../source/src/modules/subscriptionAccess.js';
import { isReplacementStudioAuthorized } from '../../source/src/modules/personReplacement/replacementStudioAccess.js';
import { renderWorkspaceModeSwitcher } from '../../source/src/modules/workspaceModeCoordinator.js';

const manifestPath = new URL('../../source/src/manifests/subscription/subscriptionGateManifest.json', import.meta.url);
const gates = JSON.parse(await readFile(fileURLToPath(manifestPath), 'utf8')).gates;

test('local default unlocks every application gate before subscription refresh', () => {
  const state = createDefaultSubscriptionState();
  assert.equal(state.status, 'active');
  assert.equal(state.mode, 'local_unrestricted');
  assert.equal(isSubscriptionActive(state), true);
  for (const gate of gates) {
    assert.equal(canUseFeature(gate.modelId, state), true, gate.modelId);
    assert.equal(isFeatureLocked(gate.modelId, state), false, gate.modelId);
    assert.equal(requiresUpgrade(gate.modelId, state), false, gate.modelId);
    assert.equal(isModelAllowed(gate.modelId, state), true, gate.modelId);
  }
  assert.equal(isReplacementStudioAuthorized({}), true);
});

test('original frontend recognizes local backend status while legacy checks remain intact', () => {
  const local = normalizeSubscriptionPayload({status:'active', mode:'local_unrestricted', plan:'local-unrestricted', authorized:true, subscriptionRequired:false, licensedProductCodes:['aicanvas','comfyui'], entitledModelIds:gates.map(g => g.modelId)});
  assert.equal(local.status, 'active');
  assert.equal(local.mode, 'local_unrestricted');
  assert.equal(isSubscriptionActive(local), true);
  assert.equal(isModelAllowed(gates[0].modelId, local), true);
  const legacy = normalizeSubscriptionPayload({status:'none', mode:'legacy'});
  assert.equal(isModelAllowed(gates[0].modelId, legacy), false);
});

test('Story and replacement workspace entries render enabled', () => {
  const html = renderWorkspaceModeSwitcher('canvas');
  assert.match(html, /data-story-workspace-mode="story" role="menuitem"/);
  assert.match(html, /data-story-workspace-mode="person-replacement" role="menuitem"/);
});
