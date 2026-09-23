import { screenToWorld } from "../../core/math.js";
import { NODE_MANAGER_DRAG_MIME, hasNodeManagerDragType } from "./nodeManagerDragContract.js";
const BLOCKED_DROP_TARGET_SELECTOR = ".node-manager-panel, .sidebar-floating, .header, .canvas-controls, [data-ui-stop=\"1\"]";
function getStoreState(_0x3122fe) {
  return _0x3122fe?.getStateRaw?.() || _0x3122fe?.getState?.() || {};
}
function isPointInsideRect(_0x3c6cbe, _0x43ae73, _0x10e049) {
  return !!_0x10e049 && _0x3c6cbe >= _0x10e049.left && _0x3c6cbe <= _0x10e049.right && _0x43ae73 >= _0x10e049.top && _0x43ae73 <= _0x10e049.bottom;
}
function isBlockedDropTarget(_0x38c425) {
  return !!_0x38c425?.closest?.(BLOCKED_DROP_TARGET_SELECTOR);
}
export function resolveNodeManagerDuplicateOffset({
  source: _0x229c19,
  clientX: _0x784432,
  clientY: _0x329732,
  viewport: _0x4fd44e
} = {}) {
  const _0x2990d7 = screenToWorld(_0x784432, _0x329732, _0x4fd44e || {});
  const _0x39a0dc = (Number(_0x229c19?.x) || 0) + (Number(_0x229c19?.width) || 0) / 2;
  const _0x3580f1 = (Number(_0x229c19?.y) || 0) + (Number(_0x229c19?.height) || 0) / 2;
  return {
    dx: _0x2990d7.x - _0x39a0dc,
    dy: _0x2990d7.y - _0x3580f1
  };
}
export function createNodeManagerDragController({
  graphStore: _0x2ca758,
  wrap: _0x1edb86,
  canvasStage: _0x124d92,
  executeCanvasCommand: _0x5d9cbd,
  onDuplicateFailed: _0x47a2fc,
  onDuplicated: _0x1eb72a
} = {}) {
  let _0x2260ef = "";
  const _0x54ff22 = event => {
    if (!_0x2260ef && !hasNodeManagerDragType(event.dataTransfer)) {
      return;
    }
    if (isBlockedDropTarget(event.target)) {
      return;
    }
    const _0x1c9fd7 = _0x124d92?.getBoundingClientRect?.();
    if (!isPointInsideRect(event.clientX, event.clientY, _0x1c9fd7)) {
      return;
    }
    event.preventDefault();
    if (event.dataTransfer) {
      event.dataTransfer.dropEffect = "copy";
    }
  };
  const _0x1e0976 = event => {
    const _0x9d7cfa = String(event.dataTransfer?.getData?.(NODE_MANAGER_DRAG_MIME) || _0x2260ef || "").trim();
    if (!_0x9d7cfa || isBlockedDropTarget(event.target)) {
      return;
    }
    const _0x3bac9e = _0x124d92?.getBoundingClientRect?.();
    if (!isPointInsideRect(event.clientX, event.clientY, _0x3bac9e)) {
      return;
    }
    const storeState = getStoreState(_0x2ca758);
    const _0x5206a6 = storeState.nodes?.[_0x9d7cfa];
    if (!_0x5206a6) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    const nodeManagerDuplicateOffset = resolveNodeManagerDuplicateOffset({
      source: _0x5206a6,
      clientX: event.clientX,
      clientY: event.clientY,
      viewport: storeState.viewport
    });
    const _0x5e61b8 = _0x5d9cbd?.("node.duplicate", {
      ids: [_0x9d7cfa],
      dx: nodeManagerDuplicateOffset.dx,
      dy: nodeManagerDuplicateOffset.dy,
      edgePolicy: "all-touching"
    });
    _0x2260ef = "";
    if (_0x5e61b8?.ok === false) {
      _0x47a2fc?.(_0x5e61b8);
      return;
    }
    const _0x54aa08 = _0x5e61b8?.result?.ids?.[0];
    if (_0x54aa08) {
      _0x1eb72a?.(_0x54aa08);
    }
  };
  _0x1edb86?.addEventListener?.("dragover", _0x54ff22);
  _0x1edb86?.addEventListener?.("drop", _0x1e0976);
  return {
    bindNodeRow({
      trigger: element_25d7d5,
      row: _0x2e3437,
      nodeId: _0x432ee9
    } = {}) {
      if (!element_25d7d5) {
        return;
      }
      element_25d7d5.draggable = true;
      element_25d7d5.addEventListener("dragstart", _0x4fe834 => {
        _0x2260ef = _0x432ee9;
        _0x2e3437?.classList?.add("is-dragging");
        _0x4fe834.dataTransfer?.setData(NODE_MANAGER_DRAG_MIME, _0x432ee9);
        if (_0x4fe834.dataTransfer) {
          _0x4fe834.dataTransfer.effectAllowed = "copy";
        }
      });
      element_25d7d5.addEventListener("dragend", () => {
        _0x2260ef = "";
        _0x2e3437?.classList?.remove("is-dragging");
      });
    },
    destroy() {
      _0x2260ef = "";
      _0x1edb86?.removeEventListener?.("dragover", _0x54ff22);
      _0x1edb86?.removeEventListener?.("drop", _0x1e0976);
    }
  };
}
