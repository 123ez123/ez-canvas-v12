import { addWebPreviewShortcut, deleteWebPreviewHistoryUrl, deleteWebPreviewShortcut, getWebPreviewStartPageTiles, pinWebPreviewUrl, renameWebPreviewShortcut, unpinWebPreviewShortcut } from "../../services/webPreviewStartPageService.js";
import { getWebPreviewDefaultStatusText } from "./webPreviewConstants.js";
import { createIcon, stopNodeDragPropagation } from "./webPreviewDomUtils.js";
import { t } from "../../i18n/index.js";
function webPreviewText(_0x42d1e0, _0x1438fc = {}) {
  return t("webPreview." + _0x42d1e0, _0x1438fc);
}
export class WebPreviewStartPageView {
  constructor({
    statusText = getWebPreviewDefaultStatusText(),
    onOpenUrl: _0x10b722,
    showToast = globalThis.window?.showToast
  } = {}) {
    this._statusText = statusText;
    this._onOpenUrl = _0x10b722;
    this._showToast = showToast;
    this._statusIsDefault = !String(statusText || "").trim() || statusText === getWebPreviewDefaultStatusText();
    this._root = null;
    this._title = null;
    this._emptyInput = null;
    this._emptySubmit = null;
    this._hint = null;
    this._shortcutGrid = null;
    this._shortcutEditor = null;
    this._shortcutEditorMode = "add";
    this._shortcutEditorTarget = null;
    this._shortcutTitleInput = null;
    this._shortcutUrlInput = null;
    this._shortcutCancelButton = null;
    this._shortcutSaveButton = null;
    this._openShortcutMenuKey = "";
  }
  get element() {
    return this._root;
  }
  get input() {
    return this._emptyInput;
  }
  mount() {
    if (this._root) {
      return this._root;
    }
    const element = document.createElement("div");
    element.className = "web-preview-placeholder";
    const element2 = document.createElement("div");
    element2.className = "web-preview-placeholder-icon";
    element2.appendChild(createIcon("M3 4h18v16H3zM3 9h18M8 4v5", {
      size: 30,
      strokeWidth: 1.7
    }));
    element.appendChild(element2);
    const element3 = document.createElement("div");
    element3.className = "web-preview-placeholder-title";
    element3.textContent = webPreviewText("startPage.title");
    const element4 = document.createElement("div");
    element4.className = "web-preview-placeholder-hint";
    element4.textContent = this._statusText;
    const element5 = document.createElement("form");
    element5.className = "web-preview-empty-form";
    element5.addEventListener("pointerdown", stopNodeDragPropagation);
    const element6 = document.createElement("input");
    element6.className = "web-preview-empty-input";
    element6.type = "text";
    element6.inputMode = "search";
    element6.placeholder = webPreviewText("addressPlaceholder");
    element6.addEventListener("keydown", event_3f283a => {
      event_3f283a.stopPropagation();
      if (event_3f283a.key === "Escape") {
        element6.blur();
      }
    });
    element5.addEventListener("submit", event_1e1ab3 => {
      event_1e1ab3.preventDefault();
      this._onOpenUrl?.(element6.value);
    });
    const element7 = document.createElement("button");
    element7.className = "web-preview-empty-submit";
    element7.type = "submit";
    element7.title = webPreviewText("toolbar.open");
    element7.appendChild(createIcon("M5 12h14M13 5l7 7-7 7", {
      size: 15
    }));
    element5.appendChild(element6);
    element5.appendChild(element7);
    const element8 = document.createElement("div");
    element8.className = "web-preview-shortcuts";
    const _0x4c5dd0 = this._createShortcutEditor();
    element.appendChild(element3);
    element.appendChild(element5);
    element.appendChild(element4);
    element.appendChild(element8);
    element.appendChild(_0x4c5dd0);
    this._root = element;
    this._title = element3;
    this._emptyInput = element6;
    this._emptySubmit = element7;
    this._hint = element4;
    this._shortcutGrid = element8;
    this._shortcutEditor = _0x4c5dd0;
    this.renderTiles();
    return element;
  }
  setStatus(_0x45d54b) {
    const _0x5793e6 = String(_0x45d54b || "");
    this._statusIsDefault = !_0x5793e6 || _0x5793e6 === getWebPreviewDefaultStatusText();
    this._statusText = _0x5793e6 || getWebPreviewDefaultStatusText();
    if (this._hint) {
      this._hint.textContent = this._statusText;
    }
  }
  syncLocale() {
    if (this._title) {
      this._title.textContent = webPreviewText("startPage.title");
    }
    if (this._emptyInput) {
      this._emptyInput.placeholder = webPreviewText("addressPlaceholder");
    }
    if (this._emptySubmit) {
      this._emptySubmit.title = webPreviewText("toolbar.open");
    }
    if (this._shortcutTitleInput) {
      this._shortcutTitleInput.placeholder = webPreviewText("shortcutEditor.namePlaceholder");
    }
    if (this._shortcutUrlInput) {
      this._shortcutUrlInput.placeholder = webPreviewText("shortcutEditor.urlPlaceholder");
    }
    if (this._shortcutCancelButton) {
      this._shortcutCancelButton.textContent = webPreviewText("shortcutEditor.cancel");
    }
    if (this._shortcutSaveButton) {
      this._shortcutSaveButton.textContent = webPreviewText("shortcutEditor.save");
    }
    if (this._statusIsDefault) {
      this.setStatus(getWebPreviewDefaultStatusText());
    }
    this.renderTiles();
  }
  setUrl(_0xbf918f = "") {
    if (this._emptyInput && document.activeElement !== this._emptyInput) {
      this._emptyInput.value = _0xbf918f;
    }
  }
  renderTiles() {
    if (!this._shortcutGrid) {
      return;
    }
    const webPreviewStartPageTiles = getWebPreviewStartPageTiles();
    this._shortcutGrid.replaceChildren(...webPreviewStartPageTiles.map(_0x524eff => this._createShortcutTile(_0x524eff)), this._createAddShortcutTile());
  }
  _createShortcutEditor() {
    const element = document.createElement("form");
    element.className = "web-preview-shortcut-editor";
    element.hidden = true;
    element.addEventListener("pointerdown", stopNodeDragPropagation);
    element.addEventListener("submit", event_10bd65 => {
      event_10bd65.preventDefault();
      this._saveShortcutEditor();
    });
    const element2 = document.createElement("input");
    element2.className = "web-preview-shortcut-editor-input";
    element2.type = "text";
    element2.placeholder = webPreviewText("shortcutEditor.namePlaceholder");
    element2.addEventListener("keydown", event_3ad83a => {
      event_3ad83a.stopPropagation();
      if (event_3ad83a.key === "Escape") {
        this._closeShortcutEditor();
      }
    });
    const element3 = document.createElement("input");
    element3.className = "web-preview-shortcut-editor-input";
    element3.type = "text";
    element3.inputMode = "url";
    element3.placeholder = webPreviewText("shortcutEditor.urlPlaceholder");
    element3.addEventListener("keydown", event_2f2307 => {
      event_2f2307.stopPropagation();
      if (event_2f2307.key === "Escape") {
        this._closeShortcutEditor();
      }
    });
    const element4 = document.createElement("div");
    element4.className = "web-preview-shortcut-editor-actions";
    const element5 = document.createElement("button");
    element5.type = "button";
    element5.className = "web-preview-shortcut-editor-btn";
    element5.textContent = webPreviewText("shortcutEditor.cancel");
    element5.addEventListener("click", () => this._closeShortcutEditor());
    const element6 = document.createElement("button");
    element6.type = "submit";
    element6.className = "web-preview-shortcut-editor-btn web-preview-shortcut-editor-btn--primary";
    element6.textContent = webPreviewText("shortcutEditor.save");
    element4.appendChild(element5);
    element4.appendChild(element6);
    element.appendChild(element2);
    element.appendChild(element3);
    element.appendChild(element4);
    this._shortcutTitleInput = element2;
    this._shortcutUrlInput = element3;
    this._shortcutCancelButton = element5;
    this._shortcutSaveButton = element6;
    return element;
  }
  _openShortcutEditor({
    mode = "add",
    tile = null
  } = {}) {
    if (!this._shortcutEditor) {
      return;
    }
    this._closeShortcutMenu();
    this._shortcutEditorMode = mode;
    this._shortcutEditorTarget = tile;
    this._shortcutEditor.hidden = false;
    if (this._shortcutTitleInput) {
      this._shortcutTitleInput.value = mode === "rename" ? tile?.title || "" : "";
      this._shortcutTitleInput.focus?.();
    }
    if (this._shortcutUrlInput) {
      this._shortcutUrlInput.value = mode === "rename" ? tile?.url || "" : "";
      this._shortcutUrlInput.disabled = mode === "rename";
    }
  }
  _closeShortcutEditor() {
    if (!this._shortcutEditor) {
      return;
    }
    this._shortcutEditor.hidden = true;
    this._shortcutEditorTarget = null;
    if (this._shortcutUrlInput) {
      this._shortcutUrlInput.disabled = false;
    }
  }
  _saveShortcutEditor() {
    const value = this._shortcutTitleInput?.value || "";
    const value2 = this._shortcutUrlInput?.value || "";
    let _0x3bad58 = null;
    if (this._shortcutEditorMode === "rename") {
      _0x3bad58 = renameWebPreviewShortcut({
        id: this._shortcutEditorTarget?.id,
        title: value
      });
    } else {
      _0x3bad58 = addWebPreviewShortcut({
        title: value,
        url: value2
      });
    }
    if (_0x3bad58?.ok === false) {
      this._showToast?.(_0x3bad58.error === "invalid-url" ? webPreviewText("toasts.invalidShortcutUrl") : webPreviewText("toasts.saveShortcutFailed"), "warning");
      return;
    }
    this._closeShortcutEditor();
    this.renderTiles();
  }
  _createShortcutTile(_0x3ee27e) {
    const element = document.createElement("button");
    element.type = "button";
    element.className = "web-preview-shortcut-tile web-preview-shortcut-tile--" + _0x3ee27e.kind;
    element.title = _0x3ee27e.url;
    element.addEventListener("pointerdown", stopNodeDragPropagation);
    element.addEventListener("click", () => {
      this._onOpenUrl?.(_0x3ee27e.url, {
        title: _0x3ee27e.title
      });
    });
    const element2 = document.createElement("span");
    element2.className = "web-preview-shortcut-icon";
    element2.textContent = _0x3ee27e.iconLabel || "+";
    const element3 = document.createElement("span");
    element3.className = "web-preview-shortcut-label";
    element3.textContent = _0x3ee27e.title || _0x3ee27e.url;
    element.appendChild(element2);
    element.appendChild(element3);
    const element4 = document.createElement("div");
    element4.className = "web-preview-shortcut-wrap";
    element4.appendChild(element);
    element4.appendChild(this._createShortcutMenuButton(_0x3ee27e));
    const _0x1dd03f = this._createShortcutMenu(_0x3ee27e);
    if (this._openShortcutMenuKey !== this._getTileMenuKey(_0x3ee27e)) {
      _0x1dd03f.hidden = true;
    }
    element4.appendChild(_0x1dd03f);
    return element4;
  }
  _createAddShortcutTile() {
    const element = document.createElement("button");
    element.type = "button";
    element.className = "web-preview-shortcut-tile web-preview-shortcut-tile--add";
    element.title = webPreviewText("shortcuts.add");
    element.addEventListener("pointerdown", stopNodeDragPropagation);
    element.addEventListener("click", () => this._openShortcutEditor({
      mode: "add"
    }));
    const element2 = document.createElement("span");
    element2.className = "web-preview-shortcut-icon";
    element2.appendChild(createIcon("M12 5v14M5 12h14", {
      size: 24,
      strokeWidth: 1.8
    }));
    const element3 = document.createElement("span");
    element3.className = "web-preview-shortcut-label";
    element3.textContent = webPreviewText("shortcuts.add");
    element.appendChild(element2);
    element.appendChild(element3);
    return element;
  }
  _createShortcutMenuButton(_0x53ac83) {
    const element = document.createElement("button");
    element.type = "button";
    element.className = "web-preview-shortcut-menu-btn";
    element.title = webPreviewText("shortcuts.more");
    element.appendChild(createIcon("M12 13a1 1 0 1 0 0-2 1 1 0 0 0 0 2M19 13a1 1 0 1 0 0-2 1 1 0 0 0 0 2M5 13a1 1 0 1 0 0-2 1 1 0 0 0 0 2", {
      size: 18,
      strokeWidth: 2.4
    }));
    element.addEventListener("pointerdown", stopNodeDragPropagation);
    element.addEventListener("click", event_43f33a => {
      event_43f33a.stopPropagation();
      this._toggleShortcutMenu(_0x53ac83);
    });
    return element;
  }
  _createShortcutMenu(_0x2425ac) {
    const element = document.createElement("div");
    element.className = "web-preview-shortcut-menu";
    element.addEventListener("pointerdown", stopNodeDragPropagation);
    const _0x34f3fc = _0x2425ac.kind === "shortcut" ? [["rename", webPreviewText("shortcuts.menu.rename")], ["delete-shortcut", webPreviewText("shortcuts.menu.delete")], ["unpin", webPreviewText("shortcuts.menu.unpin")]] : [["pin", webPreviewText("shortcuts.menu.pin")], ["delete-history", webPreviewText("shortcuts.menu.deleteHistory")]];
    for (const [_0x8c1a78, _0x2e5ea2] of _0x34f3fc) {
      const element2 = document.createElement("button");
      element2.type = "button";
      element2.className = "web-preview-shortcut-menu-item";
      element2.textContent = _0x2e5ea2;
      element2.addEventListener("click", event_508c00 => {
        event_508c00.stopPropagation();
        this._runShortcutAction(_0x8c1a78, _0x2425ac);
      });
      element.appendChild(element2);
    }
    return element;
  }
  _getTileMenuKey(_0x5b1bb0) {
    return _0x5b1bb0.kind + ":" + (_0x5b1bb0.id || _0x5b1bb0.url);
  }
  _toggleShortcutMenu(_0x591935) {
    const _0x23fb9f = this._getTileMenuKey(_0x591935);
    this._openShortcutMenuKey = this._openShortcutMenuKey === _0x23fb9f ? "" : _0x23fb9f;
    this.renderTiles();
  }
  _closeShortcutMenu() {
    if (!this._openShortcutMenuKey) {
      return;
    }
    this._openShortcutMenuKey = "";
    this.renderTiles();
  }
  _runShortcutAction(_0x44a3f3, _0x35b119) {
    if (_0x44a3f3 === "rename") {
      this._openShortcutEditor({
        mode: "rename",
        tile: _0x35b119
      });
      return;
    }
    if (_0x44a3f3 === "delete-shortcut") {
      deleteWebPreviewShortcut({
        id: _0x35b119.id,
        url: _0x35b119.url
      });
    } else if (_0x44a3f3 === "unpin") {
      unpinWebPreviewShortcut({
        id: _0x35b119.id
      });
    } else if (_0x44a3f3 === "pin") {
      pinWebPreviewUrl({
        url: _0x35b119.url,
        title: _0x35b119.title
      });
    } else if (_0x44a3f3 === "delete-history") {
      deleteWebPreviewHistoryUrl({
        url: _0x35b119.url
      });
    }
    this._openShortcutMenuKey = "";
    this.renderTiles();
  }
}
