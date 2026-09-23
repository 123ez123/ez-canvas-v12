export function createLinkCursor(_0x7179f4 = {}) {
  const _0x38f4c8 = _0x7179f4 && typeof _0x7179f4 === "object" ? _0x7179f4 : {};
  const _0x314d6c = {
    small: 24,
    medium: 36,
    large: 48
  };
  const _0x172079 = {
    small: 4,
    medium: 6,
    large: 8
  };
  const _0x32e479 = Object.prototype.hasOwnProperty.call(_0x314d6c, _0x38f4c8.size) ? _0x38f4c8.size : "small";
  const strokeColor = _0x38f4c8.strokeColor || "white";
  const fillColor = _0x38f4c8.fillColor || "white";
  const fillOpacity = _0x38f4c8.fillOpacity ?? "0.18";
  const fallback = _0x38f4c8.fallback || "crosshair";
  const _0x6c3779 = _0x314d6c[_0x32e479];
  const _0x350331 = _0x172079[_0x32e479];
  const _0x3e07b9 = _0x32e479 === "small" ? fallback : "var(--viewport-edge-cursor, " + createLinkCursor({
    ..._0x38f4c8,
    size: "small"
  }).replace(/, [^,]+$/, "") + "), " + fallback;
  const _0x278307 = "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"" + _0x6c3779 + "\" height=\"" + _0x6c3779 + "\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"" + strokeColor + "\" stroke-width=\"1.5\" stroke-linecap=\"round\" stroke-linejoin=\"round\"><path d=\"M4 4l7.07 16.97 2.51-7.39 7.39-2.51L4 4z\" fill=\"" + fillColor + "\" fill-opacity=\"" + fillOpacity + "\"/><circle cx=\"20\" cy=\"20\" r=\"2.5\" fill=\"" + strokeColor + "\"/><path d=\"M12 12 Q 17 12 19 18\" stroke-dasharray=\"3 3\"/></svg>";
  return "url(\"data:image/svg+xml;charset=utf-8," + encodeURIComponent(_0x278307) + "\") " + _0x350331 + " " + _0x350331 + ", " + _0x3e07b9;
}
export function createRotateCursor(_0x439525 = {}) {
  const _0x47a12a = _0x439525 && typeof _0x439525 === "object" ? _0x439525 : {};
  const strokeColor = _0x47a12a.strokeColor || "#17191f";
  const outlineColor = _0x47a12a.outlineColor || "#ffffff";
  const fallback = _0x47a12a.fallback || "grab";
  const _0x11d4f9 = "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"28\" height=\"28\" viewBox=\"0 0 28 28\" fill=\"none\"><path d=\"M20.7 8.1A9 9 0 1 0 22 18.3\" stroke=\"" + outlineColor + "\" stroke-width=\"4.2\" stroke-linecap=\"round\"/><path d=\"M20.7 8.1A9 9 0 1 0 22 18.3\" stroke=\"" + strokeColor + "\" stroke-width=\"2\" stroke-linecap=\"round\"/><path d=\"M16.5 7.9h4.6V3.3\" stroke=\"" + outlineColor + "\" stroke-width=\"4.2\" stroke-linecap=\"round\" stroke-linejoin=\"round\"/><path d=\"M16.5 7.9h4.6V3.3\" stroke=\"" + strokeColor + "\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\"/></svg>";
  return "url(\"data:image/svg+xml;charset=utf-8," + encodeURIComponent(_0x11d4f9) + "\") 14 14, " + fallback;
}
export function getCursorSize() {
  return localStorage.getItem("v2-cursor-style") || localStorage.getItem("cursorSize") || "small";
}
