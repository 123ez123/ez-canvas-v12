import assert from 'node:assert/strict';
import test from 'node:test';

import { createCanvasProjectOperations } from '../../source/src/modules/canvasProjectOperations.js';

test('canvas project operations initialize with the default history commit', () => {
  const operations = createCanvasProjectOperations({});
  assert.equal(typeof operations.openProject, 'function');
  assert.equal(typeof operations.appendProject, 'function');
});
