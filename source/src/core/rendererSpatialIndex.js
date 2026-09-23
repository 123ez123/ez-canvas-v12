const DEFAULT_CELL_SIZE = 1024;
const DEFAULT_NODE_WIDTH = 160;
const DEFAULT_NODE_HEIGHT = 120;
let cachedSpatialIndexSignature = "";
let cachedSpatialIndex = null;
function finiteNumber(_0x1418b0, _0x20f180 = 0) {
  const _0x205b74 = Number(_0x1418b0);
  if (Number.isFinite(_0x205b74)) {
    return _0x205b74;
  } else {
    return _0x20f180;
  }
}
function normalizeNodeBounds(node) {
  const _0x61c64d = finiteNumber(node?.x, 0);
  const _0x410574 = finiteNumber(node?.y, 0);
  const _0x1f53b1 = Math.max(1, finiteNumber(node?.width, DEFAULT_NODE_WIDTH));
  const _0x58053e = Math.max(1, finiteNumber(node?.height, DEFAULT_NODE_HEIGHT));
  return {
    minX: _0x61c64d,
    minY: _0x410574,
    maxX: _0x61c64d + _0x1f53b1,
    maxY: _0x410574 + _0x58053e
  };
}
function cellRangeForBounds(_0x3c414a, _0x4ebdd3) {
  return {
    minCellX: Math.floor(_0x3c414a.minX / _0x4ebdd3),
    maxCellX: Math.floor(_0x3c414a.maxX / _0x4ebdd3),
    minCellY: Math.floor(_0x3c414a.minY / _0x4ebdd3),
    maxCellY: Math.floor(_0x3c414a.maxY / _0x4ebdd3)
  };
}
function cellKey(_0xf2bfd5, _0x41c84f) {
  return _0xf2bfd5 + ":" + _0x41c84f;
}
function intersectsBounds(_0x3570f5, _0x286394) {
  return _0x3570f5.maxX > _0x286394.minX && _0x3570f5.minX < _0x286394.maxX && _0x3570f5.maxY > _0x286394.minY && _0x3570f5.minY < _0x286394.maxY;
}
function getViewportWorldCenter(_0x385f71, _0x202b3e, _0x23aea9) {
  const _0x3dc268 = screenViewportToWorldBounds({
    viewport: _0x385f71,
    containerWidth: _0x202b3e,
    containerHeight: _0x23aea9,
    padding: 0
  });
  return {
    x: (_0x3dc268.minX + _0x3dc268.maxX) / 2,
    y: (_0x3dc268.minY + _0x3dc268.maxY) / 2
  };
}
function getNodeDistanceSqToCenter(_0x3025b0, _0x15d8f7) {
  if (!_0x3025b0 || !_0x15d8f7) {
    return 0;
  }
  const nodeBounds = normalizeNodeBounds(_0x3025b0);
  const _0x53c01b = (nodeBounds.minX + nodeBounds.maxX) / 2;
  const _0x462938 = (nodeBounds.minY + nodeBounds.maxY) / 2;
  const _0x2c0c53 = _0x53c01b - _0x15d8f7.x;
  const _0x258cad = _0x462938 - _0x15d8f7.y;
  return _0x2c0c53 * _0x2c0c53 + _0x258cad * _0x258cad;
}
export function screenViewportToWorldBounds({
  viewport: _0x13c9fa,
  containerWidth: _0x2a25bf,
  containerHeight: _0x456375,
  padding = 0
} = {}) {
  const _0x4c2a0b = Math.max(0.0001, finiteNumber(_0x13c9fa?.zoom, 1));
  const _0x3ebb49 = finiteNumber(_0x13c9fa?.x, 0);
  const _0x16a1cb = finiteNumber(_0x13c9fa?.y, 0);
  const _0x28a6ac = Math.max(1, finiteNumber(_0x2a25bf, 1));
  const _0x56a1f7 = Math.max(1, finiteNumber(_0x456375, 1));
  const _0x353b84 = Math.max(0, finiteNumber(padding, 0));
  return {
    minX: (-_0x353b84 - _0x3ebb49) / _0x4c2a0b,
    minY: (-_0x353b84 - _0x16a1cb) / _0x4c2a0b,
    maxX: (_0x28a6ac + _0x353b84 - _0x3ebb49) / _0x4c2a0b,
    maxY: (_0x56a1f7 + _0x353b84 - _0x16a1cb) / _0x4c2a0b
  };
}
export function createRendererSpatialIndex(_0x3dbe29, {
  cellSize = DEFAULT_CELL_SIZE
} = {}) {
  const _0x1bcb0f = _0x3dbe29 || {};
  const _0x154775 = Object.values(_0x1bcb0f);
  const map = new Map();
  const map2 = new Map();
  const set = new Set();
  const set2 = new Set();
  const _0x12ce54 = Math.max(128, finiteNumber(cellSize, DEFAULT_CELL_SIZE));
  let _0x1bb3ee = 0;
  for (const _0x153840 of _0x154775) {
    const _0xbae3c4 = String(_0x153840?.id || "").trim();
    if (!_0xbae3c4) {
      continue;
    }
    const nodeBounds = normalizeNodeBounds(_0x153840);
    const _0x206c61 = cellRangeForBounds(nodeBounds, _0x12ce54);
    map2.set(_0xbae3c4, {
      node: _0x153840,
      bounds: nodeBounds,
      order: _0x1bb3ee
    });
    _0x1bb3ee += 1;
    set.add(_0xbae3c4);
    if ((_0x206c61.maxCellX - _0x206c61.minCellX + 1) * (_0x206c61.maxCellY - _0x206c61.minCellY + 1) > 64) {
      set2.add(_0xbae3c4);
      continue;
    }
    for (let minCellX = _0x206c61.minCellX; minCellX <= _0x206c61.maxCellX; minCellX += 1) {
      for (let minCellY = _0x206c61.minCellY; minCellY <= _0x206c61.maxCellY; minCellY += 1) {
        const _0x1f7a69 = cellKey(minCellX, minCellY);
        let _0x108173 = map.get(_0x1f7a69);
        if (!_0x108173) {
          _0x108173 = new Set();
          map.set(_0x1f7a69, _0x108173);
        }
        _0x108173.add(_0xbae3c4);
      }
    }
  }
  return {
    nodeSource: _0x1bcb0f,
    cellSize: _0x12ce54,
    cells: map,
    nodesById: map2,
    nodeIds: set,
    spanningIds: set2,
    nodeCount: set.size
  };
}
export function getRendererSpatialIndexNode(_0x454912, _0x309e6c) {
  const nodeSource = _0x454912?.nodeSource;
  if (nodeSource instanceof Map) {
    return nodeSource.get(_0x309e6c);
  }
  if (nodeSource && typeof nodeSource === "object" && !Array.isArray(nodeSource)) {
    return nodeSource[_0x309e6c];
  }
  return _0x454912?.nodesById?.get?.(_0x309e6c)?.node;
}
export function queryRendererSpatialIndex(_0x46d92e, _0x5da26b, {
  preserveOrder = true
} = {}) {
  if (!_0x46d92e || !_0x5da26b) {
    return [];
  }
  const _0x3ce2ec = cellRangeForBounds(_0x5da26b, _0x46d92e.cellSize || DEFAULT_CELL_SIZE);
  const set = new Set();
  const _0x53180a = [];
  const _0xbbe721 = (_0x3ce2ec.maxCellX - _0x3ce2ec.minCellX + 1) * (_0x3ce2ec.maxCellY - _0x3ce2ec.minCellY + 1);
  const _0x43f337 = _0x361a17 => {
    if (set.has(_0x361a17)) {
      return;
    }
    set.add(_0x361a17);
    const _0x40da42 = _0x46d92e.nodesById?.get?.(_0x361a17);
    if (!_0x40da42 || !intersectsBounds(_0x40da42.bounds, _0x5da26b)) {
      return;
    }
    const rendererSpatialIndexNode = getRendererSpatialIndexNode(_0x46d92e, _0x361a17);
    if (rendererSpatialIndexNode) {
      _0x53180a.push(rendererSpatialIndexNode);
    }
  };
  const _0x29579e = _0xbbe721 > Math.max(64, _0x46d92e.nodeCount);
  if (_0x29579e) {
    for (const _0x709d66 of _0x46d92e.nodeIds) {
      _0x43f337(_0x709d66);
    }
  } else {
    for (let minCellX = _0x3ce2ec.minCellX; minCellX <= _0x3ce2ec.maxCellX; minCellX += 1) {
      for (let minCellY = _0x3ce2ec.minCellY; minCellY <= _0x3ce2ec.maxCellY; minCellY += 1) {
        const _0x328718 = _0x46d92e.cells?.get?.(cellKey(minCellX, minCellY));
        if (!_0x328718) {
          continue;
        }
        for (const _0x3bde8f of _0x328718) {
          _0x43f337(_0x3bde8f);
        }
      }
    }
    for (const _0x56b78e of _0x46d92e.spanningIds || []) {
      _0x43f337(_0x56b78e);
    }
  }
  if (preserveOrder && (_0x29579e || _0x46d92e.spanningIds?.size)) {
    _0x53180a.sort((_0x474ce5, _0x4e3d69) => {
      const _0x3fa0e5 = _0x46d92e.nodesById.get(_0x474ce5.id);
      const _0x3bd79a = _0x46d92e.nodesById.get(_0x4e3d69.id);
      const _0x29ecec = cellRangeForBounds(_0x3fa0e5.bounds, _0x46d92e.cellSize);
      const _0x215162 = cellRangeForBounds(_0x3bd79a.bounds, _0x46d92e.cellSize);
      return Math.max(_0x3ce2ec.minCellX, _0x29ecec.minCellX) - Math.max(_0x3ce2ec.minCellX, _0x215162.minCellX) || Math.max(_0x3ce2ec.minCellY, _0x29ecec.minCellY) - Math.max(_0x3ce2ec.minCellY, _0x215162.minCellY) || _0x3fa0e5.order - _0x3bd79a.order;
    });
  }
  return _0x53180a;
}
export function queryRendererSpatialIndexIds(_0x3a3822, _0x9284f9) {
  const frameQueryCache = _0x3a3822?.frameQueryCache;
  if (!frameQueryCache || !_0x9284f9) {
    return new Set(queryRendererSpatialIndex(_0x3a3822, _0x9284f9, {
      preserveOrder: false
    }).map(_0x26c8b7 => _0x26c8b7.id));
  }
  const _0x7ebec1 = _0x9284f9.minX + "|" + _0x9284f9.minY + "|" + _0x9284f9.maxX + "|" + _0x9284f9.maxY;
  if (!frameQueryCache.has(_0x7ebec1)) {
    frameQueryCache.set(_0x7ebec1, queryRendererSpatialIndex(_0x3a3822, _0x9284f9, {
      preserveOrder: false
    }).map(_0x475741 => _0x475741.id));
  }
  return new Set(frameQueryCache.get(_0x7ebec1));
}
export function clearRendererSpatialIndexCache() {
  cachedSpatialIndexSignature = "";
  cachedSpatialIndex = null;
}
export function getCachedRendererSpatialIndex(_0x1a9be8, {
  geometryRev: _0xc7e7ae,
  nodeCount: _0x205b55,
  denseNodeCount = 80
} = {}) {
  const _0x7ecff3 = Number.isFinite(_0x205b55) ? _0x205b55 : Object.keys(_0x1a9be8 || {}).length;
  if (_0x7ecff3 < denseNodeCount) {
    clearRendererSpatialIndexCache();
    return null;
  }
  const _0x101c4f = (Number.isFinite(_0xc7e7ae) ? _0xc7e7ae : 0) + "|" + _0x7ecff3;
  if (cachedSpatialIndex && cachedSpatialIndexSignature === _0x101c4f) {
    cachedSpatialIndex.nodeSource = _0x1a9be8 || {};
    return cachedSpatialIndex;
  }
  cachedSpatialIndex = createRendererSpatialIndex(_0x1a9be8);
  cachedSpatialIndexSignature = _0x101c4f;
  return cachedSpatialIndex;
}
export function collectVirtualizedRenderNodes({
  nodes: _0x52e0bc,
  virtualizationResult: _0x132135,
  spatialIndex: _0x4c4cf6,
  mountedNodeIds: _0x1e6e29,
  viewport: _0x2a269e,
  containerWidth: _0x4d8f5b,
  containerHeight: _0x54d5d5
} = {}) {
  if (!_0x4c4cf6) {
    return Object.values(_0x52e0bc || {});
  }
  const set = new Set();
  for (const _0x4325c7 of _0x132135?.mountCandidateIds || []) {
    set.add(_0x4325c7);
  }
  const _0x7bfce8 = _0x1e6e29 instanceof Set ? _0x1e6e29 : Array.isArray(_0x1e6e29) ? _0x1e6e29 : [];
  for (const _0x5934c5 of _0x7bfce8) {
    set.add(_0x5934c5);
  }
  const _0x4db8cb = [];
  for (const _0x3d7cb8 of set) {
    const _0x4c5d85 = _0x52e0bc?.[_0x3d7cb8];
    if (_0x4c5d85?.id) {
      _0x4db8cb.push(_0x4c5d85);
    }
  }
  const isFinite = _0x2a269e && Number.isFinite(Number(_0x4d8f5b)) && Number.isFinite(Number(_0x54d5d5));
  if (!isFinite || _0x4db8cb.length < 2) {
    return _0x4db8cb;
  }
  const viewportWorldCenter = getViewportWorldCenter(_0x2a269e, _0x4d8f5b, _0x54d5d5);
  const mountCandidateIds = _0x132135?.mountCandidateIds || new Set();
  const keepAliveNodeIds = _0x132135?.keepAliveNodeIds || new Set();
  return _0x4db8cb.sort((_0x363570, _0x579d7e) => {
    const _0x3dfed0 = String(_0x363570?.id || "");
    const _0xd0c392 = String(_0x579d7e?.id || "");
    const _0x39d2d5 = mountCandidateIds.has(_0x3dfed0);
    const _0x53d6e3 = mountCandidateIds.has(_0xd0c392);
    if (_0x39d2d5 !== _0x53d6e3) {
      if (_0x39d2d5) {
        return -1;
      } else {
        return 1;
      }
    }
    const _0x5768e0 = keepAliveNodeIds.has(_0x3dfed0);
    const _0x2e29b7 = keepAliveNodeIds.has(_0xd0c392);
    if (_0x5768e0 !== _0x2e29b7) {
      if (_0x5768e0) {
        return -1;
      } else {
        return 1;
      }
    }
    const _0x2baff2 = getNodeDistanceSqToCenter(_0x363570, viewportWorldCenter) - getNodeDistanceSqToCenter(_0x579d7e, viewportWorldCenter);
    if (_0x2baff2 !== 0) {
      return _0x2baff2;
    }
    return (_0x4c4cf6.nodesById?.get?.(_0x3dfed0)?.order ?? 0) - (_0x4c4cf6.nodesById?.get?.(_0xd0c392)?.order ?? 0);
  });
}
