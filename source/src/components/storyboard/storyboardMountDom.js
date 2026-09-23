import { buildStoryboardGridTemplate } from "../../core/storyboardCellUtils.js";
const SVG_NS = "http://www.w3.org/2000/svg";
export function createStoryboardScaleWrap() {
  const element = document.createElement("div");
  element.className = "storyboard-scale-wrap";
  Object.assign(element.style, {
    width: "100%",
    height: "100%",
    position: "relative",
    transformOrigin: "top left",
    transition: "transform 0.35s cubic-bezier(0.34, 1.56, 0.64, 1)"
  });
  return element;
}
export function createStoryboardContainer() {
  const element = document.createElement("div");
  element.className = "storyboard-container";
  Object.assign(element.style, {
    width: "100%",
    height: "100%",
    position: "relative",
    overflow: "hidden",
    borderRadius: "16px",
    border: "1.5px solid var(--stroke-10)",
    background: "var(--bg-node)",
    boxShadow: "var(--shadow-surface)"
  });
  return element;
}
export function createStoryboardGridElement(_0x1083a3) {
  const element = document.createElement("div");
  element.className = "cells-grid";
  Object.assign(element.style, {
    position: "absolute",
    inset: "0",
    display: "grid",
    gap: "0px",
    background: "transparent",
    zIndex: "1"
  });
  element.style.gridTemplateColumns = buildStoryboardGridTemplate(_0x1083a3.columns, _0x1083a3.cols);
  element.style.gridTemplateRows = buildStoryboardGridTemplate(_0x1083a3.rowTracks, _0x1083a3.rows);
  return element;
}
function createCollapsedGridIcon() {
  const elementNS = document.createElementNS(SVG_NS, "svg");
  elementNS.setAttribute("width", "20");
  elementNS.setAttribute("height", "20");
  elementNS.setAttribute("viewBox", "0 0 24 24");
  elementNS.setAttribute("fill", "none");
  elementNS.setAttribute("stroke", "currentColor");
  elementNS.setAttribute("stroke-width", "2");
  elementNS.style.color = "var(--text-secondary)";
  [["3", "3"], ["14", "3"], ["14", "14"], ["3", "14"]].forEach(([_0x77b587, _0x2c3183]) => {
    const elementNS2 = document.createElementNS(SVG_NS, "rect");
    elementNS2.setAttribute("x", _0x77b587);
    elementNS2.setAttribute("y", _0x2c3183);
    elementNS2.setAttribute("width", "7");
    elementNS2.setAttribute("height", "7");
    elementNS.appendChild(elementNS2);
  });
  return elementNS;
}
export function createStoryboardCollapsedBadge(_0x1b17d0) {
  const element = document.createElement("div");
  element.className = "sb-collapsed-badge";
  Object.assign(element.style, {
    position: "absolute",
    top: "8px",
    right: "8px",
    background: "var(--black-60)",
    backdropFilter: "blur(4px)",
    borderRadius: "10px",
    padding: "8px 12px",
    display: "flex",
    alignItems: "center",
    gap: "8px",
    cursor: "pointer",
    zIndex: "10",
    transition: "background 0.2s"
  });
  const element2 = document.createElement("span");
  Object.assign(element2.style, {
    color: "var(--text-primary)",
    fontSize: "15px",
    fontWeight: "600"
  });
  element2.textContent = String(_0x1b17d0);
  element.appendChild(createCollapsedGridIcon());
  element.appendChild(element2);
  return element;
}
export function createStoryboardHint(_0xda1632) {
  const element = document.createElement("div");
  element.className = "v2-storyboard-hint";
  Object.assign(element.style, {
    position: "absolute",
    top: "calc(100% + 18px)",
    left: "50%",
    transform: "translateX(-50%) scale(var(--zoom-inv, 1))",
    color: "var(--text-primary)",
    fontSize: "16px",
    fontWeight: "500",
    whiteSpace: "nowrap",
    pointerEvents: "none",
    transition: "all 0.2s",
    zIndex: "100",
    textShadow: "0 2px 4px var(--black-50)"
  });
  element.textContent = _0xda1632 ? "拖拽单元格进行互换，或拖出生成新图" : "双击进入分镜编辑";
  return element;
}
