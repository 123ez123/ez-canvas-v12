import { t } from "../../i18n/index.js";
const SVG_NS = "http://www.w3.org/2000/svg";
function storyboardCellText(_0x3b8231, _0x4f6c42 = {}) {
  return t("storyboard.cell." + _0x3b8231, _0x4f6c42);
}
function createEmptyPlusIcon() {
  const elementNS = document.createElementNS(SVG_NS, "svg");
  elementNS.setAttribute("width", "24");
  elementNS.setAttribute("height", "24");
  elementNS.setAttribute("viewBox", "0 0 24 24");
  elementNS.setAttribute("fill", "none");
  elementNS.setAttribute("stroke", "currentColor");
  elementNS.setAttribute("stroke-width", "1.5");
  const elementNS2 = document.createElementNS(SVG_NS, "path");
  elementNS2.setAttribute("d", "M12 3v18m9-9H3");
  elementNS.appendChild(elementNS2);
  return elementNS;
}
export function createStoryboardCellImageElement(_0x22bd28) {
  const element = document.createElement("img");
  element.className = "storyboard-cell-img";
  element.setAttribute("src", _0x22bd28);
  element.decoding = "async";
  element.loading = "eager";
  element.style.width = "100%";
  element.style.height = "100%";
  element.style.objectFit = "cover";
  element.style.pointerEvents = "none";
  element.addEventListener("error", () => {
    const parentElement = element.parentElement;
    if (!parentElement) {
      return;
    }
    parentElement.replaceChildren();
    const element2 = document.createElement("div");
    element2.style.color = "var(--text-muted)";
    element2.style.fontSize = "10px";
    element2.textContent = storyboardCellText("loadFailed");
    parentElement.appendChild(element2);
  });
  return element;
}
function createResidualImage(_0xc67967) {
  const element = document.createElement("img");
  element.className = "storyboard-empty-residual-img";
  element.setAttribute("src", _0xc67967);
  element.decoding = "async";
  element.loading = "eager";
  element.style.pointerEvents = "none";
  return element;
}
function createEmptyPlaceholder(_0x28e2ab = "empty-placeholder") {
  const element = document.createElement("div");
  element.className = _0x28e2ab;
  element.style.color = "var(--white-10)";
  element.appendChild(createEmptyPlusIcon());
  const element2 = document.createElement("span");
  element2.className = "storyboard-empty-drop-label";
  element2.textContent = storyboardCellText("dropImage");
  element.setAttribute("aria-label", element2.textContent);
  element.appendChild(element2);
  return element;
}
function createEmptyResidualContent(_0x1bde28) {
  const element = document.createElement("div");
  element.className = "storyboard-empty-residual";
  element.appendChild(createResidualImage(_0x1bde28));
  element.appendChild(createEmptyPlaceholder("empty-placeholder storyboard-empty-cutout"));
  return element;
}
function createExtractedCellContent(_0x13af20, _0x17c5a7, _0x512e08) {
  const element = document.createElement("div");
  element.className = "storyboard-extracted-cell-content";
  if (_0x512e08) {
    element.appendChild(createResidualImage(_0x512e08));
  }
  const storyboardCellImageElement = createStoryboardCellImageElement(_0x17c5a7);
  storyboardCellImageElement.classList.add("storyboard-cell-img--extracted-cutout");
  element.appendChild(storyboardCellImageElement);
  return element;
}
export function createStoryboardCellContentNode({
  cell: _0x75a09d,
  finalUrl: _0x3f7f57,
  residualUrl = ""
} = {}) {
  if (!_0x75a09d) {
    return document.createTextNode("");
  }
  if (!_0x3f7f57) {
    if (residualUrl) {
      return createEmptyResidualContent(residualUrl);
    } else {
      return createEmptyPlaceholder();
    }
  }
  if (_0x75a09d.storyboardExtractedCell === true || _0x75a09d.storyboardLockedCell === true) {
    return createExtractedCellContent(_0x75a09d, _0x3f7f57, residualUrl);
  }
  return createStoryboardCellImageElement(_0x3f7f57);
}
export function buildReusableStoryboardCellImageMap(_0x2ee6ce) {
  const map = new Map();
  if (!_0x2ee6ce) {
    return map;
  }
  _0x2ee6ce.forEach(_0x498013 => {
    const _0x2b2333 = _0x498013?.querySelector?.(".cell-content-wrap");
    const _0xa9a13d = _0x2b2333?.querySelector?.(".storyboard-cell-img");
    if (!_0xa9a13d || _0xa9a13d.tagName !== "IMG") {
      return;
    }
    const attribute = _0xa9a13d.getAttribute("src") || "";
    if (attribute && !map.has(attribute)) {
      map.set(attribute, _0xa9a13d);
    }
  });
  return map;
}
export function cloneReusableStoryboardCellImage(_0x3c59e6, _0x3baffb) {
  const _0x1f59fd = _0x3baffb?.get?.(_0x3c59e6);
  if (!_0x1f59fd || _0x1f59fd.tagName !== "IMG") {
    return null;
  }
  const element_4b3ca5 = _0x1f59fd.cloneNode(false);
  element_4b3ca5.classList.remove("is-cell-preloading", "is-cell-ready");
  element_4b3ca5.classList.add("storyboard-cell-img");
  element_4b3ca5.setAttribute("src", _0x3c59e6);
  element_4b3ca5.decoding = "async";
  element_4b3ca5.loading = "eager";
  element_4b3ca5.style.width = "100%";
  element_4b3ca5.style.height = "100%";
  element_4b3ca5.style.objectFit = "cover";
  element_4b3ca5.style.pointerEvents = "none";
  element_4b3ca5.style.position = "";
  element_4b3ca5.style.inset = "";
  element_4b3ca5.style.opacity = "";
  element_4b3ca5.style.transition = "";
  return element_4b3ca5;
}
