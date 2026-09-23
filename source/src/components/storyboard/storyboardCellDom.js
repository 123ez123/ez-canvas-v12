export function createStoryboardCellElement({
  nodeId: _0x2607ba,
  cell: _0x7e7909,
  index: _0x51a024,
  createContentNode: _0x3390a9
} = {}) {
  const element = document.createElement("div");
  element.className = "sb-cell";
  element.id = "cell-" + _0x2607ba + "-" + _0x51a024;
  element.dataset.index = String(_0x51a024);
  Object.assign(element.style, {
    position: "relative",
    background: "var(--bg-node)",
    overflow: "hidden",
    display: "flex",
    alignItems: "center",
    justifyContent: "center"
  });
  const element2 = document.createElement("div");
  element2.className = "cell-content-wrap";
  Object.assign(element2.style, {
    width: "100%",
    height: "100%",
    display: "flex",
    alignItems: "center",
    justifyContent: "center"
  });
  element2.appendChild(_0x3390a9?.(_0x7e7909, _0x51a024));
  const element3 = document.createElement("div");
  element3.className = "cell-overlay";
  Object.assign(element3.style, {
    position: "absolute",
    inset: "0",
    pointerEvents: "none",
    border: "1.5px solid transparent",
    transition: "all 0.2s"
  });
  element.appendChild(element2);
  element.appendChild(element3);
  return element;
}
export function appendStoryboardCellElements({
  grid: _0x2bba53,
  nodeId: _0x984d26,
  cells: _0x50a8f1,
  createContentNode: _0x1e5d3f,
  applyCellCropStyles: _0x347166
} = {}) {
  const _0x862061 = [];
  (_0x50a8f1 || []).forEach((_0x258937, _0x968895) => {
    const storyboardCellElement = createStoryboardCellElement({
      nodeId: _0x984d26,
      cell: _0x258937,
      index: _0x968895,
      createContentNode: _0x1e5d3f
    });
    _0x2bba53?.appendChild?.(storyboardCellElement);
    _0x862061.push(storyboardCellElement);
    _0x347166?.(storyboardCellElement, _0x258937, _0x968895);
  });
  return _0x862061;
}
export function rebuildStoryboardGridCellElements({
  grid: element_5c8392,
  nodeId: _0x4321a6,
  cells: _0x59306f,
  createContentNode: _0x5ae05a,
  applyCellCropStyles: _0x2144b9
} = {}) {
  if (!element_5c8392) {
    return [];
  }
  element_5c8392.replaceChildren();
  return appendStoryboardCellElements({
    grid: element_5c8392,
    nodeId: _0x4321a6,
    cells: _0x59306f,
    createContentNode: _0x5ae05a,
    applyCellCropStyles: _0x2144b9
  });
}
