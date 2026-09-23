import { Buffer } from "node:buffer";
import { resolveContextMenuIconDefinition } from "../src/utils/contextMenuIconCatalog.js";
function escapeSvgAttribute(_0x5cdad8) {
  return String(_0x5cdad8).replaceAll("&", "&amp;").replaceAll("\"", "&quot;").replaceAll("<", "&lt;").replaceAll(">", "&gt;");
}
function renderNativeContextMenuSvg(_0x118456, _0x4c3630) {
  const _0x13e476 = _0x118456.shapes.map(([_0x5049f0, _0x999f30]) => {
    const _0x5d1fc6 = Object.entries(_0x999f30).map(([_0x326d43, _0x3d727e]) => _0x326d43 + "=\"" + escapeSvgAttribute(_0x3d727e) + "\"").join(" ");
    return "<" + _0x5049f0 + " " + _0x5d1fc6 + "/>";
  }).join("");
  return "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"" + escapeSvgAttribute(_0x4c3630) + "\" stroke-width=\"1.8\" stroke-linecap=\"round\" stroke-linejoin=\"round\">" + _0x13e476 + "</svg>";
}
export function createNativeContextMenuIconFactory(_0x5ed4bc, {
  size = 16,
  stroke = "CanvasText"
} = {}) {
  const map = new Map();
  return _0x2f2644 => {
    const contextMenuIconDefinition = resolveContextMenuIconDefinition(_0x2f2644);
    if (!contextMenuIconDefinition || typeof _0x5ed4bc?.createFromDataURL !== "function") {
      return null;
    }
    if (map.has(contextMenuIconDefinition.id)) {
      return map.get(contextMenuIconDefinition.id);
    }
    const _0x4c8d6e = renderNativeContextMenuSvg(contextMenuIconDefinition, stroke);
    const _0x37060e = "data:image/svg+xml;base64," + Buffer.from(_0x4c8d6e, "utf8").toString("base64");
    const fromDataURL = _0x5ed4bc.createFromDataURL(_0x37060e);
    if (!fromDataURL || fromDataURL.isEmpty?.() === true) {
      return null;
    }
    const _0x581fed = typeof fromDataURL.resize === "function" ? fromDataURL.resize({
      width: size,
      height: size,
      quality: "best"
    }) : fromDataURL;
    map.set(contextMenuIconDefinition.id, _0x581fed);
    return _0x581fed;
  };
}
