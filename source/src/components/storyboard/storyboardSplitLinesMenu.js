import { normalizeStoryboardGridGap, STORYBOARD_GRID_GAP_MAX } from "../../core/storyboardCellUtils.js";
export function createStoryboardSplitLinesMenu({
  getGap: _0x136d63,
  onGapChange: _0x490676
} = {}) {
  const element = document.createElement("div");
  element.className = "v2-canvas-ctx-menu v2-sb-dropdown storyboard-split-lines-menu";
  const element2 = document.createElement("div");
  element2.className = "storyboard-grid-gap-row";
  const element3 = document.createElement("span");
  element3.className = "storyboard-grid-gap-label";
  element3.textContent = "线间距";
  const element4 = document.createElement("span");
  element4.className = "storyboard-grid-gap-readout";
  const element5 = document.createElement("div");
  element5.className = "storyboard-grid-gap-control";
  const element6 = document.createElement("input");
  element6.type = "range";
  element6.min = "0";
  element6.max = String(STORYBOARD_GRID_GAP_MAX);
  element6.step = "1";
  element6.value = String(_0x136d63?.() ?? 0);
  element4.textContent = element6.value + "px";
  element6.addEventListener("input", event_1f05cd => {
    event_1f05cd.stopPropagation?.();
    const storyboardGridGap = normalizeStoryboardGridGap(event_1f05cd.target?.value, _0x136d63?.() ?? 0);
    element6.value = String(storyboardGridGap);
    element4.textContent = storyboardGridGap + "px";
    _0x490676?.(storyboardGridGap);
  });
  element6.addEventListener("pointerdown", event_3ab459 => {
    event_3ab459.stopPropagation?.();
  });
  element5.appendChild(element6);
  element2.appendChild(element3);
  element2.appendChild(element4);
  element.appendChild(element2);
  element.appendChild(element5);
  return element;
}
export function bindStoryboardSplitLinesMenuDismiss({
  menu: _0xa341b4,
  anchor: _0x29c163,
  shouldKeepOpen: _0x2240df,
  onDismiss: _0x50adc1
} = {}) {
  const _0x264222 = _0x5ed87b => {
    if (_0x2240df?.()) {
      return;
    }
    if (!_0xa341b4?.contains?.(_0x5ed87b.target) && !_0x29c163?.contains?.(_0x5ed87b.target)) {
      _0x50adc1?.();
    }
  };
  document.addEventListener("pointerdown", _0x264222);
  return _0x264222;
}
