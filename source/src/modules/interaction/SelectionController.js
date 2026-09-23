import { addEdgeWithPolicies } from "./EdgeController.js";
import { beginSelectionBoxPreview, cancelSelectionBoxPreview, updateSelectionBoxPreview } from "../../core/selectionBoxPreview.js";
import { createNodeSpatialIndex, queryNodeSpatialIndexInRect } from "../../core/math.js";
export function createSelectionController({
  store: _0xa50c2b,
  screenToWorld: _0x241753,
  isNodeType: _0x4f260f,
  isValidConnection: _0x16b04b
}) {
  const _0x4dccc9 = {
    nodes: null,
    persistRev: -1,
    index: null
  };
  function _0xdfe6e() {
    if (typeof _0xa50c2b.getStateRaw === "function") {
      return _0xa50c2b.getStateRaw();
    } else {
      return _0xa50c2b.getState();
    }
  }
  function _0x28b1c3(_0xc12f67) {
    const nodes = _0xc12f67?.nodes;
    if (!nodes || typeof nodes !== "object") {
      return null;
    }
    const _nodeGeometryRev = _0xc12f67?._nodeGeometryRev ?? _0xc12f67?._persistRev ?? -1;
    if (_0x4dccc9.nodes === nodes && _0x4dccc9.persistRev === _nodeGeometryRev) {
      return _0x4dccc9.index;
    }
    const nodeSpatialIndex = createNodeSpatialIndex(nodes, {
      resolveRect(node) {
        if (!node || typeof node !== "object") {
          return null;
        }
        return {
          x: node.x,
          y: node.y,
          width: node.width || 260,
          height: node.height || 100
        };
      }
    });
    _0x4dccc9.nodes = nodes;
    _0x4dccc9.persistRev = _nodeGeometryRev;
    _0x4dccc9.index = nodeSpatialIndex;
    return nodeSpatialIndex;
  }
  function _0xb45d8(_0x2fec63, _0x525ca6) {
    const nodes = _0x2fec63?.nodes || {};
    const _0x5cf9f5 = _0x28b1c3(_0x2fec63);
    if (!_0x5cf9f5) {
      return Object.values(nodes);
    }
    const _0x46525d = queryNodeSpatialIndexInRect(_0x5cf9f5, _0x525ca6);
    return _0x46525d.map(_0x559a8b => nodes[_0x559a8b]).filter(Boolean);
  }
  function _0x2e72d0(_0x39de27, _0x4c4d82, _0x229cb6) {
    _0x39de27.isBoxSelecting = true;
    _0x39de27.boxStartX = _0x4c4d82;
    _0x39de27.boxStartY = _0x229cb6;
    _0x39de27._boxSelectionActivated = false;
    cancelSelectionBoxPreview();
  }
  function _0x505eda(_0x3200b6, _0x5881f2, _0x1ecaba) {
    const _0x1f5f85 = {
      x1: Math.min(_0x3200b6.boxStartX, _0x5881f2),
      y1: Math.min(_0x3200b6.boxStartY, _0x1ecaba),
      x2: Math.max(_0x3200b6.boxStartX, _0x5881f2),
      y2: Math.max(_0x3200b6.boxStartY, _0x1ecaba)
    };
    if (!_0x3200b6._boxSelectionActivated) {
      const _0xb667d5 = Math.hypot(_0x5881f2 - _0x3200b6.boxStartX, _0x1ecaba - _0x3200b6.boxStartY);
      if (_0xb667d5 > 3) {
        _0x3200b6._boxSelectionActivated = true;
        beginSelectionBoxPreview({
          active: true,
          ..._0x1f5f85
        });
      }
    }
    if (_0x3200b6._boxSelectionActivated) {
      updateSelectionBoxPreview({
        active: true,
        ..._0x1f5f85
      });
    }
  }
  function _0x4e8d1d(_0xc77dca, _0x597aaf, _0xa704d) {
    cancelSelectionBoxPreview();
    const _0x26c3ab = _0xdfe6e();
    const pickConnectMode = _0x26c3ab.pickConnectMode;
    const {
      viewport: viewport,
      nodes: nodes
    } = _0x26c3ab;
    const {
      boxStartX: boxStartX,
      boxStartY: boxStartY
    } = _0xc77dca;
    if (!Number.isFinite(boxStartX) || !Number.isFinite(boxStartY) || !Number.isFinite(_0x597aaf) || !Number.isFinite(_0xa704d)) {
      _0xa50c2b.setSelectionBox({
        active: false
      });
      _0xc77dca.isBoxSelecting = false;
      return {
        earlyReturn: false,
        didAct: false
      };
    }
    const _0x362c8d = Math.min(boxStartX, _0x597aaf);
    const _0x304527 = Math.max(boxStartX, _0x597aaf);
    const _0xfc739f = Math.min(boxStartY, _0xa704d);
    const _0x59b6dd = Math.max(boxStartY, _0xa704d);
    const {
      x: x,
      y: y
    } = _0x241753(_0x362c8d, _0xfc739f, viewport);
    const {
      x: x2,
      y: y2
    } = _0x241753(_0x304527, _0x59b6dd, viewport);
    if (!Number.isFinite(x) || !Number.isFinite(y) || !Number.isFinite(x2) || !Number.isFinite(y2)) {
      _0xa50c2b.setSelectionBox({
        active: false
      });
      _0xc77dca.isBoxSelecting = false;
      return {
        earlyReturn: false,
        didAct: false
      };
    }
    if (!pickConnectMode?.active && _0x26c3ab.connOverlay?.srcId) {
      _0xa50c2b.setSelectionBox({
        active: false
      });
      _0xc77dca.isBoxSelecting = false;
      return {
        earlyReturn: false,
        didAct: false
      };
    }
    if (pickConnectMode && pickConnectMode.active) {
      const _0x35e909 = () => {
        for (const _0x4ba485 of _0xb45d8(_0x26c3ab, {
          x: x,
          y: y,
          width: x2 - x,
          height: y2 - y
        })) {
          if (_0x4ba485.id === pickConnectMode.sourceNodeId || _0x4f260f(_0x4ba485, "group")) {
            continue;
          }
          const _0x36db98 = _0x4ba485.x + (_0x4ba485.width || 260) / 2;
          const _0x14c18c = _0x4ba485.y + (_0x4ba485.height || 100) / 2;
          if (_0x36db98 >= x && _0x36db98 <= x2 && _0x14c18c >= y && _0x14c18c <= y2) {
            const _0x59b742 = pickConnectMode.handleDirection === "left";
            const _0x1aa413 = _0x59b742 ? _0x4ba485.id : pickConnectMode.sourceNodeId;
            const _0x236ee2 = _0x59b742 ? pickConnectMode.sourceNodeId : _0x4ba485.id;
            if (nodes[_0x1aa413] && nodes[_0x1aa413].type === "group") {
              continue;
            }
            if (!_0x16b04b(nodes[_0x1aa413], nodes[_0x236ee2])) {
              continue;
            }
            addEdgeWithPolicies({
              sourceId: _0x1aa413,
              targetId: _0x236ee2
            });
          }
        }
      };
      if (typeof _0xa50c2b.batch === "function") {
        _0xa50c2b.batch(_0x35e909);
      } else {
        _0x35e909();
      }
      _0xa50c2b.setSelectionBox({
        active: false
      });
      _0xc77dca.isBoxSelecting = false;
      return {
        earlyReturn: true,
        didAct: true
      };
    }
    const _0x30844e = [];
    for (const _0x1e9897 of _0xb45d8(_0x26c3ab, {
      x: x,
      y: y,
      width: x2 - x,
      height: y2 - y
    })) {
      const _0x489f16 = _0x1e9897.x + (_0x1e9897.width || 260);
      const _0x27addc = _0x1e9897.y + (_0x1e9897.height || 100);
      if (_0x4f260f(_0x1e9897, "group")) {
        const _0x533416 = _0x1e9897.x >= x && _0x489f16 <= x2 && _0x1e9897.y >= y && _0x27addc <= y2;
        if (_0x533416) {
          _0x30844e.push(_0x1e9897.id);
        }
      } else {
        const _0x411425 = !(_0x1e9897.x > x2) && !(_0x489f16 < x) && !(_0x1e9897.y > y2) && !(_0x27addc < y);
        if (_0x411425) {
          _0x30844e.push(_0x1e9897.id);
        }
      }
    }
    _0xa50c2b.setSelectionMeta({
      source: "box"
    });
    _0xa50c2b.setSelectedNodes(_0x30844e);
    _0xa50c2b.setSelectionBox({
      active: false
    });
    _0xc77dca.isBoxSelecting = false;
    return {
      earlyReturn: false,
      didAct: true
    };
  }
  return {
    startBoxSelecting: _0x2e72d0,
    updateBoxSelecting: _0x505eda,
    finishBoxSelecting: _0x4e8d1d
  };
}
