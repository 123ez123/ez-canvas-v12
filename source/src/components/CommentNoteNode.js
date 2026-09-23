import AppStoreDefault from "../core/stores/appStore.js";
import { commit } from "../modules/history.js";
import { startNodeResizePreview } from "../modules/interaction/nodeResizePreview.js";
import { bindCommentNoteToolbarEvents } from "./NodeToolbarConfig.js";
import { setStaticInnerHTML } from "../utils/dom.js";
import { COMMENT_NOTE_BACKGROUND_COLOR_MAP, COMMENT_NOTE_TEXT_COLOR_MAP, normalizeCommentNoteStyle } from "./commentNoteStyle.js";
import { isCommentNoteMarkdown } from "./commentNoteFormat.js";
import { COMMENT_NOTE_MIN_HEIGHT, buildCommentNoteContentPatch } from "./commentNoteSize.js";
import { renderMarkdownToHtml } from "./aigenText/markdownRenderer.js";
const COMMENT_NOTE_PLACEHOLDER = "双击写下注释";
export class CommentNoteNode {
  constructor(_0x4f0aa9) {
    this._data = _0x4f0aa9;
    this.id = _0x4f0aa9.id;
    this.el = document.createElement("div");
    this.el.className = "v2-node-component";
  }
  mount() {
    const el = this.el;
    setStaticInnerHTML(el, "toolbar:comment-note");
    const element = document.createElement("div");
    element.className = "node-card comment-note-card";
    const element2 = document.createElement("div");
    element2.className = "comment-note-content";
    element2.setAttribute("contenteditable", "false");
    element2.spellcheck = false;
    element2.dataset.placeholder = COMMENT_NOTE_PLACEHOLDER;
    const element3 = document.createElement("div");
    element3.className = "group-resizer";
    element3.classList.add("v2-resize-move");
    element.appendChild(element2);
    element.appendChild(element3);
    el.appendChild(element);
    this._card = element;
    this._content = element2;
    this._card.addEventListener("dblclick", event_33e44e => {
      event_33e44e.stopPropagation();
    });
    this._renderContentFromData(this._data);
    this._content.addEventListener("blur", () => {
      this._content.setAttribute("contenteditable", "false");
      this.el.classList.remove("comment-note-editing");
      const innerText = this._content.innerText || "";
      const _data = AppStoreDefault.getStateRaw().nodes?.[this.id] || this._data;
      const commentNoteContentPatch = buildCommentNoteContentPatch({
        content: innerText,
        measuredHeight: this._measureAutoHeight(),
        currentHeight: _data?.height
      });
      AppStoreDefault.updateNodeData(this.id, commentNoteContentPatch);
      this._data = {
        ...this._data,
        ...commentNoteContentPatch
      };
      this._renderContentFromData(this._data);
      commit();
    });
    this._content.addEventListener("input", () => {
      const innerText = this._content.innerText || "";
      if (innerText.length > 0) {
        delete this._content.dataset.placeholder;
      } else {
        this._content.dataset.placeholder = COMMENT_NOTE_PLACEHOLDER;
      }
      this._syncAutoHeightToStore();
    });
    let _0x224b17 = 0;
    let _0x7c2027 = 0;
    this._content.addEventListener("pointerdown", event => {
      if (this._content.getAttribute("contenteditable") === "true") {
        event.stopPropagation();
        return;
      }
      _0x224b17 = event.clientX;
      _0x7c2027 = event.clientY;
    });
    this._content.addEventListener("pointerup", event => {
      if (this._content.getAttribute("contenteditable") === "true") {
        return;
      }
      const _0x2ce401 = Math.hypot(event.clientX - _0x224b17, event.clientY - _0x7c2027);
      if (_0x2ce401 >= 5) {
        return;
      }
      const _0x5dc344 = this._readCurrentRawContent().trim();
      if (!_0x5dc344) {
        this._enterEditMode();
        return;
      }
      const _0x512867 = document.caretRangeFromPoint?.(event.clientX, event.clientY);
      if (_0x512867 && this._content.contains(_0x512867.startContainer)) {
        this._enterEditMode();
      }
    });
    this._content.addEventListener("wheel", event_d30816 => {
      if (this._content.scrollHeight > this._content.clientHeight) {
        event_d30816.stopPropagation();
      }
    });
    element3.addEventListener("pointerdown", _0x405c11 => {
      startNodeResizePreview({
        event: _0x405c11,
        nodeId: this.id,
        getNode: () => AppStoreDefault.getStateRaw().nodes?.[this.id] || this._data,
        getViewport: () => AppStoreDefault.getStateRaw().viewport,
        resolveSize: ({
          startWidth: _0x512ff7,
          startHeight: _0x55b741,
          dx: _0x5c13f2,
          dy: _0x3a307e
        }) => ({
          width: Math.max(160, _0x512ff7 + _0x5c13f2),
          height: Math.max(COMMENT_NOTE_MIN_HEIGHT, _0x55b741 + _0x3a307e)
        }),
        applyPatch: _0x512453 => AppStoreDefault.updateNodeData(this.id, _0x512453),
        commit: commit
      });
    });
    const _0x13f782 = el.querySelector(".node-floating-toolbar");
    this._syncToolbarState = bindCommentNoteToolbarEvents({
      toolbarEl: _0x13f782,
      nodeId: this.id,
      getCurrentStyle: () => normalizeCommentNoteStyle(this._data.style),
      getNodeSnapshot: () => ({
        ...(AppStoreDefault.getStateRaw().nodes?.[this.id] || this._data),
        content: this._readCurrentRawContent()
      })
    });
    this._applyNodeState(this._data);
    return el;
  }
  _enterEditMode() {
    const _0x25887e = this._readCurrentRawContent();
    this._content.setAttribute("contenteditable", "true");
    this.el.classList.add("comment-note-editing");
    this._renderContentFromData({
      ...this._data,
      content: _0x25887e
    }, {
      forceRaw: true
    });
    this._syncAutoHeightToStore();
    this._content.focus();
    const selectedNodeIds = AppStoreDefault.getState().selectedNodeIds;
    if (!selectedNodeIds.includes(this.id)) {
      AppStoreDefault.setSelectedNodes([this.id]);
    }
  }
  _readCurrentRawContent() {
    if (!this._content) {
      return this._data?.content || "";
    }
    if (this._content.getAttribute("contenteditable") === "true") {
      return this._content.innerText || "";
    }
    if (typeof this._data?.content === "string") {
      return this._data.content;
    } else {
      return this._content.innerText || "";
    }
  }
  _renderContentFromData(_0x5a61d7, {
    forceRaw = false
  } = {}) {
    if (!this._content) {
      return;
    }
    const _0x52b18b = typeof _0x5a61d7?.content === "string" ? _0x5a61d7.content : "";
    const isCommentNoteMarkdown2 = isCommentNoteMarkdown(_0x5a61d7) && !forceRaw;
    this._content.classList.toggle("comment-note-content--markdown", isCommentNoteMarkdown(_0x5a61d7));
    if (isCommentNoteMarkdown2) {
      this._content.innerHTML = renderMarkdownToHtml(_0x52b18b);
    } else {
      this._content.innerText = _0x52b18b;
    }
    if (!_0x52b18b) {
      this._content.dataset.placeholder = COMMENT_NOTE_PLACEHOLDER;
    } else {
      delete this._content.dataset.placeholder;
    }
  }
  _measureAutoHeight() {
    if (!this._content) {
      return COMMENT_NOTE_MIN_HEIGHT;
    }
    const height = this._content.style.height;
    this._content.style.height = "auto";
    const _0x21b5ab = Math.ceil(this._content.scrollHeight);
    this._content.style.height = height;
    return Math.max(COMMENT_NOTE_MIN_HEIGHT, _0x21b5ab);
  }
  _syncAutoHeightToStore({
    allowShrink = false
  } = {}) {
    const _0x200789 = AppStoreDefault.getStateRaw().nodes?.[this.id];
    if (!_0x200789) {
      return;
    }
    const _0x4aadfd = this._measureAutoHeight();
    const _0x33f7a7 = Number(_0x200789.height) || COMMENT_NOTE_MIN_HEIGHT;
    const _0x26b4d3 = allowShrink ? Math.abs(_0x4aadfd - _0x33f7a7) >= 1 : _0x4aadfd > _0x33f7a7 + 1;
    if (!_0x26b4d3) {
      return;
    }
    AppStoreDefault.updateNodeData(this.id, {
      height: _0x4aadfd
    });
  }
  _applyNodeState(_0x15fa25) {
    const commentNoteStyle = normalizeCommentNoteStyle(_0x15fa25.style);
    this._card.style.setProperty("--comment-note-font-size", commentNoteStyle.fontSize + "px");
    this._card.style.setProperty("--comment-note-text-color", COMMENT_NOTE_TEXT_COLOR_MAP[commentNoteStyle.textColor]);
    this._card.style.setProperty("--comment-note-bg-color", COMMENT_NOTE_BACKGROUND_COLOR_MAP[commentNoteStyle.backgroundColor]);
    this._card.classList.toggle("comment-note-card--transparent", commentNoteStyle.backgroundColor === "transparent");
    this._syncToolbarState?.(commentNoteStyle);
  }
  update(_0x27fe9a) {
    const commentNoteStyle = normalizeCommentNoteStyle(this._data?.style);
    const commentNoteStyle2 = normalizeCommentNoteStyle(_0x27fe9a?.style);
    this._data = _0x27fe9a;
    if (!this._content || !this._card) {
      return;
    }
    if (document.activeElement !== this._content) {
      this._renderContentFromData(_0x27fe9a);
    }
    this._applyNodeState(_0x27fe9a);
    if (commentNoteStyle2.fontSize > commentNoteStyle.fontSize) {
      this._syncAutoHeightToStore();
    }
  }
  unmount() {}
}
