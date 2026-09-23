const FALLBACK_PIXEL_TOOL_PALETTE = Object.freeze({
  checkerLight: "white",
  checkerDark: "rgba(0, 0, 0, 0.12)",
  maskPreviewFill: "rgba(0, 0, 0, 0.5)",
  maskPreviewStroke: "rgba(0, 0, 0, 0.9)",
  toolCursorStroke: "white",
  toolCursorFill: "transparent",
  selectionOverlay: "rgba(0, 0, 0, 0.5)"
});
const TOKEN_BY_KEY = Object.freeze({
  checkerLight: "--pixel-checker-light",
  checkerDark: "--pixel-checker-dark",
  maskPreviewFill: "--pixel-mask-preview-fill",
  maskPreviewStroke: "--pixel-mask-preview-stroke",
  toolCursorStroke: "--pixel-tool-cursor-stroke",
  toolCursorFill: "--pixel-tool-cursor-fill",
  selectionOverlay: "--pixel-selection-overlay"
});
function getRootElement() {
  try {
    if (typeof document !== "undefined") {
      return document.documentElement;
    } else {
      return null;
    }
  } catch {
    return null;
  }
}
function readCssToken(_0x16c0dd) {
  try {
    const rootElement = getRootElement();
    if (!rootElement || typeof getComputedStyle !== "function") {
      return "";
    }
    if (rootElement.classList?.contains("is-canvas-theme-light")) {
      const _0x5dc5de = getComputedStyle(rootElement).getPropertyValue(_0x16c0dd).trim();
      if (_0x5dc5de) {
        return _0x5dc5de;
      }
    }
    const _0x30a462 = document.getElementById?.("v2-wrap");
    if (_0x30a462?.classList?.contains("theme-light")) {
      const _0x12ae79 = getComputedStyle(_0x30a462).getPropertyValue(_0x16c0dd).trim();
      if (_0x12ae79) {
        return _0x12ae79;
      }
    }
    return getComputedStyle(rootElement).getPropertyValue(_0x16c0dd).trim();
  } catch {
    return "";
  }
}
export function getPixelToolPalette() {
  return Object.fromEntries(Object.entries(TOKEN_BY_KEY).map(([_0x12464b, _0x5c490f]) => [_0x12464b, readCssToken(_0x5c490f) || FALLBACK_PIXEL_TOOL_PALETTE[_0x12464b]]));
}
export function createPixelCheckerboardPattern(_0x578a0b, _0x1c9d1d = 1) {
  if (!_0x578a0b) {
    return null;
  }
  const ownerDocument = typeof document !== "undefined" && document || _0x578a0b.canvas?.ownerDocument || null;
  if (!ownerDocument?.createElement) {
    return null;
  }
  const pixelToolPalette = getPixelToolPalette();
  const element = ownerDocument.createElement("canvas");
  const _0x135263 = Math.max(4, Math.round((Number(_0x1c9d1d) || 1) * 8));
  element.width = _0x135263 * 2;
  element.height = _0x135263 * 2;
  const context = element.getContext("2d");
  if (!context) {
    return null;
  }
  context.fillStyle = pixelToolPalette.checkerLight;
  context.fillRect(0, 0, _0x135263 * 2, _0x135263 * 2);
  context.fillStyle = pixelToolPalette.checkerDark;
  context.fillRect(0, 0, _0x135263, _0x135263);
  context.fillRect(_0x135263, _0x135263, _0x135263, _0x135263);
  return _0x578a0b.createPattern(element, "repeat");
}
