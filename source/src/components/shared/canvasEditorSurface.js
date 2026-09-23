import { worldToScreen } from "../../core/math.js";
export function createCanvasEditorSurface(_0x3504a0 = document) {
  const element = _0x3504a0.createElement("div");
  element.className = "v2-annotate-overlay";
  const element2 = _0x3504a0.createElement("div");
  element2.className = "v2-annotate-container";
  const element3 = _0x3504a0.createElement("div");
  element3.className = "v2-annotate-stage";
  element2.appendChild(element3);
  return {
    overlay: element,
    container: element2,
    stage: element3
  };
}
export function createCanvasMediaFocusSurface({
  root: _0x27ea5c,
  target: _0x4f88e9,
  documentObject = document
}) {
  const element = documentObject.createElement("div");
  element.className = "canvas-media-controls-layer";
  const element2 = documentObject.createElement("div");
  element2.className = "canvas-media-focus-dim";
  element.append(element2);
  _0x27ea5c?.setAttribute("data-canvas-media-focus", "");
  _0x4f88e9?.setAttribute("data-canvas-media-focus-target", "");
  return {
    overlay: element,
    update(node) {
      element2.style.left = node.x + "px";
      element2.style.top = node.y + "px";
      element2.style.width = node.width + "px";
      element2.style.height = node.height + "px";
    },
    release() {
      _0x27ea5c?.removeAttribute("data-canvas-media-focus");
      _0x4f88e9?.removeAttribute("data-canvas-media-focus-target");
      element.remove();
    }
  };
}
export function positionCanvasEditorSurface(_0x133dd7, node, _0x15bbc6) {
  const _0x21a53d = worldToScreen(node.x, node.y, _0x15bbc6);
  const _0x19f236 = Math.round(node.width * _0x15bbc6.zoom);
  const _0x5e481c = Math.round(node.height * _0x15bbc6.zoom);
  _0x133dd7.style.left = Math.round(_0x21a53d.x) + "px";
  _0x133dd7.style.top = Math.round(_0x21a53d.y) + "px";
  _0x133dd7.style.width = _0x19f236 + "px";
  _0x133dd7.style.height = _0x5e481c + "px";
  return {
    ..._0x21a53d,
    width: _0x19f236,
    height: _0x5e481c
  };
}
export function renderCanvasEditorSubmitButton(_0x7b5d8c) {
  const _0x30a6c2 = String(_0x7b5d8c).replace(/&/g, "&amp;").replace(/"/g, "&quot;");
  return "<button class=\"v2-expand-toolbar-btn go img-gen-btn\" title=\"" + _0x30a6c2 + "\" aria-label=\"" + _0x30a6c2 + "\">\n    <svg width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><path d=\"M12 19V5\"/><path d=\"M5 12l7-7 7 7\"/></svg>\n  </button>";
}
export function positionCanvasEditorToolbar(element_5a9393, {
  center: _0x5b20a2,
  top: _0x428be2
}, _0x3e7b34 = window) {
  const _0x4df118 = element_5a9393.getBoundingClientRect().width / 2;
  element_5a9393.style.left = Math.max(12 + _0x4df118, Math.min(_0x3e7b34.innerWidth - 12 - _0x4df118, _0x5b20a2)) + "px";
  element_5a9393.style.top = Math.max(12, Math.min(_0x3e7b34.innerHeight - element_5a9393.offsetHeight - 12, _0x428be2)) + "px";
  element_5a9393.style.bottom = "auto";
  element_5a9393.style.transform = "translateX(-50%)";
}
