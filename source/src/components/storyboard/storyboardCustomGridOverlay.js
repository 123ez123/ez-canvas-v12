export function removeStoryboardCustomGridOverlay(_0xcb8676) {
  _0xcb8676?.remove?.();
  return null;
}
export function applyStoryboardCustomGridLineSize(_0x134d91, _0x354d56, _0x23ceaa) {
  const _0x2b2879 = Math.max(0, Number(_0x23ceaa) || 0);
  const _0x4990ff = Math.max(1, Math.round(_0x2b2879)) + "px";
  const _0x47f91e = Math.max(0.5, _0x2b2879 / 2) + "px";
  const _0x49050a = Math.max(18, Math.round(_0x2b2879)) + "px";
  if (typeof _0x134d91.style?.setProperty === "function") {
    _0x134d91.style.setProperty("--storyboard-grid-line-size", _0x4990ff);
    _0x134d91.style.setProperty("--storyboard-grid-line-half-size", _0x47f91e);
  } else if (_0x134d91.style) {
    _0x134d91.style["--storyboard-grid-line-size"] = _0x4990ff;
    _0x134d91.style["--storyboard-grid-line-half-size"] = _0x47f91e;
  }
  if (_0x354d56 === "columns") {
    _0x134d91.style.width = _0x49050a;
  } else {
    _0x134d91.style.height = _0x49050a;
  }
}
function createGridLine({
  editable: _0x4149c0,
  axis: _0x28c09f,
  index: _0x750dab,
  position: _0x544d22,
  lineSize: _0x1ece25,
  onPointerDown: _0x3f6c9e
}) {
  const element = document.createElement(_0x4149c0 ? "button" : "div");
  if (_0x4149c0) {
    element.type = "button";
  }
  const _0x2790dc = _0x28c09f === "columns";
  element.className = _0x4149c0 ? "storyboard-custom-grid-handle storyboard-custom-grid-handle-" + (_0x2790dc ? "vertical" : "horizontal") : "storyboard-custom-grid-line storyboard-custom-grid-line-" + (_0x2790dc ? "vertical" : "horizontal");
  element.dataset.axis = _0x28c09f;
  element.dataset.index = String(_0x750dab);
  element.setAttribute("aria-label", _0x2790dc ? "Move vertical split line" : "Move horizontal split line");
  if (_0x2790dc) {
    element.style.left = _0x544d22;
  } else {
    element.style.top = _0x544d22;
  }
  applyStoryboardCustomGridLineSize(element, _0x28c09f, _0x1ece25);
  if (_0x4149c0) {
    element.addEventListener("pointerdown", _0x1c9e33 => _0x3f6c9e?.(_0x1c9e33, _0x28c09f, _0x750dab));
  }
  return element;
}
export function renderStoryboardCustomGridOverlay({
  grid: element_2a8511,
  overlay: _0x314c4e,
  editable: _0x97f7e7,
  layout: _0x52b644,
  lineSize: _0x585bfb,
  getLinePosition: _0x2eabac,
  onPointerDown: _0x3d7b56
} = {}) {
  if (!element_2a8511) {
    return _0x314c4e || null;
  }
  const _0x4a4e55 = _0x52b644.cols > 1 || _0x52b644.rows > 1;
  if (!_0x4a4e55) {
    return removeStoryboardCustomGridOverlay(_0x314c4e);
  }
  let element_306a8b = _0x314c4e;
  if (!element_306a8b || element_306a8b.parentNode !== element_2a8511) {
    element_306a8b = document.createElement("div");
    element_306a8b.className = "storyboard-custom-grid-overlay";
    element_2a8511.appendChild(element_306a8b);
  }
  element_306a8b.replaceChildren();
  element_306a8b.classList.toggle("is-editable", _0x97f7e7);
  const _0x133a22 = _0x52b644.columns.reduce((_0x1a72e9, _0x513544) => _0x1a72e9 + _0x513544, 0);
  const _0x3c24ee = _0x52b644.rowTracks.reduce((_0x5c7f70, _0x4b99cd) => _0x5c7f70 + _0x4b99cd, 0);
  let _0x1ea069 = 0;
  for (let _0xa61444 = 0; _0xa61444 < _0x52b644.columns.length - 1; _0xa61444 += 1) {
    _0x1ea069 += _0x52b644.columns[_0xa61444];
    element_306a8b.appendChild(createGridLine({
      editable: _0x97f7e7,
      axis: "columns",
      index: _0xa61444,
      position: _0x2eabac(_0x1ea069, _0x133a22),
      lineSize: _0x585bfb,
      onPointerDown: _0x3d7b56
    }));
  }
  let _0x27022d = 0;
  for (let _0x460660 = 0; _0x460660 < _0x52b644.rowTracks.length - 1; _0x460660 += 1) {
    _0x27022d += _0x52b644.rowTracks[_0x460660];
    element_306a8b.appendChild(createGridLine({
      editable: _0x97f7e7,
      axis: "rows",
      index: _0x460660,
      position: _0x2eabac(_0x27022d, _0x3c24ee),
      lineSize: _0x585bfb,
      onPointerDown: _0x3d7b56
    }));
  }
  return element_306a8b;
}
