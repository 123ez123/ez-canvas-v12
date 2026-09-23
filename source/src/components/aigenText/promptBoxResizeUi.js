import { applyPromptBoxHeight, getPromptBoxHeightBounds, normalizePromptBoxHeight } from "../promptBoxResize.js";
const EDGE_HIT_TOP_OFFSET = 20;
const EDGE_HIT_BOTTOM_OFFSET = 10;
export function syncPromptBoxSizeFromData(_0x5d11dc, _0x4998ef = _0x5d11dc?._data) {
  if (!_0x5d11dc?.promptEl || _0x5d11dc._isPromptBoxResizing) {
    return;
  }
  const promptBoxHeightBounds = getPromptBoxHeightBounds(_0x5d11dc._promptPanel);
  const promptBoxHeight = normalizePromptBoxHeight(_0x4998ef?.promptBoxHeight, promptBoxHeightBounds);
  applyPromptBoxHeight(_0x5d11dc.promptEl, promptBoxHeight);
}
export function setupPromptBoxResize(_0xdb7da3, {
  store: _0x410563,
  getStateSnapshot: _0x4ae307
}) {
  if (!_0xdb7da3?._promptPanel || _0xdb7da3._promptResizeHandle) {
    return;
  }
  _0xdb7da3._promptResizeHandle = true;
  const _0x4536be = () => _0x4ae307().ui?.promptBoxResizeEnabled !== false && !_0xdb7da3._promptPanel.classList.contains("is-prompt-expanded");
  const _0x25fbcc = _0x5cf5af => !!_0x5cf5af?.closest(".floating-menu, .img-model-menu");
  const _0x2b5e56 = _0x2d5a0c => {
    const boundingClientRect = _0xdb7da3._promptPanel.getBoundingClientRect();
    return _0x2d5a0c >= boundingClientRect.bottom - EDGE_HIT_TOP_OFFSET && _0x2d5a0c <= boundingClientRect.bottom + EDGE_HIT_BOTTOM_OFFSET;
  };
  const _0x212b23 = event => {
    if (!_0xdb7da3._promptPanel) {
      return;
    }
    if (!_0x4536be()) {
      _0xdb7da3._promptPanel.classList.remove("is-resize-hover");
      return;
    }
    if (_0xdb7da3._isPromptBoxResizing) {
      _0xdb7da3._promptPanel.classList.add("is-resize-hover");
      return;
    }
    const _0x3468b9 = !_0x25fbcc(event?.target) && _0x2b5e56(event.clientY);
    _0xdb7da3._promptPanel.classList.toggle("is-resize-hover", _0x3468b9);
  };
  _0xdb7da3._promptPanel.addEventListener("pointermove", _0x212b23);
  _0xdb7da3._promptPanel.addEventListener("pointerleave", () => {
    if (!_0xdb7da3._isPromptBoxResizing) {
      _0xdb7da3._promptPanel?.classList.remove("is-resize-hover");
    }
  });
  const _0x37dcaf = event => {
    if (!_0xdb7da3._promptInputWrap || !_0xdb7da3.promptEl) {
      return;
    }
    if (!_0x4536be()) {
      return;
    }
    if (event.button !== 0) {
      return;
    }
    if (!_0x2b5e56(event.clientY)) {
      return;
    }
    if (event.target?.closest(".prompt-submit") || _0x25fbcc(event.target)) {
      return;
    }
    event.stopPropagation();
    event.preventDefault();
    const promptBoxHeightBounds = getPromptBoxHeightBounds(_0xdb7da3._promptPanel);
    const clientY = event.clientY;
    const height = _0xdb7da3.promptEl.getBoundingClientRect().height;
    _0xdb7da3._isPromptBoxResizing = true;
    _0xdb7da3._promptInputWrap.classList.add("is-resizing");
    _0xdb7da3._promptPanel.classList.add("is-resize-hover");
    const _0x5f304d = event2 => {
      event2.preventDefault();
      const promptBoxHeight = normalizePromptBoxHeight(height + (event2.clientY - clientY), promptBoxHeightBounds);
      applyPromptBoxHeight(_0xdb7da3.promptEl, promptBoxHeight);
    };
    const _0x3da6f2 = event_385ef6 => {
      event_385ef6.preventDefault();
      window.removeEventListener("pointermove", _0x5f304d);
      window.removeEventListener("pointerup", _0x3da6f2);
      window.removeEventListener("pointercancel", _0x3da6f2);
      const promptBoxHeight = normalizePromptBoxHeight(_0xdb7da3.promptEl?.getBoundingClientRect().height, promptBoxHeightBounds);
      applyPromptBoxHeight(_0xdb7da3.promptEl, promptBoxHeight);
      _0xdb7da3._promptInputWrap.classList.remove("is-resizing");
      _0xdb7da3._isPromptBoxResizing = false;
      _0xdb7da3._promptPanel.classList.remove("is-resize-hover");
      _0x212b23(event_385ef6);
      _0x410563.updateNodeData(_0xdb7da3.nodeId, {
        promptBoxHeight: promptBoxHeight
      });
    };
    window.addEventListener("pointermove", _0x5f304d);
    window.addEventListener("pointerup", _0x3da6f2);
    window.addEventListener("pointercancel", _0x3da6f2);
  };
  _0xdb7da3._promptPanel.addEventListener("pointerdown", _0x37dcaf);
}
