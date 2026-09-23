import { scrollClosestElementHorizontallyWithWheel } from "./workspaceHorizontalWheel.js";
const WORKSPACE_SCROLLABLE_OVERFLOW_VALUES = new Set(["auto", "scroll", "overlay"]);
function normalizeSelector(_0xf5f201) {
  return String(_0xf5f201 || "").trim();
}
export function hasWorkspaceScrollableOverflow(_0x56495d, _0x4c54d2) {
  const _0x1e0613 = WORKSPACE_SCROLLABLE_OVERFLOW_VALUES.has(String(_0x4c54d2?.overflowY || "")) && Number(_0x56495d?.scrollHeight || 0) > Number(_0x56495d?.clientHeight || 0);
  const _0x2112e0 = WORKSPACE_SCROLLABLE_OVERFLOW_VALUES.has(String(_0x4c54d2?.overflowX || "")) && Number(_0x56495d?.scrollWidth || 0) > Number(_0x56495d?.clientWidth || 0);
  return _0x1e0613 || _0x2112e0;
}
export function shouldPreserveWorkspaceNestedWheel(_0x5c4045, {
  nestedSelector = "",
  boundaryRoot = null,
  boundarySelector = "",
  getComputedStyle = null
} = {}) {
  const selector = normalizeSelector(nestedSelector);
  const _0x435fdb = selector ? _0x5c4045?.closest?.(selector) : null;
  if (_0x435fdb && (!boundaryRoot || boundaryRoot.contains?.(_0x435fdb))) {
    return true;
  }
  const _0x1d65b0 = getComputedStyle || _0x5c4045?.ownerDocument?.defaultView?.getComputedStyle?.bind(_0x5c4045.ownerDocument.defaultView);
  if (typeof _0x1d65b0 !== "function") {
    return false;
  }
  const selector2 = normalizeSelector(boundarySelector);
  for (let element_1a061b = _0x5c4045; element_1a061b; element_1a061b = element_1a061b.parentElement) {
    if (hasWorkspaceScrollableOverflow(element_1a061b, _0x1d65b0(element_1a061b))) {
      return true;
    }
    if (element_1a061b === boundaryRoot || selector2 && element_1a061b.matches?.(selector2)) {
      break;
    }
  }
  return false;
}
export function captureWorkspaceScrollPosition(_0x323ca4) {
  if (!_0x323ca4) {
    return null;
  }
  return {
    top: Math.max(0, Number(_0x323ca4.scrollTop) || 0),
    left: Math.max(0, Number(_0x323ca4.scrollLeft) || 0)
  };
}
export function restoreWorkspaceScrollPosition(_0x2cd84a, _0x1df8c0) {
  if (!_0x2cd84a || !_0x1df8c0) {
    return false;
  }
  _0x2cd84a.scrollTop = Math.max(0, Number(_0x1df8c0.top) || 0);
  _0x2cd84a.scrollLeft = Math.max(0, Number(_0x1df8c0.left) || 0);
  return true;
}
export function captureWorkspaceNestedScrollPositions(element_326b2a, _0x253e34 = []) {
  if (!element_326b2a?.querySelectorAll || !Array.isArray(_0x253e34)) {
    return null;
  }
  const _0x41579d = [];
  _0x253e34.map(normalizeSelector).filter(Boolean).forEach(_0x1c43c9 => {
    [...element_326b2a.querySelectorAll(_0x1c43c9)].forEach((_0x4b897d, _0x32be42) => {
      _0x41579d.push({
        selector: _0x1c43c9,
        index: _0x32be42,
        ...captureWorkspaceScrollPosition(_0x4b897d)
      });
    });
  });
  if (_0x41579d.length) {
    return _0x41579d;
  } else {
    return null;
  }
}
export function restoreWorkspaceNestedScrollPositions(element_214360, _0x2c974e) {
  if (!element_214360?.querySelectorAll || !Array.isArray(_0x2c974e) || !_0x2c974e.length) {
    return false;
  }
  const map = new Map();
  let _0x37865f = false;
  _0x2c974e.forEach(_0x53e5ce => {
    const selector = normalizeSelector(_0x53e5ce?.selector);
    if (!selector) {
      return;
    }
    if (!map.has(selector)) {
      map.set(selector, [...element_214360.querySelectorAll(selector)]);
    }
    const _0x23a3fe = map.get(selector)[_0x53e5ce.index];
    if (!_0x23a3fe) {
      return;
    }
    _0x37865f = restoreWorkspaceScrollPosition(_0x23a3fe, _0x53e5ce) || _0x37865f;
  });
  return _0x37865f;
}
export function scrollWorkspaceTrackWithWheel(_0x425998, _0x4b0118, _0x46580f = {}) {
  const selector = normalizeSelector(_0x4b0118);
  if (!selector) {
    return false;
  }
  return scrollClosestElementHorizontallyWithWheel(_0x425998, selector, _0x46580f);
}
