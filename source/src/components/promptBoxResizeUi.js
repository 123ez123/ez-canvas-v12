import { applyPromptBoxHeight, getPromptBoxHeightBounds, normalizePromptBoxHeight } from "./promptBoxResize.js";
const EDGE_HIT_TOP_OFFSET = 20;
const EDGE_HIT_BOTTOM_OFFSET = 10;
export function syncPromptBoxSizeFromData(_0x3d5fae, _0x484707 = _0x3d5fae?._data) {
  if (!_0x3d5fae?.promptEl || _0x3d5fae._isPromptBoxResizing) {
    return;
  }
  const promptBoxHeightBounds = getPromptBoxHeightBounds(_0x3d5fae._promptPanel);
  const promptBoxHeight = normalizePromptBoxHeight(_0x484707?.promptBoxHeight, promptBoxHeightBounds);
  applyPromptBoxHeight(_0x3d5fae.promptEl, promptBoxHeight);
}
export function setupPromptBoxResize(_0x4e1ca8, {
  store: _0x5f274f,
  getStateSnapshot: _0x29f83c
}) {
  if (!_0x4e1ca8?._promptPanel || _0x4e1ca8._promptResizeHandle) {
    return;
  }
  _0x4e1ca8._promptResizeHandle = true;
  const _0x4b357f = () => _0x29f83c().ui?.promptBoxResizeEnabled !== false && !_0x4e1ca8._promptPanel.classList.contains("is-prompt-expanded");
  const _0x397b77 = _0x552024 => !!_0x552024?.closest(".floating-menu, .img-model-menu");
  const _0xb57749 = _0x3fdd96 => {
    const boundingClientRect = _0x4e1ca8._promptPanel.getBoundingClientRect();
    return _0x3fdd96 >= boundingClientRect.bottom - EDGE_HIT_TOP_OFFSET && _0x3fdd96 <= boundingClientRect.bottom + EDGE_HIT_BOTTOM_OFFSET;
  };
  const _0x23b67c = event => {
    if (!_0x4e1ca8._promptPanel) {
      return;
    }
    if (!_0x4b357f()) {
      _0x4e1ca8._promptPanel.classList.remove("is-resize-hover");
      return;
    }
    if (_0x4e1ca8._isPromptBoxResizing) {
      _0x4e1ca8._promptPanel.classList.add("is-resize-hover");
      return;
    }
    const _0xed4ec8 = !_0x397b77(event?.target) && _0xb57749(event.clientY);
    _0x4e1ca8._promptPanel.classList.toggle("is-resize-hover", _0xed4ec8);
  };
  const _0x810793 = () => {
    if (!_0x4e1ca8._isPromptBoxResizing) {
      _0x4e1ca8._promptPanel?.classList.remove("is-resize-hover");
    }
  };
  const _0x353edd = () => {
    _0x4e1ca8._promptPanel?.removeEventListener("pointerdown", _0x3d8bf2);
    _0x4e1ca8._promptPanel?.removeEventListener("pointermove", _0x23b67c);
    _0x4e1ca8._promptPanel?.removeEventListener("pointerleave", _0x810793);
    _0x4e1ca8._promptPanel?.classList.remove("is-resize-hover");
  };
  const _0x3d8bf2 = event => {
    if (!_0x4e1ca8._promptInputWrap || !_0x4e1ca8.promptEl) {
      return;
    }
    if (!_0x4b357f()) {
      return;
    }
    if (event.button !== 0) {
      return;
    }
    if (!_0xb57749(event.clientY)) {
      return;
    }
    if (event.target?.closest(".prompt-submit") || _0x397b77(event.target)) {
      return;
    }
    event.stopPropagation();
    event.preventDefault();
    const promptBoxHeightBounds = getPromptBoxHeightBounds(_0x4e1ca8._promptPanel);
    const clientY = event.clientY;
    const height = _0x4e1ca8.promptEl.getBoundingClientRect().height;
    _0x4e1ca8._isPromptBoxResizing = true;
    _0x4e1ca8._promptInputWrap.classList.add("is-resizing");
    _0x4e1ca8._promptPanel.classList.add("is-resize-hover");
    const _0x51b9de = event2 => {
      event2.preventDefault();
      const promptBoxHeight = normalizePromptBoxHeight(height + (event2.clientY - clientY), promptBoxHeightBounds);
      applyPromptBoxHeight(_0x4e1ca8.promptEl, promptBoxHeight);
    };
    const _0x2d9614 = event_3316cd => {
      event_3316cd.preventDefault();
      window.removeEventListener("pointermove", _0x51b9de);
      window.removeEventListener("pointerup", _0x2d9614);
      window.removeEventListener("pointercancel", _0x2d9614);
      const promptBoxHeight = normalizePromptBoxHeight(_0x4e1ca8.promptEl?.getBoundingClientRect().height, promptBoxHeightBounds);
      applyPromptBoxHeight(_0x4e1ca8.promptEl, promptBoxHeight);
      _0x4e1ca8._promptInputWrap.classList.remove("is-resizing");
      _0x4e1ca8._isPromptBoxResizing = false;
      _0x4e1ca8._promptPanel.classList.remove("is-resize-hover");
      _0x23b67c(event_3316cd);
      _0x5f274f.updateNodeData(_0x4e1ca8.nodeId, {
        promptBoxHeight: promptBoxHeight
      });
    };
    window.addEventListener("pointermove", _0x51b9de);
    window.addEventListener("pointerup", _0x2d9614);
    window.addEventListener("pointercancel", _0x2d9614);
    _0x4e1ca8._promptResizeCleanup = () => {
      _0x353edd();
      window.removeEventListener("pointermove", _0x51b9de);
      window.removeEventListener("pointerup", _0x2d9614);
      window.removeEventListener("pointercancel", _0x2d9614);
    };
  };
  _0x4e1ca8._promptPanel.addEventListener("pointermove", _0x23b67c);
  _0x4e1ca8._promptPanel.addEventListener("pointerleave", _0x810793);
  _0x4e1ca8._promptPanel.addEventListener("pointerdown", _0x3d8bf2);
  _0x4e1ca8._promptResizeCleanup = _0x353edd;
}
