import assert from 'node:assert/strict';
import test from 'node:test';
import { pickClosestRatio, pickClosestRatioForProviderModel } from '../../source/api/imageRatioPolicy.js';

test('selected image ratios resolve without stopping generation before the API request', () => {
  assert.equal(pickClosestRatio('1:1'), '1:1');
  assert.equal(pickClosestRatio('16:9'), '16:9');
  assert.equal(pickClosestRatio('9:16'), '9:16');
  assert.equal(pickClosestRatioForProviderModel({
    provider: 'runninghub',
    model: 'runninghub-model/seedream-v4',
    ratioLabel: '16:9',
    imageSize: '2K'
  }), '16:9');
});
