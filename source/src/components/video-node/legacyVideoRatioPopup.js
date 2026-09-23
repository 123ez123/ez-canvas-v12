const LEGACY_VIDEO_RATIO_WRAP_SELECTOR = ".img-ratio-wrap:not([data-ui-schema-composite-field])";
export function getLegacyVideoRatioWrap(_0x3f381e) {
  return _0x3f381e?.querySelector?.(LEGACY_VIDEO_RATIO_WRAP_SELECTOR) || null;
}
function getLegacyFallbackElement(element_45cd36) {
  if (!element_45cd36) {
    return null;
  }
  if (element_45cd36.closest?.("[data-ui-schema-composite-field]")) {
    return null;
  } else {
    return element_45cd36;
  }
}
export function restoreLegacyVideoRatioPopupAfterSync({
  footer: _0x35f427,
  fallbackPopup: _0x7d9852
} = {}) {
  const _0x2f6d84 = () => {
    const legacyFallbackElement = getLegacyVideoRatioWrap(_0x35f427)?.querySelector?.(".img-ratio-popup") || getLegacyFallbackElement(_0x7d9852);
    legacyFallbackElement?.classList?.add?.("show");
  };
  _0x2f6d84();
  const _0x25ee27 = typeof requestAnimationFrame === "function" ? requestAnimationFrame : _0xaa57b0 => setTimeout(_0xaa57b0, 0);
  _0x25ee27(_0x2f6d84);
}
export function syncLegacyVideoRatioFooter({
  footer: _0x3b80be,
  fallbackLabel: _0xe8a212,
  fallbackIconSlot: _0x15baed,
  labelText: _0x14c318,
  iconHtml: _0x485d9e
} = {}) {
  const legacyVideoRatioWrap = getLegacyVideoRatioWrap(_0x3b80be);
  const legacyFallbackElement = legacyVideoRatioWrap?.querySelector?.(".img-ratio-label") || getLegacyFallbackElement(_0xe8a212);
  if (legacyFallbackElement) {
    legacyFallbackElement.textContent = _0x14c318;
  }
  const legacyFallbackElement2 = legacyVideoRatioWrap?.querySelector?.(".img-ratio-icon-slot") || getLegacyFallbackElement(_0x15baed);
  if (legacyFallbackElement2) {
    legacyFallbackElement2.innerHTML = _0x485d9e;
  }
}
