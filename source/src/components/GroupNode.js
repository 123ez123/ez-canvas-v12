import AppStoreDefault from "../core/stores/appStore.js";
import { executeCommand } from "../core/interaction.js";
import { commit } from "../modules/history.js";
import { cancelGroupGenerateButtons, executeGroupGenerateButtons, hasRunningGroupGenerateNodes } from "../modules/groupExecution.js";
import { collectGroupContainmentReparentOps } from "../modules/groupMembership.js";
import { startNodeResizePreview } from "../modules/interaction/nodeResizePreview.js";
import { collectGroupSyncPlayableVideoEntries, syncPlayGroupVideos } from "../modules/videoSyncPlayback.js";
import { onLocaleChange, t } from "../i18n/index.js";
import { SAVED_WORKFLOW_LIBRARY_ENTRY_ENABLED } from "../config/productFeatures.js";
const getStateSnapshot = () => typeof AppStoreDefault.getStateRaw === "function" ? AppStoreDefault.getStateRaw() : AppStoreDefault.getState();
function groupText(_0x4433ea, _0x5028f7 = {}) {
  return t("groupNode." + _0x4433ea, _0x5028f7);
}
export class GroupNode {
  constructor(_0x1677aa) {
    this._data = _0x1677aa;
    this._rootEl = null;
    this._titleEl = null;
    this._toolbarEl = null;
    this._detachedToolbarEl = null;
    this._colorMenuOutsidePointerDown = null;
    this._toolbarInteractivityRaf = null;
    this._toolbarPreviewOffsetX = 0;
    this._toolbarPreviewOffsetY = 0;
    this._toolbarAnchorInsetY = null;
    this._lastSyncPlayableVideoCount = null;
    this._unsubscribeLocale = null;
    this._disposeTitleEdit = null;
  }
  mount() {
    this._rootEl = document.createElement("div");
    this._rootEl.style.width = "100%";
    this._rootEl.style.height = "100%";
    const element = document.createElement("div");
    element.className = "node-group-drag-handle";
    element.dataset.groupDragHandleFor = this._data.id;
    element.setAttribute("aria-hidden", "true");
    this._rootEl.appendChild(element);
    this._titleEl = document.createElement("div");
    this._titleEl.className = "node-group-title";
    this._titleEl.contentEditable = "true";
    this._titleEl.spellcheck = false;
    this._titleEl.title = groupText("renameTooltip");
    this._titleEl.textContent = this._data.name || groupText("defaultName");
    const _titleEl = this._titleEl;
    const id = this._data.id;
    let _0x25e638 = null;
    let _0x3b679d = null;
    this._disposeTitleEdit = () => {
      _0x25e638 = null;
      _0x3b679d?.();
      _0x3b679d = null;
    };
    _titleEl.addEventListener("focus", () => {
      this._disposeTitleEdit();
      _0x25e638 = getStateSnapshot().nodes;
      _0x3b679d = AppStoreDefault.subscribeRaw(() => {
        const stateSnapshot = getStateSnapshot();
        if (stateSnapshot.nodes === _0x25e638 && stateSnapshot.nodes?.[id]) {
          return;
        }
        this._disposeTitleEdit();
        _titleEl.textContent = stateSnapshot.nodes?.[id]?.name || groupText("defaultName");
        _titleEl.blur();
      });
    });
    this._titleEl.addEventListener("pointerdown", event_23febf => event_23febf.stopPropagation());
    this._titleEl.addEventListener("keydown", event => {
      if (event.isComposing) {
        return;
      }
      if (event.key === "Enter") {
        event.preventDefault();
        this._titleEl.blur();
      }
    });
    this._titleEl.addEventListener("blur", () => {
      const stateSnapshot = getStateSnapshot();
      const isConnected = _0x25e638 && stateSnapshot.nodes === _0x25e638 && stateSnapshot.nodes?.[id] && _titleEl.isConnected;
      this._disposeTitleEdit?.();
      if (!isConnected || _titleEl.textContent === stateSnapshot.nodes[id].name) {
        return;
      }
      AppStoreDefault.updateNodeData(id, {
        name: _titleEl.textContent
      });
      commit();
    });
    this._rootEl.appendChild(this._titleEl);
    const element2 = document.createElement("div");
    element2.className = "group-toolbar";
    element2.dataset.groupToolbarFor = this._data.id;
    element2.onpointerdown = event_3056b4 => event_3056b4.stopPropagation();
    this._toolbarEl = element2;
    const _0x5e4d04 = "http://www.w3.org/2000/svg";
    const _0x13b8e6 = () => {
      const elementNS = document.createElementNS(_0x5e4d04, "svg");
      elementNS.setAttribute("viewBox", "0 0 24 24");
      elementNS.setAttribute("fill", "none");
      elementNS.setAttribute("stroke", "currentColor");
      elementNS.setAttribute("stroke-linecap", "round");
      elementNS.setAttribute("stroke-linejoin", "round");
      return elementNS;
    };
    const _0x17f112 = (element_4eb14e, _0x49fa45) => {
      element_4eb14e.type = "button";
      const _0x170dff = groupText(_0x49fa45);
      element_4eb14e.title = _0x170dff;
      element_4eb14e.setAttribute("aria-label", _0x170dff);
    };
    const _0x5a928c = (element_3434ae, _0x8bfb4d) => {
      const elementNS = document.createElementNS(_0x5e4d04, "path");
      elementNS.setAttribute("d", _0x8bfb4d);
      element_3434ae.appendChild(elementNS);
      return elementNS;
    };
    const element3 = document.createElement("button");
    element3.className = "gt-btn gt-btn-run";
    _0x17f112(element3, "toolbar.runGroup");
    element3.replaceChildren();
    const element_3739b4 = _0x13b8e6();
    element_3739b4.setAttribute("stroke-width", "2");
    _0x5a928c(element_3739b4, "M12 3l1.2 4.1L17 8.3l-3.8 1.2L12 13.5l-1.2-4-3.8-1.2 3.8-1.2L12 3z");
    _0x5a928c(element_3739b4, "M18 14l.7 2.3L21 17l-2.3.7L18 20l-.7-2.3L15 17l2.3-.7L18 14z");
    _0x5a928c(element_3739b4, "M6 13l.8 2.7L9.5 16.5l-2.7.8L6 20l-.8-2.7-2.7-.8 2.7-.8L6 13z");
    element3.appendChild(element_3739b4);
    element3.onclick = event_4c2a63 => {
      event_4c2a63.stopPropagation();
      this._runGroup();
    };
    element2.appendChild(element3);
    const element4 = document.createElement("button");
    element4.className = "gt-btn gt-btn-sync-play";
    _0x17f112(element4, "toolbar.syncPlay");
    element4.replaceChildren();
    const element_2958b9 = _0x13b8e6();
    element_2958b9.setAttribute("stroke-width", "2.5");
    const elementNS = document.createElementNS(_0x5e4d04, "polygon");
    elementNS.setAttribute("points", "5 3 19 12 5 21 5 3");
    element_2958b9.appendChild(elementNS);
    element4.appendChild(element_2958b9);
    element4.style.display = "none";
    element4.onclick = event_3e4434 => {
      event_3e4434.stopPropagation();
      this._syncPlayGroupVideos();
    };
    element2.appendChild(element4);
    const element5 = document.createElement("div");
    element5.className = "gt-color-wrap";
    const element6 = document.createElement("button");
    element6.className = "gt-btn gt-btn-color";
    _0x17f112(element6, "toolbar.color");
    element6.replaceChildren();
    const element7 = document.createElement("div");
    element7.className = "color-dot";
    element7.style.background = this._data.color || "var(--indigo)";
    element6.appendChild(element7);
    const element8 = document.createElement("div");
    element8.className = "gt-color-menu";
    const _0x2dab0e = ["var(--indigo)", "var(--green)", "var(--gold)", "var(--red)", "var(--purple)", "var(--group-pink)", "var(--group-slate)", "var(--cyan)"];
    element6.onclick = event_2dd03a => {
      event_2dd03a.stopPropagation();
      const _0x545600 = element8.classList.contains("show");
      document.querySelectorAll(".gt-color-menu.show").forEach(element_1169cb => element_1169cb.classList.remove("show"));
      if (!_0x545600) {
        element8.classList.add("show");
      }
    };
    _0x2dab0e.forEach(_0x5e41c5 => {
      const element9 = document.createElement("div");
      element9.className = "color-option";
      element9.dataset.groupColor = _0x5e41c5;
      element9.style.background = _0x5e41c5;
      element9.onclick = event_6435f6 => {
        event_6435f6.stopPropagation();
        this._setColor(_0x5e41c5);
      };
      element8.appendChild(element9);
    });
    this._colorMenuOutsidePointerDown = () => element8.classList.remove("show");
    window.addEventListener("pointerdown", this._colorMenuOutsidePointerDown);
    element5.appendChild(element6);
    element5.appendChild(element8);
    element2.appendChild(element5);
    const element9 = document.createElement("button");
    element9.className = "gt-btn gt-btn-workflow";
    element9.hidden = !SAVED_WORKFLOW_LIBRARY_ENTRY_ENABLED;
    element9.disabled = !SAVED_WORKFLOW_LIBRARY_ENTRY_ENABLED;
    element9.setAttribute("aria-hidden", String(!SAVED_WORKFLOW_LIBRARY_ENTRY_ENABLED));
    _0x17f112(element9, "toolbar.createWorkflow");
    element9.replaceChildren();
    const element_184da5 = _0x13b8e6();
    element_184da5.setAttribute("stroke-width", "1.8");
    const elementNS2 = document.createElementNS(_0x5e4d04, "rect");
    elementNS2.setAttribute("x", "3");
    elementNS2.setAttribute("y", "3");
    elementNS2.setAttribute("width", "18");
    elementNS2.setAttribute("height", "18");
    elementNS2.setAttribute("rx", "2");
    elementNS2.setAttribute("ry", "2");
    const elementNS3 = document.createElementNS(_0x5e4d04, "line");
    elementNS3.setAttribute("x1", "3");
    elementNS3.setAttribute("y1", "9");
    elementNS3.setAttribute("x2", "21");
    elementNS3.setAttribute("y2", "9");
    const elementNS4 = document.createElementNS(_0x5e4d04, "line");
    elementNS4.setAttribute("x1", "9");
    elementNS4.setAttribute("y1", "21");
    elementNS4.setAttribute("x2", "9");
    elementNS4.setAttribute("y2", "9");
    element_184da5.appendChild(elementNS2);
    element_184da5.appendChild(elementNS3);
    element_184da5.appendChild(elementNS4);
    element9.appendChild(element_184da5);
    element9.onclick = event_359727 => {
      event_359727.stopPropagation();
      this._requestWorkflow();
    };
    element2.appendChild(element9);
    const element10 = document.createElement("button");
    element10.className = "gt-btn gt-btn-ungroup";
    _0x17f112(element10, "toolbar.ungroup");
    element10.replaceChildren();
    const element_e2e91d = _0x13b8e6();
    element_e2e91d.setAttribute("stroke-width", "2");
    const elementNS5 = document.createElementNS(_0x5e4d04, "path");
    elementNS5.setAttribute("d", "M3 6h18");
    const elementNS6 = document.createElementNS(_0x5e4d04, "path");
    elementNS6.setAttribute("d", "M8 6V4c0-1.1.9-2 2-2h4c1.1 0 2 .9 2 2v2");
    const elementNS7 = document.createElementNS(_0x5e4d04, "path");
    elementNS7.setAttribute("d", "M19 6l-1 14a2 2 0 0 1-2 2H8a2 2 0 0 1-2-2L5 6");
    const elementNS8 = document.createElementNS(_0x5e4d04, "line");
    elementNS8.setAttribute("x1", "10");
    elementNS8.setAttribute("y1", "11");
    elementNS8.setAttribute("x2", "10");
    elementNS8.setAttribute("y2", "17");
    const elementNS9 = document.createElementNS(_0x5e4d04, "line");
    elementNS9.setAttribute("x1", "14");
    elementNS9.setAttribute("y1", "11");
    elementNS9.setAttribute("x2", "14");
    elementNS9.setAttribute("y2", "17");
    element_e2e91d.appendChild(elementNS5);
    element_e2e91d.appendChild(elementNS6);
    element_e2e91d.appendChild(elementNS7);
    element_e2e91d.appendChild(elementNS8);
    element_e2e91d.appendChild(elementNS9);
    element10.appendChild(element_e2e91d);
    element10.onclick = event_499d83 => {
      event_499d83.stopPropagation();
      this._ungroup();
    };
    element2.appendChild(element10);
    this._rootEl.appendChild(element2);
    this._mountDetachedToolbar(element2);
    const element11 = document.createElement("div");
    element11.className = "group-resizer";
    element11.style.pointerEvents = "auto";
    element11.addEventListener("pointerdown", _0x2fd452 => {
      startNodeResizePreview({
        event: _0x2fd452,
        nodeId: this._data.id,
        getNode: () => getStateSnapshot().nodes?.[this._data.id] || this._data,
        getViewport: () => getStateSnapshot().viewport,
        resolveSize: ({
          startWidth: _0x3ed5b4,
          startHeight: _0x2a7d48,
          dx: _0x8589d1,
          dy: _0x4df8a4
        }) => ({
          width: Math.max(150, _0x3ed5b4 + _0x8589d1),
          height: Math.max(100, _0x2a7d48 + _0x4df8a4)
        }),
        applyPatch: _0x475e93 => AppStoreDefault.updateNodeData(this._data.id, _0x475e93),
        onPreview: _0x5c8f2c => this._syncToolbarPosition(_0x5c8f2c.width),
        afterApply: () => this._syncContainedChildren(),
        commit: commit,
        label: "group-resize"
      });
    });
    this._rootEl.appendChild(element11);
    this._syncColor(this._data.color || "var(--indigo)");
    this._syncGroupRunButton(getStateSnapshot().nodes || {});
    this._syncGroupSyncPlaybackButton(getStateSnapshot().nodes || {});
    this._unsubscribeLocale = onLocaleChange(() => this._syncLocaleTexts());
    return this._rootEl;
  }
  _syncLocaleTexts() {
    if (this._titleEl) {
      this._titleEl.title = groupText("renameTooltip");
      if (!String(this._data?.name || "").trim() && document.activeElement !== this._titleEl) {
        this._titleEl.textContent = groupText("defaultName");
      }
    }
    const _0x76522e = [[".gt-btn-run", "toolbar.runGroup"], [".gt-btn-sync-play", "toolbar.syncPlay"], [".gt-btn-color", "toolbar.color"], [".gt-btn-workflow", "toolbar.createWorkflow"], [".gt-btn-ungroup", "toolbar.ungroup"]];
    for (const element_440097 of [this._toolbarEl, this._detachedToolbarEl]) {
      if (!element_440097) {
        continue;
      }
      for (const [_0x4f16d9, _0x3496cc] of _0x76522e) {
        const element_d4193f = element_440097.querySelector(_0x4f16d9);
        if (!element_d4193f) {
          continue;
        }
        const _0x46022e = groupText(_0x3496cc);
        element_d4193f.title = _0x46022e;
        element_d4193f.setAttribute("aria-label", _0x46022e);
      }
    }
    this._syncGroupRunButton(getStateSnapshot().nodes || {});
  }
  _mountDetachedToolbar(_0x5815a4) {
    const elementById = document.getElementById("v2-canvas");
    if (!elementById) {
      return;
    }
    const element_8fb7da = _0x5815a4.cloneNode(true);
    element_8fb7da.classList.add("group-toolbar--detached");
    element_8fb7da.onpointerdown = event_441198 => event_441198.stopPropagation();
    element_8fb7da.addEventListener("click", _0x45ee96 => this._handleDetachedToolbarClick(_0x45ee96));
    elementById.appendChild(element_8fb7da);
    this._detachedToolbarEl = element_8fb7da;
    this._syncToolbarPosition();
  }
  _syncToolbarPosition(_0x4cbb77 = null) {
    if (!this._detachedToolbarEl) {
      return;
    }
    const _0x16af36 = Number.isFinite(this._data.x) ? this._data.x : 0;
    const _0x1d9c3a = Number.isFinite(this._data.y) ? this._data.y : 0;
    const _0x462954 = Number.isFinite(_0x4cbb77) ? _0x4cbb77 : Number.isFinite(this._data.width) ? this._data.width : 0;
    const _0x150faa = _0x16af36 + this._toolbarPreviewOffsetX + _0x462954 / 2;
    const _0x4115ca = _0x1d9c3a + this._toolbarPreviewOffsetY + this._resolveToolbarAnchorInsetY();
    this._detachedToolbarEl.style.left = _0x150faa + "px";
    this._detachedToolbarEl.style.top = _0x4115ca + "px";
  }
  _resolveToolbarAnchorInsetY() {
    if (Number.isFinite(this._toolbarAnchorInsetY)) {
      return this._toolbarAnchorInsetY;
    }
    const parentElement = this._rootEl?.parentElement;
    if (!parentElement) {
      return 0;
    }
    const float = Number.parseFloat(window.getComputedStyle(parentElement).borderTopWidth);
    const float2 = Number.parseFloat(window.getComputedStyle(this._detachedToolbarEl).borderTopWidth);
    this._toolbarAnchorInsetY = (Number.isFinite(float) ? float : 0) + (Number.isFinite(float2) ? float2 : 0);
    return this._toolbarAnchorInsetY;
  }
  syncDragPreview({
    dx = 0,
    dy = 0,
    active = false
  } = {}) {
    this._detachedToolbarEl?.classList.toggle("is-drag-preview", active === true);
    const _0xb5a31c = active && Number.isFinite(dx) ? dx : 0;
    const _0x382b29 = active && Number.isFinite(dy) ? dy : 0;
    if (_0xb5a31c === this._toolbarPreviewOffsetX && _0x382b29 === this._toolbarPreviewOffsetY) {
      return;
    }
    this._toolbarPreviewOffsetX = _0xb5a31c;
    this._toolbarPreviewOffsetY = _0x382b29;
    this._syncToolbarPosition();
  }
  syncSelectionState({
    selected = false,
    singleSelected = false,
    visible = true,
    nodes = null
  } = {}) {
    if (!this._detachedToolbarEl) {
      return;
    }
    this._syncGroupRunButton(nodes || getStateSnapshot().nodes || {});
    this._syncGroupSyncPlaybackButton(nodes || getStateSnapshot().nodes || {});
    const _0xabec16 = visible && selected && singleSelected;
    this._detachedToolbarEl.classList.toggle("is-visible", _0xabec16);
    if (!_0xabec16) {
      if (this._toolbarInteractivityRaf !== null) {
        cancelAnimationFrame(this._toolbarInteractivityRaf);
        this._toolbarInteractivityRaf = null;
      }
      this._syncDetachedToolbarInteractivity(false);
      return;
    }
    this._syncToolbarPosition();
    this._scheduleDetachedToolbarInteractivitySync(_0xabec16);
  }
  _syncColor(_0x4f6834) {
    [this._toolbarEl, this._detachedToolbarEl].forEach(_0x1ed572 => {
      const _0x4d4bef = _0x1ed572?.querySelector(".color-dot");
      if (_0x4d4bef) {
        _0x4d4bef.style.background = _0x4f6834;
      }
    });
  }
  _closeColorMenus() {
    document.querySelectorAll(".gt-color-menu.show").forEach(element_27e4f6 => element_27e4f6.classList.remove("show"));
  }
  _runGroup() {
    const stateSnapshot = getStateSnapshot();
    if (hasRunningGroupGenerateNodes(stateSnapshot.nodes || {}, this._data.id)) {
      cancelGroupGenerateButtons({
        groupId: this._data.id,
        state: stateSnapshot
      });
    } else {
      executeGroupGenerateButtons({
        groupId: this._data.id,
        state: stateSnapshot
      });
    }
    this._syncGroupRunButton(getStateSnapshot().nodes || {});
  }
  _syncGroupRunButton(_0x3d376d = {}) {
    const hasRunningGroupGenerateNodes2 = hasRunningGroupGenerateNodes(_0x3d376d, this._data.id);
    const _0x11d518 = groupText(hasRunningGroupGenerateNodes2 ? "toolbar.stopGroup" : "toolbar.runGroup");
    [this._toolbarEl, this._detachedToolbarEl].forEach(_0x360c82 => {
      const element_2bb05d = _0x360c82?.querySelector?.(".gt-btn-run");
      if (!element_2bb05d) {
        return;
      }
      element_2bb05d.title = _0x11d518;
      element_2bb05d.setAttribute("aria-label", _0x11d518);
      element_2bb05d.setAttribute("aria-busy", String(hasRunningGroupGenerateNodes2));
      element_2bb05d.classList.toggle("is-active", hasRunningGroupGenerateNodes2);
    });
  }
  _syncPlayGroupVideos() {
    syncPlayGroupVideos({
      groupId: this._data.id,
      state: getStateSnapshot()
    });
  }
  _syncGroupSyncPlaybackButton(_0x4f6a22 = {}) {
    const _0x48ca66 = collectGroupSyncPlayableVideoEntries(_0x4f6a22, this._data.id).length;
    if (_0x48ca66 === this._lastSyncPlayableVideoCount) {
      return;
    }
    this._lastSyncPlayableVideoCount = _0x48ca66;
    const _0x1dfd5d = _0x48ca66 >= 2;
    [this._toolbarEl, this._detachedToolbarEl].forEach(_0x2916e0 => {
      const element_86885f = _0x2916e0?.querySelector?.(".gt-btn-sync-play");
      if (!element_86885f) {
        return;
      }
      element_86885f.style.display = _0x1dfd5d ? "" : "none";
      element_86885f.disabled = !_0x1dfd5d;
      element_86885f.classList.toggle("is-disabled", !_0x1dfd5d);
    });
  }
  _setColor(_0x479a88) {
    AppStoreDefault.updateNodeData(this._data.id, {
      color: _0x479a88
    });
    this._closeColorMenus();
    commit();
  }
  _syncContainedChildren() {
    const {
      nodes: nodes
    } = getStateSnapshot();
    const groupContainmentReparentOps = collectGroupContainmentReparentOps(nodes, [this._data.id]);
    if (groupContainmentReparentOps.length === 0) {
      return false;
    }
    const _0x464b9d = () => {
      groupContainmentReparentOps.forEach(({
        nodeId: _0x1089ba,
        parentId: _0x1b27d9
      }) => {
        AppStoreDefault.groupNodes([_0x1089ba], _0x1b27d9);
      });
    };
    if (typeof AppStoreDefault.batch === "function") {
      AppStoreDefault.batch(_0x464b9d);
      return true;
    }
    _0x464b9d();
    return true;
  }
  _requestWorkflow() {
    window.dispatchEvent(new CustomEvent("workflow:create-request", {
      detail: {
        source: "group-toolbar",
        groupId: this._data.id
      }
    }));
  }
  _ungroup() {
    executeCommand("ungroup", {
      ids: [this._data.id]
    });
  }
  _handleDetachedToolbarClick(event_23f8c6) {
    const target = event_23f8c6.target;
    if (!(target instanceof Element)) {
      return;
    }
    const element_30c4c7 = target.closest(".gt-btn-run, .gt-btn-sync-play, .gt-btn-color, .gt-btn-workflow, .gt-btn-ungroup, .color-option");
    if (!element_30c4c7 || !this._detachedToolbarEl?.contains(element_30c4c7)) {
      return;
    }
    event_23f8c6.stopPropagation();
    if (element_30c4c7.classList.contains("color-option")) {
      const groupColor = element_30c4c7.dataset.groupColor || element_30c4c7.style.background;
      if (groupColor) {
        this._setColor(groupColor);
      }
      return;
    }
    if (element_30c4c7.classList.contains("gt-btn-run")) {
      this._runGroup();
      return;
    }
    if (element_30c4c7.classList.contains("gt-btn-sync-play")) {
      this._syncPlayGroupVideos();
      return;
    }
    if (element_30c4c7.classList.contains("gt-btn-workflow")) {
      this._requestWorkflow();
      return;
    }
    if (element_30c4c7.classList.contains("gt-btn-ungroup")) {
      this._ungroup();
      return;
    }
    if (element_30c4c7.classList.contains("gt-btn-color")) {
      const element_3e2d47 = this._detachedToolbarEl.querySelector(".gt-color-menu");
      const _0x3b47ba = element_3e2d47?.classList.contains("show");
      this._closeColorMenus();
      if (element_3e2d47 && !_0x3b47ba) {
        element_3e2d47.classList.add("show");
      }
    }
  }
  _syncDetachedToolbarInteractivity(_0x54eec7) {
    if (!this._detachedToolbarEl) {
      return;
    }
    this._detachedToolbarEl.classList.remove("is-interactive");
    this._toolbarEl?.classList.remove("is-detached-source-hidden");
    if (!_0x54eec7 || !this._toolbarEl) {
      return;
    }
    const _0x5e3674 = Array.from(this._toolbarEl.querySelectorAll(".gt-btn")).map(element_194285 => element_194285.getBoundingClientRect()).filter(node => node.width > 0 && node.height > 0);
    const boundingClientRect = this._toolbarEl.getBoundingClientRect();
    if (boundingClientRect.width > 0 && boundingClientRect.height > 0) {
      _0x5e3674.push(boundingClientRect);
    }
    const _0x2e8175 = _0x5e3674.some(node => {
      const _0x89b333 = node.left + node.width / 2;
      const _0x34b4e0 = node.top + node.height / 2;
      const _0x5a8304 = document.elementFromPoint(_0x89b333, _0x34b4e0);
      return _0x5a8304 && !this._toolbarEl.contains(_0x5a8304);
    });
    this._detachedToolbarEl.classList.toggle("is-interactive", _0x2e8175);
    this._toolbarEl.classList.toggle("is-detached-source-hidden", _0x2e8175);
  }
  _scheduleDetachedToolbarInteractivitySync(_0x36bb32) {
    this._syncDetachedToolbarInteractivity(_0x36bb32);
    if (this._toolbarInteractivityRaf !== null) {
      cancelAnimationFrame(this._toolbarInteractivityRaf);
      this._toolbarInteractivityRaf = null;
    }
    if (typeof requestAnimationFrame !== "function") {
      return;
    }
    this._toolbarInteractivityRaf = requestAnimationFrame(() => {
      this._toolbarInteractivityRaf = null;
      this._syncDetachedToolbarInteractivity(_0x36bb32);
    });
  }
  update(_0x1ed5e1) {
    if (_0x1ed5e1.name !== this._data.name) {
      if (document.activeElement !== this._titleEl) {
        this._titleEl.textContent = _0x1ed5e1.name || groupText("defaultName");
      }
    }
    if (_0x1ed5e1.color !== this._data.color) {
      this._syncColor(_0x1ed5e1.color || "var(--indigo)");
    }
    this._toolbarPreviewOffsetX = 0;
    this._toolbarPreviewOffsetY = 0;
    this._data = _0x1ed5e1;
    this._syncToolbarPosition();
    this._syncGroupSyncPlaybackButton(getStateSnapshot().nodes || {});
  }
  unmount() {
    this._disposeTitleEdit?.();
    this._disposeTitleEdit = null;
    if (this._toolbarInteractivityRaf !== null) {
      cancelAnimationFrame(this._toolbarInteractivityRaf);
      this._toolbarInteractivityRaf = null;
    }
    if (this._colorMenuOutsidePointerDown) {
      window.removeEventListener("pointerdown", this._colorMenuOutsidePointerDown);
      this._colorMenuOutsidePointerDown = null;
    }
    this._unsubscribeLocale?.();
    this._unsubscribeLocale = null;
    if (this._toolbarEl?.isConnected) {
      this._toolbarEl.remove();
    }
    if (this._detachedToolbarEl?.isConnected) {
      this._detachedToolbarEl.remove();
    }
    this._detachedToolbarEl = null;
    this._toolbarEl = null;
    this._titleEl = null;
    this._rootEl = null;
  }
}
