export function createIcon(_0x2d6109, {
  size = 16,
  strokeWidth = 2
} = {}) {
  const _0x1dc13c = "http://www.w3.org/2000/svg";
  const elementNS = document.createElementNS(_0x1dc13c, "svg");
  elementNS.setAttribute("width", String(size));
  elementNS.setAttribute("height", String(size));
  elementNS.setAttribute("viewBox", "0 0 24 24");
  elementNS.setAttribute("fill", "none");
  elementNS.setAttribute("stroke", "currentColor");
  elementNS.setAttribute("stroke-width", String(strokeWidth));
  elementNS.setAttribute("stroke-linecap", "round");
  elementNS.setAttribute("stroke-linejoin", "round");
  for (const _0x2f0529 of Array.isArray(_0x2d6109) ? _0x2d6109 : [_0x2d6109]) {
    const elementNS2 = document.createElementNS(_0x1dc13c, "path");
    elementNS2.setAttribute("d", _0x2f0529);
    elementNS.appendChild(elementNS2);
  }
  return elementNS;
}
export function createIconButton({
  title: _0x37ee93,
  icon: _0x27088f,
  onClick: _0x56818d,
  type = "button",
  className = ""
}) {
  const element = document.createElement("button");
  element.className = ["web-preview-icon-btn", className].filter(Boolean).join(" ");
  element.type = type;
  element.title = _0x37ee93;
  element.appendChild(createIcon(_0x27088f, {
    size: 15
  }));
  if (typeof _0x56818d === "function") {
    element.addEventListener("click", _0x56818d);
  }
  return element;
}
export function stopNodeDragPropagation(event_2c1e72) {
  event_2c1e72.stopPropagation();
}
