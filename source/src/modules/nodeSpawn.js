import { findAvailablePosition } from "../core/math.js";
function toFiniteNumber(_0x28b764, _0x569807) {
  const _0x4c9715 = Number(_0x28b764);
  if (Number.isFinite(_0x4c9715)) {
    return _0x4c9715;
  } else {
    return _0x569807;
  }
}
function clampPositiveInteger(_0x5a00b8, _0x2f75de) {
  const _0x62793b = Math.trunc(Number(_0x5a00b8));
  if (Number.isFinite(_0x62793b) && _0x62793b > 0) {
    return _0x62793b;
  } else {
    return _0x2f75de;
  }
}
function normalizeSpawnDirection(_0xf17d30) {
  if (_0xf17d30 === "down" || _0xf17d30 === "left") {
    return _0xf17d30;
  }
  return "right";
}
export function getNodeSpawnPrefs() {
  const window = globalThis.window || {};
  return {
    spacing: window.v2NodeSpacing ?? 120,
    direction: window.v2NodeDirection ?? "right",
    avoidOverlap: window.v2NodeAvoidOverlap ?? true
  };
}
export function calcSpawnStartFromAnchor(node, _0x322728, _0x2bdad4) {
  const x = node?.x || 0;
  const y = node?.y || 0;
  const width = node?.width || 300;
  const height = node?.height || 300;
  return {
    startX: x + (_0x2bdad4 === "right" ? width + _0x322728 : 0),
    startY: y + (_0x2bdad4 === "down" ? height + _0x322728 : 0)
  };
}
export function calcSafeSpawnPosNearNode(_0x271701, node, _0x2f1ed1, _0xb931b6) {
  const {
    spacing: spacing,
    direction: direction,
    avoidOverlap: avoidOverlap
  } = getNodeSpawnPrefs();
  const spawnDirection = normalizeSpawnDirection(direction);
  const x = node?.x || 0;
  const y = node?.y || 0;
  const width = node?.width || 300;
  const height = node?.height || 300;
  const _0x1f4e69 = Number(_0x2f1ed1) || 300;
  const _0x714843 = Number(_0xb931b6) || 300;
  const _0x302ee2 = spawnDirection === "left" ? x - spacing - _0x1f4e69 : x + (spawnDirection === "right" ? width + spacing : 0);
  const _0x3b887a = y + (spawnDirection === "down" ? height + spacing : 0);
  if (!avoidOverlap) {
    return {
      x: _0x302ee2,
      y: _0x3b887a
    };
  }
  return findAvailablePosition(_0x271701, _0x302ee2, _0x3b887a, _0x1f4e69, _0x714843, spacing, spawnDirection);
}
export function createBatchSpawnLayoutNearNode({
  nodes = {},
  anchorNode: _0xc31f01,
  itemCount: _0x4ae0de,
  itemWidth: _0xc56dfd,
  itemHeight: _0xf0f756,
  maxPerLine = 5,
  padding = 0,
  titleHeight = 0,
  itemGap: _0x477aa9
} = {}) {
  const nodeSpawnPrefs = getNodeSpawnPrefs();
  const _0x347a07 = Math.max(0, toFiniteNumber(nodeSpawnPrefs.spacing, 120));
  const spawnDirection = normalizeSpawnDirection(nodeSpawnPrefs.direction);
  const _0x109e7f = nodeSpawnPrefs.avoidOverlap !== false;
  const _0x4ab641 = clampPositiveInteger(_0x4ae0de, 1);
  const _0x350556 = Math.max(1, toFiniteNumber(_0xc56dfd, 300));
  const _0x423fb3 = Math.max(1, toFiniteNumber(_0xf0f756, 300));
  const _0x9c910f = Math.max(0, toFiniteNumber(_0x477aa9, _0x347a07));
  const _0x58b673 = Math.max(0, toFiniteNumber(padding, 0));
  const _0x2e11b5 = Math.max(0, toFiniteNumber(titleHeight, 0));
  const _0x1475a5 = Math.min(clampPositiveInteger(maxPerLine, 5), Math.max(1, Math.ceil(Math.sqrt(_0x4ab641))));
  const _0x31453f = spawnDirection === "down" ? Math.max(1, Math.ceil(_0x4ab641 / _0x1475a5)) : _0x1475a5;
  const _0x36b62f = spawnDirection === "down" ? _0x1475a5 : Math.max(1, Math.ceil(_0x4ab641 / _0x1475a5));
  const _0x560d5b = _0x31453f * _0x350556 + (_0x31453f - 1) * _0x9c910f + _0x58b673 * 2;
  const _0x59d51a = _0x36b62f * _0x423fb3 + (_0x36b62f - 1) * _0x9c910f + _0x58b673 * 2 + _0x2e11b5;
  const _0x3272c2 = toFiniteNumber(_0xc31f01?.x, 0);
  const _0x15fa7a = toFiniteNumber(_0xc31f01?.y, 0);
  const _0x26b280 = toFiniteNumber(_0xc31f01?.width, 300);
  const _0x597cbe = toFiniteNumber(_0xc31f01?.height, 300);
  let _0x53e158 = _0x3272c2 + _0x26b280 + _0x347a07;
  let _0x2c43d2 = _0x15fa7a;
  if (spawnDirection === "down") {
    _0x53e158 = _0x3272c2;
    _0x2c43d2 = _0x15fa7a + _0x597cbe + _0x347a07;
  } else if (spawnDirection === "left") {
    _0x53e158 = _0x3272c2 - _0x347a07 - _0x560d5b;
    _0x2c43d2 = _0x15fa7a;
  }
  if (_0x109e7f) {
    const availablePosition = findAvailablePosition(nodes, _0x53e158, _0x2c43d2, _0x560d5b, _0x59d51a, _0x347a07, spawnDirection);
    _0x53e158 = availablePosition.x;
    _0x2c43d2 = availablePosition.y;
  }
  const _0x6c0764 = _0x53e158 + _0x58b673;
  const _0x23abce = _0x2c43d2 + _0x58b673 + _0x2e11b5;
  const _0x49759a = _0x137384 => {
    const _0x3a01be = Math.max(0, Math.trunc(Number(_0x137384)) || 0);
    const _0x38d8f1 = spawnDirection === "down" ? Math.floor(_0x3a01be / _0x36b62f) : _0x3a01be % _0x31453f;
    const _0x4dab39 = spawnDirection === "down" ? _0x3a01be % _0x36b62f : Math.floor(_0x3a01be / _0x31453f);
    return {
      x: _0x6c0764 + _0x38d8f1 * (_0x350556 + _0x9c910f),
      y: _0x23abce + _0x4dab39 * (_0x423fb3 + _0x9c910f),
      col: _0x38d8f1,
      row: _0x4dab39
    };
  };
  return {
    direction: spawnDirection,
    spacing: _0x347a07,
    itemGap: _0x9c910f,
    columns: _0x31453f,
    rows: _0x36b62f,
    groupX: _0x53e158,
    groupY: _0x2c43d2,
    groupWidth: _0x560d5b,
    groupHeight: _0x59d51a,
    itemStartX: _0x6c0764,
    itemStartY: _0x23abce,
    getItemPosition: _0x49759a
  };
}
export function createDuplicateSpawnOffsets({
  nodes = {},
  sourceNodes = [],
  copies = 1
} = {}) {
  const _0x3dbbbf = (Array.isArray(sourceNodes) ? sourceNodes : []).filter(_0x3a24a5 => _0x3a24a5 && typeof _0x3a24a5 === "object");
  if (_0x3dbbbf.length === 0) {
    return [];
  }
  const nodeSpawnPrefs = getNodeSpawnPrefs();
  const _0x3f9e43 = Math.max(0, toFiniteNumber(nodeSpawnPrefs.spacing, 120));
  const spawnDirection = normalizeSpawnDirection(nodeSpawnPrefs.direction);
  const _0x26debe = nodeSpawnPrefs.avoidOverlap !== false;
  const _0x9dc45a = clampPositiveInteger(copies, 1);
  const _0xc7fc01 = Math.min(..._0x3dbbbf.map(_0x18d049 => toFiniteNumber(_0x18d049.x, 0)));
  const _0x5b0bef = Math.min(..._0x3dbbbf.map(_0x5c81fc => toFiniteNumber(_0x5c81fc.y, 0)));
  const _0x78fde6 = Math.max(..._0x3dbbbf.map(_0x30963b => toFiniteNumber(_0x30963b.x, 0) + Math.max(1, toFiniteNumber(_0x30963b.width, 100))));
  const _0x4f0221 = Math.max(..._0x3dbbbf.map(_0x54e8fd => toFiniteNumber(_0x54e8fd.y, 0) + Math.max(1, toFiniteNumber(_0x54e8fd.height, 100))));
  const _0xf21a5b = Math.max(1, _0x78fde6 - _0xc7fc01);
  const _0x2c7a55 = Math.max(1, _0x4f0221 - _0x5b0bef);
  const _0x5601b8 = _0x26debe ? {
    ...(nodes || {})
  } : {};
  const _0x5613b0 = [];
  for (let _0x5701d8 = 1; _0x5701d8 <= _0x9dc45a; _0x5701d8 += 1) {
    let _0x54acbb = _0xc7fc01;
    let _0x4b78d3 = _0x5b0bef;
    if (spawnDirection === "down") {
      _0x4b78d3 += (_0x2c7a55 + _0x3f9e43) * _0x5701d8;
    } else if (spawnDirection === "left") {
      _0x54acbb -= (_0xf21a5b + _0x3f9e43) * _0x5701d8;
    } else {
      _0x54acbb += (_0xf21a5b + _0x3f9e43) * _0x5701d8;
    }
    if (_0x26debe) {
      const availablePosition = findAvailablePosition(_0x5601b8, _0x54acbb, _0x4b78d3, _0xf21a5b, _0x2c7a55, _0x3f9e43, spawnDirection);
      _0x54acbb = availablePosition.x;
      _0x4b78d3 = availablePosition.y;
      _0x5601b8["duplicate-spawn-" + _0x5701d8] = {
        x: _0x54acbb,
        y: _0x4b78d3,
        width: _0xf21a5b,
        height: _0x2c7a55
      };
    }
    _0x5613b0.push({
      dx: _0x54acbb - _0xc7fc01,
      dy: _0x4b78d3 - _0x5b0bef
    });
  }
  return _0x5613b0;
}
