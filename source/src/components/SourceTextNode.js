import AppStoreDefault from "../core/stores/appStore.js";
import { deferNodeEditorCommit } from "../core/nodeEditorCommit.js";
import { commit } from "../modules/history.js";
import { onLocaleChange, t } from "../i18n/index.js";
import { startNodeResizePreview } from "../modules/interaction/nodeResizePreview.js";
import { bindTextToolbarEvents } from "./NodeToolbarConfig.js";
import { sanitizeRichTextHtml, setStaticInnerHTML } from "../utils/dom.js";
function sourceTextText(_0x553df0, _0x5a7dd0 = {}) {
  return t("sourceTextNode." + _0x553df0, _0x5a7dd0);
}
export class SourceTextNode {
  constructor(_0xa788dd) {
    this._data = _0xa788dd;
    this.el = document.createElement("div");
    this.id = _0xa788dd.id;
    this.el.className = "v2-node-component";
    this._lastScrollTop = Number.isFinite(_0xa788dd?.contentScrollTop) ? Math.max(0, _0xa788dd.contentScrollTop) : 0;
    this._unsubscribeLocale = null;
  }
  mount() {
    this._subscribeLocaleChanges();
    const el = this.el;
    setStaticInnerHTML(el, "toolbar:text");
    const element = document.createElement("div");
    element.className = "node-card source-text-card";
    const element2 = document.createElement("div");
    element2.className = "source-text-content";
    element2.setAttribute("contenteditable", "false");
    element2.spellcheck = false;
    element2.dataset.placeholder = sourceTextText("placeholder.initial");
    const element3 = document.createElement("div");
    element3.className = "source-text-footer";
    const element4 = document.createElement("div");
    element4.className = "source-text-info";
    const _0x472d1e = "http://www.w3.org/2000/svg";
    const elementNS = document.createElementNS(_0x472d1e, "svg");
    elementNS.setAttribute("width", "12");
    elementNS.setAttribute("height", "12");
    elementNS.setAttribute("viewBox", "0 0 24 24");
    elementNS.setAttribute("fill", "none");
    elementNS.setAttribute("stroke", "currentColor");
    elementNS.setAttribute("stroke-width", "2");
    elementNS.style.opacity = "0.4";
    const elementNS2 = document.createElementNS(_0x472d1e, "path");
    elementNS2.setAttribute("d", "M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z");
    const elementNS3 = document.createElementNS(_0x472d1e, "polyline");
    elementNS3.setAttribute("points", "14 2 14 8 20 8");
    const elementNS4 = document.createElementNS(_0x472d1e, "line");
    elementNS4.setAttribute("x1", "16");
    elementNS4.setAttribute("y1", "13");
    elementNS4.setAttribute("x2", "8");
    elementNS4.setAttribute("y2", "13");
    const elementNS5 = document.createElementNS(_0x472d1e, "line");
    elementNS5.setAttribute("x1", "16");
    elementNS5.setAttribute("y1", "17");
    elementNS5.setAttribute("x2", "8");
    elementNS5.setAttribute("y2", "17");
    elementNS.appendChild(elementNS2);
    elementNS.appendChild(elementNS3);
    elementNS.appendChild(elementNS4);
    elementNS.appendChild(elementNS5);
    const element5 = document.createElement("span");
    element5.className = "source-text-char-count";
    element5.textContent = sourceTextText("charCount", {
      count: 0
    });
    element4.appendChild(elementNS);
    element4.appendChild(element5);
    element3.appendChild(element4);
    const element6 = document.createElement("div");
    element6.className = "node-port out-port";
    const element7 = document.createElement("div");
    element7.className = "group-resizer";
    element7.classList.add("v2-resize-move");
    element.appendChild(element2);
    element.appendChild(element3);
    element.appendChild(element6);
    element.appendChild(element7);
    el.appendChild(element);
    this._card = element;
    this._content = element2;
    this._countEl = element5;
    this._card.addEventListener("dblclick", event_545b1f => {
      event_545b1f.stopPropagation();
    });
    const _0x41417f = typeof this._data.content === "string" ? this._data.content : "";
    const _0x38f894 = typeof this._data.contentHtml === "string" ? this._data.contentHtml : "";
    const _0x44cbcb = sanitizeRichTextHtml(_0x38f894);
    if (_0x44cbcb.trim()) {
      this._content.innerHTML = _0x44cbcb;
    } else {
      this._content.innerText = _0x41417f;
    }
    const innerText = this._content.innerText || "";
    if (!innerText) {
      this._content.dataset.placeholder = sourceTextText("placeholder.initial");
    } else {
      delete this._content.dataset.placeholder;
    }
    this._countEl.textContent = sourceTextText("charCount", {
      count: innerText.length
    });
    this._content.scrollTop = this._lastScrollTop;
    this._content.addEventListener("blur", () => {
      this._lastScrollTop = Math.max(0, this._content.scrollTop || 0);
      this._content.setAttribute("contenteditable", "false");
      this.el.classList.remove("source-text-editing");
      if (deferNodeEditorCommit(this._content, "source-text", () => this._content.dispatchEvent(new Event("blur")))) {
        return;
      }
      const innerText2 = this._content.innerText || "";
      const _0x4e2621 = innerText2.trim().length > 0 ? sanitizeRichTextHtml(this._content.innerHTML || "") : "";
      if (_0x4e2621.trim()) {
        this._content.innerHTML = _0x4e2621;
      } else if (innerText2) {
        this._content.innerText = innerText2;
      }
      AppStoreDefault.updateNodeData(this.id, {
        content: innerText2,
        contentHtml: _0x4e2621,
        contentScrollTop: this._lastScrollTop
      });
      this._updateSizeByLength(innerText2.length, true);
    });
    this._content.addEventListener("input", () => {
      const innerText2 = this._content.innerText || "";
      this._countEl.textContent = sourceTextText("charCount", {
        count: innerText2.length
      });
      if (innerText2.length > 0) {
        delete this._content.dataset.placeholder;
      } else {
        this._content.dataset.placeholder = sourceTextText("placeholder.edit");
      }
    });
    let _0x327674 = 0;
    let _0x4e31d2 = 0;
    this._content.addEventListener("pointerdown", event => {
      if (this._content.getAttribute("contenteditable") === "true") {
        event.stopPropagation();
        return;
      }
      _0x327674 = event.clientX;
      _0x4e31d2 = event.clientY;
    });
    this._content.addEventListener("pointerup", event => {
      if (this._content.getAttribute("contenteditable") === "true") {
        return;
      }
      const _0x323b42 = Math.hypot(event.clientX - _0x327674, event.clientY - _0x4e31d2);
      if (_0x323b42 < 5) {
        const _0x47caa1 = this._content.innerText.trim();
        if (_0x47caa1.length === 0) {
          this._enterEditMode();
          return;
        }
        const _0x36ac90 = document.caretRangeFromPoint(event.clientX, event.clientY);
        if (_0x36ac90 && this._content.contains(_0x36ac90.startContainer)) {
          const _0x2d38e7 = _0x36ac90.startContainer.nodeType === Node.TEXT_NODE ? _0x36ac90.startContainer : null;
          if (_0x2d38e7) {
            this._enterEditMode();
          }
        }
      }
    });
    this._content.addEventListener("wheel", event_118134 => {
      if (this._content.scrollHeight > this._content.clientHeight) {
        event_118134.stopPropagation();
      }
    });
    this._content.addEventListener("scroll", () => {
      this._lastScrollTop = Math.max(0, this._content.scrollTop || 0);
    });
    if (element7) {
      element7.addEventListener("pointerdown", _0x31d0af => {
        startNodeResizePreview({
          event: _0x31d0af,
          nodeId: this.id,
          getNode: () => AppStoreDefault.getStateRaw().nodes?.[this.id] || this._data,
          getViewport: () => AppStoreDefault.getStateRaw().viewport,
          resolveSize: ({
            startWidth: _0x472c0a,
            startHeight: _0x342300,
            dx: _0x4e2b11,
            dy: _0x3b8029
          }) => ({
            width: Math.max(150, _0x472c0a + _0x4e2b11),
            height: Math.max(150, _0x342300 + _0x3b8029)
          }),
          applyPatch: _0x41ddbc => AppStoreDefault.updateNodeData(this.id, _0x41ddbc),
          commit: commit
        });
      });
    }
    const _0x5006ba = el.querySelector(".node-floating-toolbar");
    bindTextToolbarEvents(_0x5006ba, this._data, () => this._content.innerText);
    this._updateSizeByLength(innerText.length, false);
    return el;
  }
  _enterEditMode() {
    this._content.setAttribute("contenteditable", "true");
    this.el.classList.add("source-text-editing");
    this._content.focus();
    this._content.scrollTop = this._lastScrollTop;
    requestAnimationFrame(() => {
      this._content.scrollTop = this._lastScrollTop;
    });
    const selectedNodeIds = AppStoreDefault.getState().selectedNodeIds;
    if (!selectedNodeIds.includes(this.id)) {
      AppStoreDefault.setSelectedNodes([this.id]);
    }
  }
  _updateSizeByLength(_0x51d6b1, _0x360fea = false) {
    if (!this._data.width || this._data.width < 100) {
      let _0x268c81 = 260;
      if (_0x51d6b1 > 300) {
        _0x268c81 = 520;
      }
      if (_0x360fea) {
        AppStoreDefault.updateNodeData(this.id, {
          width: _0x268c81,
          height: _0x268c81
        });
      } else {
        this._data.width = _0x268c81;
        this._data.height = _0x268c81;
      }
    }
  }
  update(_0x45fdf0) {
    this._data = _0x45fdf0;
    if (!this._content) {
      return;
    }
    if (Number.isFinite(_0x45fdf0.contentScrollTop)) {
      this._lastScrollTop = Math.max(0, _0x45fdf0.contentScrollTop);
    }
    const _0x19172c = _0x45fdf0.content !== undefined || _0x45fdf0.contentHtml !== undefined;
    if (_0x19172c && document.activeElement !== this._content) {
      const _0x25e1c7 = sanitizeRichTextHtml(typeof _0x45fdf0.contentHtml === "string" ? _0x45fdf0.contentHtml : "");
      const _0x2e5531 = typeof _0x45fdf0.content === "string" ? _0x45fdf0.content : "";
      if (_0x25e1c7.trim()) {
        this._content.innerHTML = _0x25e1c7;
      } else {
        this._content.innerText = _0x2e5531;
      }
      const innerText = this._content.innerText || "";
      if (!innerText) {
        this._content.dataset.placeholder = sourceTextText("placeholder.edit");
      } else {
        delete this._content.dataset.placeholder;
      }
      if (this._countEl) {
        this._countEl.textContent = sourceTextText("charCount", {
          count: innerText.length
        });
      }
      this._content.scrollTop = this._lastScrollTop;
    }
  }
  _subscribeLocaleChanges() {
    if (this._unsubscribeLocale) {
      return;
    }
    this._unsubscribeLocale = onLocaleChange(() => this._syncLocaleTexts());
  }
  _syncLocaleTexts() {
    if (!this._content) {
      return;
    }
    const innerText = this._content.innerText || "";
    if (!innerText) {
      this._content.dataset.placeholder = this._content.getAttribute("contenteditable") === "true" ? sourceTextText("placeholder.edit") : sourceTextText("placeholder.initial");
    }
    if (this._countEl) {
      this._countEl.textContent = sourceTextText("charCount", {
        count: innerText.length
      });
    }
  }
  unmount() {
    this._unsubscribeLocale?.();
    this._unsubscribeLocale = null;
  }
}
