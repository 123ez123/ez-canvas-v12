import { PERSON_REPLACEMENT_MARKER_COLORS } from "./personReplacementPromptMode.js";
const escapeXml = _0x470390 => String(_0x470390).replaceAll("&", "&amp;").replaceAll("\"", "&quot;").replaceAll("<", "&lt;").replaceAll(">", "&gt;");
export function buildPersonReplacementLocationGuideSvg({
  frame = {},
  people = []
} = {}) {
  const _0x371546 = 1200;
  const _0x1506a5 = Math.max(1, Math.round(_0x371546 * (Number(frame.height) || 9) / (Number(frame.width) || 16)));
  const _0xdc5122 = [0.25, 0.5, 0.75].map(_0x24fb69 => "<path d=\"M" + _0x371546 * _0x24fb69 + " 0V" + _0x1506a5 + " M0 " + _0x1506a5 * _0x24fb69 + "H" + _0x371546 + "\"/>").join("");
  const _0x554b6e = people.map(({
    label: _0x3dbbf9,
    bbox: _0x16a085,
    markerIndex: _0x397a08
  }, _0x4ff880) => {
    const _0x3a18b1 = Math.round(_0x16a085.x * _0x371546);
    const _0x161d34 = Math.round(_0x16a085.y * _0x1506a5);
    const _0x4faa55 = "var(" + PERSON_REPLACEMENT_MARKER_COLORS[(_0x397a08 ?? _0x4ff880) % PERSON_REPLACEMENT_MARKER_COLORS.length] + ")";
    return "<g data-person-label=\"" + escapeXml(_0x3dbbf9) + "\"><rect x=\"" + _0x3a18b1 + "\" y=\"" + _0x161d34 + "\" width=\"" + Math.round(_0x16a085.width * _0x371546) + "\" height=\"" + Math.round(_0x16a085.height * _0x1506a5) + "\" rx=\"10\" fill=\"" + _0x4faa55 + "\" fill-opacity=\"0.12\" stroke=\"" + _0x4faa55 + "\" stroke-width=\"8\"/><rect x=\"" + _0x3a18b1 + "\" y=\"" + _0x161d34 + "\" width=\"72\" height=\"72\" rx=\"8\" fill=\"" + _0x4faa55 + "\"/><text x=\"" + (_0x3a18b1 + 36) + "\" y=\"" + (_0x161d34 + 55) + "\" text-anchor=\"middle\" fill=\"var(--canvas-black)\" font-family=\"Arial, sans-serif\" font-size=\"56\" font-weight=\"800\">" + escapeXml(_0x3dbbf9) + "</text></g>";
  }).join("");
  const _0x38e674 = "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"" + _0x371546 + "\" height=\"" + _0x1506a5 + "\" viewBox=\"0 0 " + _0x371546 + " " + _0x1506a5 + "\"><rect width=\"100%\" height=\"100%\" fill=\"var(--canvas-black)\"/><g stroke=\"var(--canvas-white)\" stroke-opacity=\"0.18\" stroke-width=\"2\">" + _0xdc5122 + "</g>" + _0x554b6e + "</svg>";
  return {
    dataUrl: "data:image/svg+xml;charset=utf-8," + encodeURIComponent(_0x38e674),
    width: _0x371546,
    height: _0x1506a5,
    personCount: people.length
  };
}
export function resolvePersonReplacementLocationGuidePreview(_0xcccfa0) {
  if (typeof document === "undefined" || typeof getComputedStyle !== "function") {
    return _0xcccfa0;
  }
  const computedStyle = getComputedStyle(document.documentElement);
  const _0x563eb0 = decodeURIComponent(_0xcccfa0.slice(_0xcccfa0.indexOf(",") + 1)).replace(/var\((--[a-z0-9-]+)\)/g, (_0x2019b4, _0x458181) => {
    const _0x458258 = computedStyle.getPropertyValue(_0x458181).trim();
    if (!_0x458258) {
      throw new Error("人物定位图颜色未初始化：" + _0x458181);
    }
    return escapeXml(_0x458258);
  });
  return "data:image/svg+xml;charset=utf-8," + encodeURIComponent(_0x563eb0);
}
