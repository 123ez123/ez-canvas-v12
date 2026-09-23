import { t } from "../../i18n/index.js";
const SVG_NS = "http://www.w3.org/2000/svg";
export function storyboardToolbarText(_0x260c37, _0x5a23e6 = {}) {
  return t("storyboard.toolbar." + _0x260c37, _0x5a23e6);
}
export function createStoryboardToolbarSvg(_0x1fae3e, _0xb696cc, _0xa7de78) {
  const elementNS = document.createElementNS(SVG_NS, "svg");
  elementNS.setAttribute("width", String(_0x1fae3e));
  elementNS.setAttribute("height", String(_0xb696cc));
  elementNS.setAttribute("viewBox", "0 0 24 24");
  elementNS.setAttribute("fill", "none");
  elementNS.setAttribute("stroke", "currentColor");
  elementNS.setAttribute("stroke-width", String(_0xa7de78));
  return elementNS;
}
function createSvgElement(_0x41b47f, _0x5ae12e = {}) {
  const elementNS = document.createElementNS(SVG_NS, _0x41b47f);
  for (const [_0x39ef75, _0x2ed7c3] of Object.entries(_0x5ae12e)) {
    elementNS.setAttribute(_0x39ef75, String(_0x2ed7c3));
  }
  return elementNS;
}
export function createStoryboardCustomGridIcon() {
  const storyboardToolbarSvg = createStoryboardToolbarSvg(16, 16, 2);
  storyboardToolbarSvg.appendChild(createSvgElement("rect", {
    x: 4,
    y: 4,
    width: 16,
    height: 16,
    rx: 2
  }));
  storyboardToolbarSvg.appendChild(createSvgElement("path", {
    d: "M10 4v16"
  }));
  storyboardToolbarSvg.appendChild(createSvgElement("path", {
    d: "M4 14h16"
  }));
  storyboardToolbarSvg.appendChild(createSvgElement("circle", {
    cx: 10,
    cy: 9,
    r: 1.6
  }));
  storyboardToolbarSvg.appendChild(createSvgElement("circle", {
    cx: 15,
    cy: 14,
    r: 1.6
  }));
  return storyboardToolbarSvg;
}
export function setStoryboardSplitLinesButtonContent(element_5a58ae) {
  if (!element_5a58ae) {
    return;
  }
  element_5a58ae.replaceChildren(createStoryboardCustomGridIcon());
}
function createToolbarChevron() {
  const storyboardToolbarSvg = createStoryboardToolbarSvg(10, 10, 2.5);
  storyboardToolbarSvg.classList.add("ftb-chevron");
  storyboardToolbarSvg.setAttribute("stroke", "var(--text-primary)");
  storyboardToolbarSvg.style.marginLeft = "2px";
  storyboardToolbarSvg.style.transition = "transform 0.2s cubic-bezier(0.34, 1.56, 0.64, 1)";
  storyboardToolbarSvg.appendChild(createSvgElement("polyline", {
    points: "6 9 12 15 18 9"
  }));
  return storyboardToolbarSvg;
}
function createToolbarDivider() {
  const element = document.createElement("div");
  element.className = "ftb-divider";
  Object.assign(element.style, {
    width: "1px",
    height: "14px",
    background: "var(--white-10)",
    margin: "0 4px"
  });
  return element;
}
function createAspectButton(_0x33e467) {
  const element = document.createElement("button");
  element.className = "ftb-btn act-aspect";
  element.setAttribute("aria-label", storyboardToolbarText("toggleAspect"));
  const storyboardToolbarSvg = createStoryboardToolbarSvg(14, 14, 2);
  storyboardToolbarSvg.appendChild(createSvgElement("rect", {
    x: 3,
    y: 3,
    width: 18,
    height: 18,
    rx: 2,
    ry: 2
  }));
  const element2 = document.createElement("span");
  element2.textContent = storyboardToolbarText("aspectLabel", {
    aspectRatio: _0x33e467.aspectRatio || "1:1"
  });
  element.appendChild(storyboardToolbarSvg);
  element.appendChild(element2);
  element.appendChild(createToolbarChevron());
  return element;
}
function createGridButton(_0x191512) {
  const element = document.createElement("button");
  element.className = "ftb-btn act-grid";
  element.setAttribute("aria-label", storyboardToolbarText("toggleGrid"));
  const storyboardToolbarSvg = createStoryboardToolbarSvg(14, 14, 2);
  [{
    x: 3,
    y: 3
  }, {
    x: 14,
    y: 3
  }, {
    x: 14,
    y: 14
  }, {
    x: 3,
    y: 14
  }].forEach(_0x3ed63b => {
    storyboardToolbarSvg.appendChild(createSvgElement("rect", {
      x: _0x3ed63b.x,
      y: _0x3ed63b.y,
      width: 7,
      height: 7
    }));
  });
  const element2 = document.createElement("span");
  element2.textContent = storyboardToolbarText("gridLabel", {
    cols: _0x191512.cols || 2,
    rows: _0x191512.rows || 2
  });
  element.appendChild(storyboardToolbarSvg);
  element.appendChild(element2);
  element.appendChild(createToolbarChevron());
  return element;
}
function createSplitLinesButton() {
  const element = document.createElement("button");
  element.className = "ftb-btn icon-only storyboard-split-lines-trigger act-split-lines";
  element.dataset.tooltip = storyboardToolbarText("adjustSplitLines");
  element.setAttribute("aria-label", storyboardToolbarText("adjustSplitLines"));
  setStoryboardSplitLinesButtonContent(element);
  return element;
}
function createEditButton(_0x228e1e) {
  const element = document.createElement("button");
  element.className = "ftb-btn icon-only act-edit";
  if (_0x228e1e) {
    element.classList.add("active");
  }
  element.dataset.tooltip = _0x228e1e ? storyboardToolbarText("exitEdit") : storyboardToolbarText("edit");
  element.setAttribute("aria-label", _0x228e1e ? storyboardToolbarText("exitEdit") : storyboardToolbarText("edit"));
  const storyboardToolbarSvg = createStoryboardToolbarSvg(16, 16, 2);
  storyboardToolbarSvg.appendChild(createSvgElement("path", {
    d: "M12 20h9"
  }));
  storyboardToolbarSvg.appendChild(createSvgElement("path", {
    d: "M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"
  }));
  element.appendChild(storyboardToolbarSvg);
  return element;
}
function createComposeButton() {
  const element = document.createElement("button");
  element.className = "ftb-btn icon-only act-compose";
  element.dataset.tooltip = storyboardToolbarText("compose");
  element.setAttribute("aria-label", storyboardToolbarText("compose"));
  const storyboardToolbarSvg = createStoryboardToolbarSvg(16, 16, 2);
  storyboardToolbarSvg.appendChild(createSvgElement("path", {
    d: "M12 3v18m9-9H3"
  }));
  element.appendChild(storyboardToolbarSvg);
  return element;
}
function createClearButton() {
  const element = document.createElement("button");
  element.className = "ftb-btn icon-only act-clear";
  element.dataset.tooltip = storyboardToolbarText("clear");
  element.setAttribute("aria-label", storyboardToolbarText("clear"));
  const storyboardToolbarSvg = createStoryboardToolbarSvg(16, 16, 2);
  storyboardToolbarSvg.appendChild(createSvgElement("polyline", {
    points: "3 6 5 6 21 6"
  }));
  storyboardToolbarSvg.appendChild(createSvgElement("path", {
    d: "M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a1 1 0 0 1 1-1h4a1 1 0 0 1 1 1v2"
  }));
  element.appendChild(storyboardToolbarSvg);
  return element;
}
function createCollapseButton(_0x90c1aa) {
  const element = document.createElement("button");
  element.className = "ftb-btn icon-only act-collapse";
  element.dataset.tooltip = _0x90c1aa ? storyboardToolbarText("expand") : storyboardToolbarText("collapse");
  element.setAttribute("aria-label", _0x90c1aa ? storyboardToolbarText("expand") : storyboardToolbarText("collapse"));
  const storyboardToolbarSvg = createStoryboardToolbarSvg(16, 16, 2);
  storyboardToolbarSvg.appendChild(createSvgElement("polyline", {
    points: _0x90c1aa ? "6 9 12 15 18 9" : "18 15 12 9 6 15"
  }));
  element.appendChild(storyboardToolbarSvg);
  return element;
}
export function createStoryboardToolbar({
  data: _0x510cdb,
  isEditing = false,
  isCollapsed = false
} = {}) {
  const element = document.createElement("div");
  element.className = "node-floating-toolbar storyboard-toolbar";
  Object.assign(element.style, {
    display: "flex",
    alignItems: "center",
    gap: "4px"
  });
  element.appendChild(createAspectButton(_0x510cdb || {}));
  element.appendChild(createGridButton(_0x510cdb || {}));
  element.appendChild(createToolbarDivider());
  element.appendChild(createSplitLinesButton());
  element.appendChild(createEditButton(isEditing));
  element.appendChild(createComposeButton());
  element.appendChild(createClearButton());
  element.appendChild(createCollapseButton(isCollapsed));
  return element;
}
