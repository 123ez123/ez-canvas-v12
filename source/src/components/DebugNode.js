import AppStoreDefault from "../core/stores/appStore.js";
import { onLocaleChange, t } from "../i18n/index.js";
function debugNodeText(_0x2ec791, _0xe91af3 = {}) {
  return t("debugNode." + _0x2ec791, _0xe91af3);
}
export class DebugNode {
  constructor(_0x1f2dc1) {
    this._data = _0x1f2dc1;
    this.nodeId = _0x1f2dc1.id;
    this.contentEl = null;
    this._unsubscribeLocale = null;
  }
  mount() {
    this._subscribeLocaleChanges();
    const element = document.createElement("div");
    Object.assign(element.style, {
      display: "flex",
      flexDirection: "column",
      height: "100%",
      pointerEvents: "auto"
    });
    this._root = element;
    const element2 = document.createElement("div");
    Object.assign(element2.style, {
      padding: "8px 12px",
      background: "var(--debug-header-bg)",
      borderBottom: "1px solid var(--debug-header-border)",
      color: "var(--debug-header-text)",
      fontSize: "13px",
      fontWeight: "600",
      display: "flex",
      alignItems: "center",
      gap: "6px",
      borderTopLeftRadius: "8px",
      borderTopRightRadius: "8px",
      cursor: "move"
    });
    element2.replaceChildren();
    const _0x3a2a14 = "http://www.w3.org/2000/svg";
    const elementNS = document.createElementNS(_0x3a2a14, "svg");
    elementNS.setAttribute("width", "14");
    elementNS.setAttribute("height", "14");
    elementNS.setAttribute("viewBox", "0 0 24 24");
    elementNS.setAttribute("fill", "none");
    elementNS.setAttribute("stroke", "currentColor");
    elementNS.setAttribute("stroke-width", "2");
    const elementNS2 = document.createElementNS(_0x3a2a14, "path");
    elementNS2.setAttribute("d", "M14.7 6.3a1 1 0 0 0 0 1.4l1.6 1.6a1 1 0 0 0 1.4 0l3.77-3.77a6 6 0 0 1-7.94 7.94l-6.91 6.91a2.12 2.12 0 0 1-3-3l6.91-6.91a6 6 0 0 1 7.94-7.94l-3.76 3.76z");
    elementNS.appendChild(elementNS2);
    element2.appendChild(elementNS);
    this._headerLabel = document.createTextNode(debugNodeText("title"));
    element2.appendChild(this._headerLabel);
    element.appendChild(element2);
    this.contentEl = document.createElement("div");
    this.contentEl.className = "debug-output-content custom-scrollbar";
    Object.assign(this.contentEl.style, {
      flex: "1",
      margin: "0",
      padding: "12px",
      background: "var(--debug-body-bg)",
      border: "none",
      outline: "none",
      color: "var(--debug-body-text)",
      fontFamily: "monospace",
      fontSize: "12px",
      overflow: "auto",
      whiteSpace: "pre-wrap",
      wordBreak: "break-all",
      borderBottomLeftRadius: "8px",
      borderBottomRightRadius: "8px",
      pointerEvents: "auto",
      userSelect: "text",
      WebkitUserSelect: "text",
      cursor: "text"
    });
    this.contentEl.setAttribute("contenteditable", "true");
    this.contentEl.style.setProperty("user-select", "text", "important");
    this.contentEl.style.setProperty("-webkit-user-select", "text", "important");
    this.contentEl.addEventListener("keydown", event => {
      if ((event.ctrlKey || event.metaKey) && (event.key === "c" || event.key === "a")) {
        return;
      }
      event.preventDefault();
    });
    this.contentEl.addEventListener("input", event_410044 => {
      event_410044.preventDefault();
    });
    if (this._data.outputText) {
      this.contentEl.textContent = this._data.outputText;
    } else {
      this.contentEl.textContent = debugNodeText("empty");
      this.contentEl.style.color = "var(--text-muted)";
    }
    this.contentEl.addEventListener("wheel", event_509133 => {
      event_509133.stopPropagation();
    }, {
      passive: true
    });
    this.contentEl.addEventListener("mousedown", event_22e8e4 => {
      event_22e8e4.stopPropagation();
    });
    this.contentEl.addEventListener("pointerdown", event_55131f => {
      event_55131f.stopPropagation();
    });
    element.appendChild(this.contentEl);
    const element3 = document.createElement("div");
    element3.className = "group-resizer";
    element3.style.pointerEvents = "auto";
    element3.addEventListener("pointerdown", event => {
      event.stopPropagation();
      event.preventDefault();
      const clientX = event.clientX;
      const clientY = event.clientY;
      const width = this._data.width || 300;
      const height = this._data.height || 200;
      const _0x4f4ebf = event2 => {
        const {
          viewport: viewport
        } = AppStoreDefault.getState();
        const _0x4c1d0f = (event2.clientX - clientX) / viewport.zoom;
        const _0x4d99cd = (event2.clientY - clientY) / viewport.zoom;
        AppStoreDefault.updateNodeData(this.nodeId, {
          width: Math.max(200, width + _0x4c1d0f),
          height: Math.max(120, height + _0x4d99cd)
        });
      };
      const _0x3111b5 = () => {
        window.removeEventListener("pointermove", _0x4f4ebf);
        window.removeEventListener("pointerup", _0x3111b5);
      };
      window.addEventListener("pointermove", _0x4f4ebf);
      window.addEventListener("pointerup", _0x3111b5);
    });
    element.appendChild(element3);
    return element;
  }
  update(_0x28b3fe) {
    this._data = _0x28b3fe;
    if (this.contentEl && document.activeElement !== this.contentEl) {
      if (_0x28b3fe.outputText) {
        this.contentEl.textContent = _0x28b3fe.outputText;
        this.contentEl.style.color = "var(--debug-body-text)";
      } else {
        this.contentEl.textContent = debugNodeText("empty");
        this.contentEl.style.color = "var(--text-muted)";
      }
    }
  }
  _subscribeLocaleChanges() {
    if (this._unsubscribeLocale) {
      return;
    }
    this._unsubscribeLocale = onLocaleChange(() => this._syncLocaleTexts());
  }
  _syncLocaleTexts() {
    if (this._headerLabel) {
      this._headerLabel.textContent = debugNodeText("title");
    }
    if (this.contentEl && !this._data?.outputText) {
      this.contentEl.textContent = debugNodeText("empty");
    }
  }
  unmount() {
    this._unsubscribeLocale?.();
    this._unsubscribeLocale = null;
  }
}
