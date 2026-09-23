import { WEB_PREVIEW_MAX_TABS, getWebPreviewTabDisplayTitle, normalizeWebPreviewTabs } from "../../modules/webPreviewTabs.js";
import { createIcon } from "./webPreviewDomUtils.js";
export class WebPreviewTabBarView {
  constructor({
    onActivate: _0x34dedd,
    onClose: _0x286cee,
    onAdd: _0x4289b1
  } = {}) {
    this._onActivate = _0x34dedd;
    this._onClose = _0x286cee;
    this._onAdd = _0x4289b1;
    this._root = document.createElement("div");
    this._root.className = "web-preview-tabbar";
    this._tabsWrap = document.createElement("div");
    this._tabsWrap.className = "web-preview-tabs";
    this._addButton = document.createElement("button");
    this._addButton.type = "button";
    this._addButton.className = "web-preview-tab-add";
    this._addButton.appendChild(createIcon("M12 5v14M5 12h14", {
      size: 16
    }));
    this._addButton.addEventListener("click", () => this._onAdd?.());
    this._root.appendChild(this._tabsWrap);
  }
  get element() {
    return this._root;
  }
  setTabs(_0x274082 = {}) {
    const webPreviewTabs = normalizeWebPreviewTabs(_0x274082);
    this._tabsWrap.replaceChildren(...webPreviewTabs.tabs.map(_0xa801c1 => this._createTabButton(_0xa801c1, webPreviewTabs.activeTabId)), this._addButton);
    this._addButton.disabled = webPreviewTabs.tabs.length >= WEB_PREVIEW_MAX_TABS;
    this._addButton.hidden = webPreviewTabs.tabs.length >= WEB_PREVIEW_MAX_TABS;
  }
  _createTabButton(_0x1915b9, _0x5cd0ee) {
    const element = document.createElement("div");
    element.className = "web-preview-tab";
    if (_0x1915b9.id === _0x5cd0ee) {
      element.classList.add("is-active");
    }
    const element2 = document.createElement("button");
    element2.type = "button";
    element2.className = "web-preview-tab-main";
    element2.addEventListener("click", () => this._onActivate?.(_0x1915b9.id));
    if (_0x1915b9.faviconUrl) {
      const element3 = document.createElement("img");
      element3.className = "web-preview-tab-favicon";
      element3.src = _0x1915b9.faviconUrl;
      element3.alt = "";
      element3.decoding = "async";
      element3.loading = "lazy";
      element3.referrerPolicy = "no-referrer";
      element3.addEventListener("error", () => element3.remove());
      element2.appendChild(element3);
    }
    const element3 = document.createElement("span");
    element3.className = "web-preview-tab-title";
    element3.textContent = getWebPreviewTabDisplayTitle(_0x1915b9);
    element2.appendChild(element3);
    const element4 = document.createElement("button");
    element4.type = "button";
    element4.className = "web-preview-tab-close";
    element4.appendChild(createIcon("M18 6 6 18M6 6l12 12", {
      size: 13
    }));
    element4.addEventListener("click", event_48aadf => {
      event_48aadf.stopPropagation();
      this._onClose?.(_0x1915b9.id);
    });
    element.appendChild(element2);
    element.appendChild(element4);
    return element;
  }
}
