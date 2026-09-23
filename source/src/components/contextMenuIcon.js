import { resolveContextMenuIconDefinition } from "../utils/contextMenuIconCatalog.js";
const SVG_NS = "http://www.w3.org/2000/svg";
export function createContextMenuIcon(_0x51f458, {
  documentObject = globalThis.document,
  size = 18,
  stroke = "currentColor"
} = {}) {
  if (typeof documentObject?.createElementNS !== "function") {
    return null;
  }
  const contextMenuIconDefinition = resolveContextMenuIconDefinition(_0x51f458);
  if (!contextMenuIconDefinition) {
    return null;
  }
  const elementNS = documentObject.createElementNS(SVG_NS, "svg");
  for (const [_0x5e6b62, _0x46e6d8] of Object.entries({
    width: size,
    height: size,
    viewBox: "0 0 24 24",
    fill: "none",
    stroke: stroke,
    "stroke-width": "1.8",
    "stroke-linecap": "round",
    "stroke-linejoin": "round",
    "aria-hidden": "true",
    "data-context-menu-icon": contextMenuIconDefinition.id
  })) {
    elementNS.setAttribute(_0x5e6b62, String(_0x46e6d8));
  }
  if (elementNS.dataset) {
    elementNS.dataset.contextMenuIcon = contextMenuIconDefinition.id;
  }
  for (const [_0x54f122, _0x5e964f] of contextMenuIconDefinition.shapes) {
    const elementNS2 = documentObject.createElementNS(SVG_NS, _0x54f122);
    for (const [_0x581f2, _0x3bdc2a] of Object.entries(_0x5e964f)) {
      elementNS2.setAttribute(_0x581f2, String(_0x3bdc2a));
    }
    elementNS.appendChild(elementNS2);
  }
  return elementNS;
}
