import assert from 'node:assert/strict';
import test from 'node:test';
import { readFile } from 'node:fs/promises';

import { renderNodeMenuItem } from '../../source/src/components/shared/nodeModelMenu.js';
import { buildModelProviderProfileBadgesHtml } from '../../source/src/components/shared/modelProviderProfileControl.js';
import {
  GRSAI_GPT_IMAGE_2_MODE_FIELD,
  MODE_NORMAL_VT_CL_VIP_FIELD,
  MODE_VIP_FIELD,
} from '../../source/src/manifests/image/modelApi/sharedImageModelApiFields.js';
import { rhVideoHdVipModelManifest } from '../../source/src/manifests/video/runninghub/runningHubVideoHdVipManifest.js';
import { dreaminaVideoModelManifests } from '../../source/src/manifests/video/dreamina/dreaminaVideoManifest.js';

test('canvas menus never render VIP badges for a model marked vip', () => {
  const menuItem = renderNodeMenuItem({ modelId: 'example-model', label: 'Example', vip: true });
  assert.doesNotMatch(menuItem, /\bVIP\b/i);

  const profileBadges = buildModelProviderProfileBadgesHtml('example-model-without-profile', { vip: true });
  assert.doesNotMatch(profileBadges, /\bVIP\b/i);
});

test('canvas model labels use neutral names while retaining vip request values', () => {
  for (const field of [GRSAI_GPT_IMAGE_2_MODE_FIELD, MODE_VIP_FIELD, MODE_NORMAL_VT_CL_VIP_FIELD]) {
    for (const option of field.options) {
      assert.doesNotMatch(String(option.label || ''), /\bVIP\b/i);
      assert.notEqual(option.label, 'VIP');
    }
  }
  assert.equal(MODE_VIP_FIELD.options[0].value, 'vip');
  assert.equal(MODE_NORMAL_VT_CL_VIP_FIELD.options.at(-1).value, 'vip');
  assert.doesNotMatch(rhVideoHdVipModelManifest.displayName, /\bVIP\b/i);
  for (const model of dreaminaVideoModelManifests) {
    assert.doesNotMatch(String(model.displayName || ''), /\bVIP\b/i);
    assert.doesNotMatch(String(model.title || ''), /\bVIP\b/i);
  }
});

test('audio quick action contains no VIP marker', async () => {
  const html = await readFile(new URL('../../source/index.html', import.meta.url), 'utf8');
  const start = html.indexOf('id="audioVoicePanelFab"');
  assert.ok(start >= 0, 'audio quick action exists');
  const end = html.indexOf('</button>', start);
  assert.doesNotMatch(html.slice(start, end), /\bVIP\b/i);
});
