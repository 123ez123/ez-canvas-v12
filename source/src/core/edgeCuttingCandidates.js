import { MANY_EDGES_THRESHOLD, createEdgeVisibilityIndex, queryEdgeVisibilityIndex } from "./rendererEdgeVisibilityIndex.js";
import { createNodeGeometryOverlay } from "./nodeGeometryOverlay.js";
const EDGE_CUT_BOUNDS_EPSILON = 0.001;
const EDGE_CUT_DEFAULT_NODE_WIDTH = 260;
const EDGE_CUT_DEFAULT_NODE_HEIGHT = 100;
export function resolveEdgeCutNodeGeometry(node) {
  if (!node) {
    return null;
  }
  return {
    x: node.x,
    y: node.y,
    width: node?.width || EDGE_CUT_DEFAULT_NODE_WIDTH,
    height: node?.height || EDGE_CUT_DEFAULT_NODE_HEIGHT
  };
}
export function resolveEdgeCutSegment(_0x25064f, _0x1921ef) {
  const edgeCutNodeGeometry = resolveEdgeCutNodeGeometry(_0x1921ef?.[_0x25064f?.sourceId]);
  const edgeCutNodeGeometry2 = resolveEdgeCutNodeGeometry(_0x1921ef?.[_0x25064f?.targetId]);
  if (!edgeCutNodeGeometry || !edgeCutNodeGeometry2) {
    return null;
  }
  return {
    startX: edgeCutNodeGeometry.x + edgeCutNodeGeometry.width,
    startY: edgeCutNodeGeometry.y + edgeCutNodeGeometry.height / 2,
    endX: edgeCutNodeGeometry2.x,
    endY: edgeCutNodeGeometry2.y + edgeCutNodeGeometry2.height / 2
  };
}
export function createEdgeCutCandidateIndex(_0x2c378a, _0x2f745a, {
  threshold = MANY_EDGES_THRESHOLD
} = {}) {
  const _0x2780f8 = [];
  const _0x38f809 = [];
  const _0x48067e = Object.create(null);
  for (const [_0x5a1aa5, _0x55a1de] of Object.entries(_0x2c378a || {})) {
    const _0x12744 = String(_0x5a1aa5 || "");
    if (!_0x12744.trim() || !_0x55a1de) {
      continue;
    }
    _0x38f809.push(_0x12744);
    _0x2780f8.push(_0x55a1de.id === _0x12744 ? _0x55a1de : {
      ..._0x55a1de,
      id: _0x12744
    });
    for (const _0x5ec1b7 of [_0x55a1de.sourceId, _0x55a1de.targetId]) {
      const _0x2c83b8 = _0x2f745a?.[_0x5ec1b7];
      if (!_0x2c83b8 || _0x48067e[_0x5ec1b7]) {
        continue;
      }
      const edgeCutNodeGeometry = resolveEdgeCutNodeGeometry(_0x2c83b8);
      if (edgeCutNodeGeometry.width !== _0x2c83b8.width || edgeCutNodeGeometry.height !== _0x2c83b8.height) {
        _0x48067e[_0x5ec1b7] = {
          width: edgeCutNodeGeometry.width,
          height: edgeCutNodeGeometry.height
        };
      }
    }
  }
  const _0x17c864 = Math.max(0, Number(threshold) || 0);
  const _0x260b8f = _0x2780f8.length >= _0x17c864 ? createEdgeVisibilityIndex(_0x2780f8, createNodeGeometryOverlay(_0x2f745a, _0x48067e)) : null;
  return {
    edgeIds: _0x38f809,
    index: _0x260b8f
  };
}
export function createEdgeCutQueryBounds(_0x2defd1, _0x31d2a1, _0x40ad86, _0x467a67, _0x32e293 = EDGE_CUT_BOUNDS_EPSILON) {
  const _0x158f13 = [_0x2defd1, _0x31d2a1, _0x40ad86, _0x467a67].map(Number);
  if (!_0x158f13.every(Number.isFinite)) {
    return null;
  }
  const [_0x1a5eac, _0x29aba3, _0x4eafb9, _0x38462a] = _0x158f13;
  const _0xa762d8 = Math.max(EDGE_CUT_BOUNDS_EPSILON, Number(_0x32e293) || 0);
  return {
    minX: Math.min(_0x1a5eac, _0x4eafb9) - _0xa762d8,
    maxX: Math.max(_0x1a5eac, _0x4eafb9) + _0xa762d8,
    minY: Math.min(_0x29aba3, _0x38462a) - _0xa762d8,
    maxY: Math.max(_0x29aba3, _0x38462a) + _0xa762d8
  };
}
export function queryEdgeCutCandidateIds(_0x87e174, _0x47229a, _0x575e3a, _0x49ee07, _0x24e466) {
  const _0x1cd3aa = Array.isArray(_0x87e174?.edgeIds) ? _0x87e174.edgeIds : [];
  if (!_0x87e174?.index) {
    return _0x1cd3aa;
  }
  const edgeCutQueryBounds = createEdgeCutQueryBounds(_0x47229a, _0x575e3a, _0x49ee07, _0x24e466);
  if (!edgeCutQueryBounds) {
    return _0x1cd3aa;
  }
  return queryEdgeVisibilityIndex(_0x87e174.index, edgeCutQueryBounds);
}
