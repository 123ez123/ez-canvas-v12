import AppStoreDefault, { graphStore as graphStore2, uiStore as uiStore2, workspaceStore as workspaceStore2 } from "../../core/stores/appStore.js";
import { screenToWorld } from "../../core/math.js";
import { getLocale, t } from "../../i18n/index.js";
import { commit } from "../history.js";
import { applyWorkflowToCanvas, sliceCanvasStateForWorkflow, normalizeWorkflowTags, WORKFLOW_LIMITS } from "./workflowCanvas.js";
import { DEFAULT_WORKFLOW_COVER_ID, createWorkflowSnapshotCoverCandidate, extractWorkflowCoverCandidates, getDefaultWorkflowCoverCandidate } from "./workflowCovers.js";
import { buildWorkflowContentPreviewItems, buildWorkflowSourceSummary } from "./workflowPreview.js";
import { filterWorkflows, findWorkflowById } from "./workflowSelectors.js";
import { deleteWorkflow, loadWorkflowsFromServer, renameWorkflow, saveNewWorkflowFromCanvas, saveWorkflowMeta, saveUpdatedWorkflowFromCanvas, saveWorkflowUsage } from "./workflowService.js";
import { playWorkflowSaveFly } from "./workflowSaveAnimation.js";
import { registerSidebarSubmenu } from "../sidebarSubmenuController.js";
import { showContextMenu } from "../interaction/contextMenuPresenter.js";
import { TEXT_CONTEXT_MENU_TARGET_SELECTOR } from "../textInputContextMenu.js";
const graphStore = AppStoreDefault?.graphStore || graphStore2 || AppStoreDefault;
const uiStore = AppStoreDefault?.uiStore || uiStore2 || AppStoreDefault;
const workspaceStore = AppStoreDefault?.workspaceStore || workspaceStore2 || AppStoreDefault;
function getState() {
  return {
    ...graphStore.getState(),
    ...uiStore.getState(),
    ...workspaceStore.getState()
  };
}
function getStateRaw() {
  return {
    ...graphStore.getStateRaw(),
    ...uiStore.getStateRaw(),
    ...workspaceStore.getStateRaw()
  };
}
function el(_0x4a429a, _0x57cda9 = "", _0x1fa938 = "") {
  const element = document.createElement(_0x4a429a);
  if (_0x57cda9) {
    element.className = _0x57cda9;
  }
  if (_0x1fa938) {
    element.textContent = _0x1fa938;
  }
  return element;
}
function cleanText(_0x4287a2) {
  return String(_0x4287a2 ?? "").trim();
}
function workflowText(_0x24eeec, _0x379df3 = {}) {
  return t("workflows.manager." + _0x24eeec, _0x379df3);
}
function formatDateTime(_0x1aa7f5) {
  const _0x436339 = Number(_0x1aa7f5);
  if (!Number.isFinite(_0x436339) || _0x436339 <= 0) {
    return workflowText("unknown");
  }
  return new Date(_0x436339).toLocaleString(getLocale(), {
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
    hour: "2-digit",
    minute: "2-digit"
  });
}
function formatShortDate(_0x8d1f04) {
  const _0x4baf77 = Number(_0x8d1f04);
  if (!Number.isFinite(_0x4baf77) || _0x4baf77 <= 0) {
    return workflowText("unknown");
  }
  return new Date(_0x4baf77).toLocaleDateString(getLocale(), {
    month: "2-digit",
    day: "2-digit"
  });
}
function formatWorkflowMetaLine(_0x496f19) {
  const _0x14171a = Number(_0x496f19?.nodeCount || _0x496f19?.workflowData?.nodes?.length || 0) || 0;
  const _0x38388b = Number(_0x496f19?.edgeCount || _0x496f19?.workflowData?.edges?.length || 0) || 0;
  const _0x513b85 = Number(_0x496f19?.lastUsedAt || 0) || 0;
  const _0x290d7f = Number(_0x496f19?.updatedAt || 0) || 0;
  const _0x22c91b = _0x513b85 > 0 ? workflowText("meta.used", {
    date: formatShortDate(_0x513b85)
  }) : workflowText("meta.updated", {
    date: formatShortDate(_0x290d7f)
  });
  return workflowText("meta.line", {
    nodeCount: _0x14171a,
    edgeCount: _0x38388b,
    time: _0x22c91b
  });
}
function showToast(_0x3c83b6, _0x1d9ab7 = "info") {
  window.showToast?.(_0x3c83b6, _0x1d9ab7);
}
function appendCoverPlaceholder(element_14350b, _0x3da23c = "EZ Canvas") {
  if (!element_14350b) {
    return;
  }
  element_14350b.replaceChildren(el("div", "v2-workflow-cover-placeholder", _0x3da23c));
}
const WORKFLOW_UPDATE_ENTRY_ENABLED = false;
const WORKFLOW_MODAL_TABS_ENABLED = WORKFLOW_UPDATE_ENTRY_ENABLED;
function buildWorkflowListRenderKey(_0x2bbbd7 = []) {
  if (!Array.isArray(_0x2bbbd7)) {
    return "";
  }
  return _0x2bbbd7.map(_0x29a51a => {
    const _0x3cd306 = Array.isArray(_0x29a51a?.tags) ? _0x29a51a.tags.map(cleanText).filter(Boolean).join(",") : "";
    return [cleanText(_0x29a51a?.id), cleanText(_0x29a51a?.name), cleanText(_0x29a51a?.cover || _0x29a51a?.coverUrl), cleanText(_0x29a51a?.note), _0x3cd306, Number(_0x29a51a?.updatedAt || 0) || 0, Number(_0x29a51a?.nodeCount || 0) || 0, Number(_0x29a51a?.edgeCount || 0) || 0].join("|");
  }).join(";");
}
export class WorkflowManager {
  constructor() {
    this.sidebarPanel = null;
    this.sidebarContent = null;
    this.modal = null;
    this.modalDialog = null;
    this.modalBody = null;
    this._hideTimer = 0;
    this._loadingPromise = null;
    this._pendingDeleteWorkflowId = "";
    this._renamingWorkflowId = "";
    this._contextMenuSession = null;
    this.initSidebarPanel();
    this.initModal();
    this.bindGlobalEvents();
    this.loadWorkflows();
    workspaceStore.subscribeSelector(_0x414ced => ({
      workflowsKey: buildWorkflowListRenderKey(_0x414ced.workflows?.items),
      workflowsLoading: _0x414ced.workflows?.loading === true,
      workflowsError: _0x414ced.workflows?.error || null,
      panelOpen: _0x414ced.workflowUi?.panelOpen,
      panelPinned: _0x414ced.workflowUi?.panelPinned,
      searchKeyword: _0x414ced.workflowUi?.searchKeyword,
      detailWorkflowId: _0x414ced.workflowUi?.detailWorkflowId
    }), () => this.renderSidebar());
  }
  bindGlobalEvents() {
    const _0x1745fd = _0x4d3ea0 => {
      _0x4d3ea0?.preventDefault?.();
      this.openCreateModal(_0x4d3ea0?.detail?.groupId || null);
    };
    document.addEventListener("workflow:create-request", _0x1745fd);
    window.addEventListener("workflow:create-request", _0x1745fd);
  }
  initSidebarPanel() {
    const body = document.querySelector(".sidebar-floating") || document.body;
    const elementById = document.getElementById("btnWorkflows");
    this.sidebarPanel = el("div", "v2-workflow-sidebar-panel canvas-toolbar-panel-surface");
    this.sidebarPanel.setAttribute("aria-label", workflowText("sidebarAria"));
    const _0x5b6095 = el("div", "v2-workflow-sidebar-header");
    const _0x478720 = el("button", "v2-workflow-back", "‹");
    _0x478720.type = "button";
    _0x478720.dataset.action = "workflow-back";
    const element_235464 = el("div", "v2-workflow-sidebar-title");
    this.sidebarTitleTextEl = el("span", "v2-workflow-title-text", workflowText("title"));
    element_235464.appendChild(this.sidebarTitleTextEl);
    _0x5b6095.append(_0x478720, element_235464);
    const element_5025f5 = el("div", "v2-workflow-search");
    const _0x2b4325 = el("input", "v2-workflow-search-input");
    _0x2b4325.type = "search";
    _0x2b4325.placeholder = workflowText("searchPlaceholder");
    _0x2b4325.dataset.role = "workflow-search";
    element_5025f5.appendChild(_0x2b4325);
    this.sidebarContent = el("div", "v2-workflow-list");
    this.sidebarPanel.append(_0x5b6095, element_5025f5, this.sidebarContent);
    body.appendChild(this.sidebarPanel);
    if (elementById) {
      registerSidebarSubmenu({
        key: "workflows",
        button: elementById,
        panel: this.sidebarPanel,
        open: () => this.openSidebar(false),
        close: () => {
          this.hideSidebar();
          workspaceStore.setWorkflowUi({
            panelOpen: false,
            panelPinned: false,
            detailWorkflowId: null
          });
        },
        isOpen: () => getState().workflowUi?.panelOpen === true
      });
    }
    this.sidebarPanel.addEventListener("click", _0x166fb0 => this.handleSidebarClick(_0x166fb0));
    this.sidebarPanel.addEventListener("contextmenu", _0x8d9091 => this.handleSidebarContextMenu(_0x8d9091));
    this.sidebarPanel.addEventListener("keydown", _0x2d46a7 => {
      if (_0x2d46a7.target?.dataset?.role !== "workflow-rename-input") {
        return;
      }
      this.handleSidebarRenameKeydown(_0x2d46a7);
    });
    this.sidebarPanel.addEventListener("focusout", _0x9b973 => {
      const target = _0x9b973.target;
      if (target?.dataset?.role !== "workflow-rename-input") {
        return;
      }
      if (target.dataset.submitted === "1") {
        return;
      }
      this.commitWorkflowRename(target.dataset.workflowId, target.value);
    });
    this.sidebarPanel.addEventListener("input", _0x10a35c => {
      const target = _0x10a35c.target;
      if (target?.dataset?.role !== "workflow-search") {
        return;
      }
      workspaceStore.setWorkflowUi({
        searchKeyword: target.value || ""
      });
    });
  }
  initModal() {
    this.modal = el("div", "v2-workflow-modal-backdrop");
    this.modal.setAttribute("aria-hidden", "true");
    this.modalDialog = el("div", "v2-workflow-modal");
    this.modalDialog.setAttribute("role", "dialog");
    this.modalDialog.setAttribute("aria-label", workflowText("title"));
    const _0x190c23 = el("div", "v2-workflow-modal-header");
    const element_3f69db = el("div", "v2-workflow-modal-title");
    this.modalTitleTextEl = el("span", "v2-workflow-title-text", workflowText("title"));
    element_3f69db.appendChild(this.modalTitleTextEl);
    const _0x2eae7a = el("button", "v2-workflow-icon-btn", "×");
    _0x2eae7a.type = "button";
    _0x2eae7a.dataset.action = "workflow-modal-close";
    _0x190c23.append(element_3f69db, _0x2eae7a);
    this.modalBody = el("div", "v2-workflow-modal-body");
    if (WORKFLOW_MODAL_TABS_ENABLED) {
      const element_21c655 = el("div", "v2-workflow-modal-tabs");
      const _0x531e41 = [["create", workflowText("tabs.create")]];
      if (WORKFLOW_UPDATE_ENTRY_ENABLED) {
        _0x531e41.push(["update", workflowText("tabs.update")]);
      }
      for (const [_0x2c745e, _0x6b5375] of _0x531e41) {
        const _0x936555 = el("button", "v2-workflow-modal-tab", _0x6b5375);
        _0x936555.type = "button";
        _0x936555.dataset.modalTab = _0x2c745e;
        element_21c655.appendChild(_0x936555);
      }
      this.modalDialog.append(_0x190c23, element_21c655, this.modalBody);
    } else {
      this.modalDialog.append(_0x190c23, this.modalBody);
    }
    this.modal.appendChild(this.modalDialog);
    document.body.appendChild(this.modal);
    this.modal.addEventListener("click", _0x3cfa7e => {
      const _0x1d73b3 = _0x3cfa7e.target.closest("[data-action]");
      if (_0x1d73b3?.dataset?.action === "workflow-modal-close") {
        this.closeModal();
        return;
      }
      if (_0x3cfa7e.target === this.modal) {
        this.closeModal();
      }
    });
    this.modal.addEventListener("click", _0x50f26f => this.handleModalClick(_0x50f26f));
    this.modal.addEventListener("input", _0x103291 => this.handleModalInput(_0x103291));
    this.modal.addEventListener("keydown", _0x3753d4 => this.handleModalKeydown(_0x3753d4));
  }
  async loadWorkflows() {
    if (this._loadingPromise) {
      return this._loadingPromise;
    }
    workspaceStore.setWorkflowsLoading(true);
    this._loadingPromise = loadWorkflowsFromServer().then(_0x3324af => {
      const map = new Map();
      for (const _0x276391 of getState().workflows?.items || []) {
        if (_0x276391?.id) {
          map.set(_0x276391.id, _0x276391);
        }
      }
      for (const _0x33a4fd of _0x3324af || []) {
        if (_0x33a4fd?.id) {
          map.set(_0x33a4fd.id, _0x33a4fd);
        }
      }
      const _0x26309b = Array.from(map.values());
      workspaceStore.setWorkflows(_0x26309b);
      return _0x26309b;
    }).catch(_0x18e225 => {
      workspaceStore.setWorkflowsLoading(false, _0x18e225?.message || workflowText("loadFailed"));
      showToast(workflowText("loadFailed"), "error");
      return [];
    }).finally(() => {
      this._loadingPromise = null;
    });
    return this._loadingPromise;
  }
  openSidebar(_0x2f8983 = false) {
    clearTimeout(this._hideTimer);
    workspaceStore.setWorkflowUi({
      panelOpen: true,
      panelPinned: _0x2f8983 === true
    });
    const workflows = getState().workflows || {};
    if (!workflows.loadedAt && !workflows.loading) {
      this.loadWorkflows();
    }
  }
  scheduleCloseSidebar() {
    clearTimeout(this._hideTimer);
    this._hideTimer = window.setTimeout(() => {
      const workflowUi = getState().workflowUi || {};
      if (!workflowUi.panelPinned) {
        this.hideSidebar();
        workspaceStore.setWorkflowUi({
          panelOpen: false
        });
      }
    }, 180);
  }
  hideSidebar() {
    clearTimeout(this._hideTimer);
    this._contextMenuSession?.close?.();
    this._contextMenuSession = null;
    this._pendingDeleteWorkflowId = "";
    this._renamingWorkflowId = "";
    this.sidebarPanel?.classList.remove("show");
    const elementById = document.getElementById("btnWorkflows");
    elementById?.classList.remove("active");
  }
  renderSidebar() {
    if (!this.sidebarPanel || !this.sidebarContent) {
      return;
    }
    this._contextMenuSession?.close?.();
    this._contextMenuSession = null;
    const state = getState();
    const items = state.workflows?.items || [];
    const workflows = state.workflows || {};
    const workflowUi = state.workflowUi || {};
    const elementById = document.getElementById("btnWorkflows");
    this.sidebarPanel.classList.toggle("show", workflowUi.panelOpen === true);
    elementById?.classList.toggle("active", workflowUi.panelOpen === true || workflowUi.panelPinned === true);
    const _0x2ef429 = this.sidebarPanel.querySelector(".v2-workflow-back");
    _0x2ef429?.classList.toggle("show", !!workflowUi.detailWorkflowId);
    if (this.sidebarTitleTextEl) {
      this.sidebarTitleTextEl.textContent = workflowUi.detailWorkflowId ? workflowText("detailTitle") : workflowText("title");
    }
    const _0x5a70d1 = this.sidebarPanel.querySelector("[data-role='workflow-search']");
    if (_0x5a70d1 && _0x5a70d1.value !== (workflowUi.searchKeyword || "")) {
      _0x5a70d1.value = workflowUi.searchKeyword || "";
    }
    this.sidebarContent.replaceChildren();
    if (workflowUi.detailWorkflowId) {
      this._pendingDeleteWorkflowId = "";
      this._renamingWorkflowId = "";
      this.renderWorkflowDetail(items, workflowUi.detailWorkflowId);
      return;
    }
    if (workflows.loading) {
      this.renderLoadingList();
      return;
    }
    const _0x17652d = filterWorkflows(items, workflowUi.searchKeyword);
    if (_0x17652d.length === 0) {
      const _0x22e42c = cleanText(workflowUi.searchKeyword) ? workflowText("empty.noMatches") : workflowText("empty.noWorkflows");
      this.sidebarContent.appendChild(this.renderEmpty(_0x22e42c));
      return;
    }
    for (const _0x32f544 of _0x17652d) {
      this.sidebarContent.appendChild(this.renderWorkflowCard(_0x32f544));
    }
  }
  renderLoadingList() {
    for (let _0x31239e = 0; _0x31239e < 4; _0x31239e++) {
      this.sidebarContent.appendChild(el("div", "v2-workflow-skeleton"));
    }
  }
  renderEmpty(_0x496708) {
    const element_131267 = el("div", "v2-workflow-empty");
    const _0x4f0121 = el("div", "v2-workflow-empty-text", _0x496708);
    element_131267.appendChild(_0x4f0121);
    return element_131267;
  }
  renderCover(_0x4842e8, _0x5d0ab5 = "v2-workflow-cover", _0x168c82 = "EZ Canvas") {
    const element_370106 = el("div", _0x5d0ab5);
    const _0xd7f3da = cleanText(_0x4842e8);
    appendCoverPlaceholder(element_370106, _0x168c82);
    if (_0xd7f3da) {
      const element_4e0c88 = el("img");
      element_4e0c88.src = _0xd7f3da;
      element_4e0c88.alt = workflowText("coverAlt");
      element_4e0c88.draggable = false;
      element_4e0c88.decoding = "async";
      element_4e0c88.addEventListener("load", () => {
        if (element_370106.isConnected) {
          element_370106.replaceChildren(element_4e0c88);
        }
      }, {
        once: true
      });
    }
    return element_370106;
  }
  renderWorkflowCard(_0x31c070) {
    const element_17e1b2 = el("article", "v2-workflow-card");
    const _0x5831a2 = String(_0x31c070?.id || "");
    element_17e1b2.dataset.workflowId = _0x5831a2;
    element_17e1b2.dataset.action = "workflow-view";
    element_17e1b2.appendChild(this.renderCover(_0x31c070.cover));
    const applyingWorkflowId = getState().workflowUi?.applyingWorkflowId;
    const element_9bb9ff = el("button", "v2-workflow-card-load");
    element_9bb9ff.type = "button";
    element_9bb9ff.dataset.action = "workflow-apply";
    element_9bb9ff.dataset.workflowId = _0x5831a2;
    element_9bb9ff.disabled = applyingWorkflowId === _0x31c070.id;
    element_9bb9ff.title = workflowText("loadToCanvas");
    element_9bb9ff.setAttribute("aria-label", workflowText("loadToCanvas"));
    element_9bb9ff.innerHTML = "<svg viewBox=\"0 0 24 24\" aria-hidden=\"true\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\"><path d=\"M16.5 5.5a7.5 7.5 0 1 0-1 13.5\"/><path d=\"M12 14h6v6\"/><path d=\"m18 14-6 6\"/></svg>";
    const element_2fa8c4 = el("button", "v2-workflow-card-delete");
    element_2fa8c4.type = "button";
    element_2fa8c4.dataset.action = "workflow-delete-open";
    element_2fa8c4.dataset.workflowId = _0x5831a2;
    element_2fa8c4.setAttribute("aria-label", workflowText("deleteWorkflow"));
    element_2fa8c4.innerHTML = "<svg viewBox=\"0 0 24 24\" aria-hidden=\"true\"><path fill=\"currentColor\" d=\"M9 3h6l1 2h5v2H3V5h5l1-2zm1 6h2v10h-2V9zm4 0h2v10h-2V9zM7 9h2v10H7V9z\"/></svg>";
    const _0x83996 = el("div", "v2-workflow-card-delete-confirm");
    _0x83996.hidden = this._pendingDeleteWorkflowId !== _0x5831a2;
    const element_3d8831 = el("button", "v2-workflow-card-delete-confirm-btn v2-workflow-card-delete-confirm-btn--danger", "✔");
    element_3d8831.type = "button";
    element_3d8831.dataset.action = "workflow-delete-confirm";
    element_3d8831.dataset.workflowId = _0x5831a2;
    element_3d8831.setAttribute("aria-label", workflowText("confirm"));
    const element_27bbc7 = el("button", "v2-workflow-card-delete-confirm-btn v2-workflow-card-delete-confirm-btn--neutral", "×");
    element_27bbc7.type = "button";
    element_27bbc7.dataset.action = "workflow-delete-cancel";
    element_27bbc7.dataset.workflowId = _0x5831a2;
    element_27bbc7.setAttribute("aria-label", workflowText("cancel"));
    _0x83996.append(element_3d8831, element_27bbc7);
    element_2fa8c4.hidden = this._pendingDeleteWorkflowId === _0x5831a2;
    element_17e1b2.append(element_9bb9ff, element_2fa8c4, _0x83996);
    const element_41a9ed = el("div", "v2-workflow-card-info");
    const element_36862d = el("div", "v2-workflow-card-title");
    element_36862d.dataset.action = "workflow-rename-open";
    element_36862d.dataset.workflowId = _0x5831a2;
    if (this._renamingWorkflowId === _0x5831a2) {
      element_36862d.classList.add("is-editing");
      element_36862d.removeAttribute("data-action");
      element_36862d.removeAttribute("data-workflow-id");
      const element_5d65bd = el("input", "v2-workflow-card-title-input");
      element_5d65bd.type = "text";
      element_5d65bd.value = _0x31c070.name || "";
      element_5d65bd.maxLength = WORKFLOW_LIMITS.nameMax;
      element_5d65bd.dataset.role = "workflow-rename-input";
      element_5d65bd.dataset.workflowId = _0x5831a2;
      element_5d65bd.setAttribute("aria-label", workflowText("name"));
      element_36862d.appendChild(element_5d65bd);
      window.requestAnimationFrame(() => {
        if (!element_5d65bd.isConnected) {
          return;
        }
        element_5d65bd.focus();
        element_5d65bd.select?.();
      });
    } else {
      element_36862d.textContent = _0x31c070.name || workflowText("unnamedWorkflow");
    }
    element_41a9ed.appendChild(element_36862d);
    const _0x38fa23 = cleanText(_0x31c070.note);
    const element_14bad5 = el("button", "v2-workflow-note-hint", "!");
    element_14bad5.type = "button";
    element_14bad5.dataset.note = _0x38fa23 || workflowText("empty.noNote");
    element_14bad5.title = _0x38fa23 || workflowText("empty.noNote");
    element_14bad5.setAttribute("aria-label", _0x38fa23 ? workflowText("noteAria", {
      note: _0x38fa23
    }) : workflowText("empty.noNote"));
    element_41a9ed.appendChild(element_14bad5);
    if (applyingWorkflowId === _0x31c070.id) {
      element_17e1b2.classList.add("is-applying");
    }
    element_17e1b2.appendChild(element_41a9ed);
    return element_17e1b2;
  }
  renderWorkflowDetail(_0x3c2842, _0x35cb44) {
    const workflowById = findWorkflowById(_0x3c2842, _0x35cb44);
    if (!workflowById) {
      this.sidebarContent.appendChild(this.renderEmpty(workflowText("workflowMissing")));
      return;
    }
    const element_257356 = el("div", "v2-workflow-detail");
    element_257356.appendChild(this.renderCover(workflowById.cover, "v2-workflow-detail-cover"));
    element_257356.appendChild(el("div", "v2-workflow-detail-title", workflowById.name));
    element_257356.appendChild(el("div", "v2-workflow-detail-meta", formatWorkflowMetaLine(workflowById)));
    const _0x1ae2d5 = (workflowById.tags || []).map(_0x421cda => cleanText(_0x421cda)).filter(Boolean);
    if (_0x1ae2d5.length > 0) {
      const element_212c39 = el("div", "v2-workflow-tags");
      for (const _0x40324e of _0x1ae2d5) {
        element_212c39.appendChild(el("span", "v2-workflow-tag", _0x40324e));
      }
      element_257356.appendChild(element_212c39);
    }
    const element_350f61 = el("section", "v2-workflow-detail-section");
    element_350f61.appendChild(el("div", "v2-workflow-detail-section-title", workflowText("content")));
    const workflowContentPreviewItems = buildWorkflowContentPreviewItems(workflowById);
    if (workflowContentPreviewItems.length === 0) {
      element_350f61.appendChild(this.renderEmpty(workflowText("empty.noPreviewContent")));
    } else {
      const element_1e7f5a = el("div", "v2-workflow-content-list");
      for (const _0x4b3d91 of workflowContentPreviewItems) {
        element_1e7f5a.appendChild(this.renderWorkflowContentItem(_0x4b3d91));
      }
      element_350f61.appendChild(element_1e7f5a);
    }
    element_257356.appendChild(element_350f61);
    const _0x3cfb8 = cleanText(workflowById.note);
    if (_0x3cfb8) {
      const _0x1a8fa9 = el("div", "v2-workflow-detail-note");
      _0x1a8fa9.textContent = _0x3cfb8;
      element_257356.appendChild(_0x1a8fa9);
    }
    const _0x5e4ed4 = el("div", "v2-workflow-detail-actions");
    if (WORKFLOW_UPDATE_ENTRY_ENABLED) {
      const _0x134f6f = el("button", "v2-workflow-secondary-btn", workflowText("editMeta"));
      _0x134f6f.type = "button";
      _0x134f6f.dataset.action = "workflow-edit-meta";
      _0x134f6f.dataset.workflowId = workflowById.id;
      const _0x2d5ea8 = el("button", "v2-workflow-secondary-btn", workflowText("updateContent"));
      _0x2d5ea8.type = "button";
      _0x2d5ea8.dataset.action = "workflow-open-update";
      _0x2d5ea8.dataset.workflowId = workflowById.id;
      _0x5e4ed4.append(_0x134f6f, _0x2d5ea8);
    }
    const _0x5c7cb1 = el("button", "v2-workflow-primary-btn", workflowText("applyToCanvas"));
    _0x5c7cb1.type = "button";
    _0x5c7cb1.dataset.action = "workflow-apply";
    _0x5c7cb1.dataset.workflowId = workflowById.id;
    if (getState().workflowUi?.applyingWorkflowId === workflowById.id) {
      _0x5c7cb1.disabled = true;
      _0x5c7cb1.textContent = workflowText("applying");
    }
    _0x5e4ed4.append(_0x5c7cb1);
    element_257356.appendChild(_0x5e4ed4);
    this.sidebarContent.appendChild(element_257356);
  }
  renderWorkflowContentItem(_0x1538ad) {
    const element_20f83e = el("article", "v2-workflow-content-item");
    element_20f83e.appendChild(this.renderCover(_0x1538ad.thumbSrc, "v2-workflow-content-thumb", _0x1538ad.placeholderLabel || workflowText("nodeFallback")));
    const element_51f434 = el("div", "v2-workflow-content-info");
    element_51f434.appendChild(el("span", "v2-workflow-content-type", _0x1538ad.typeLabel || workflowText("nodeFallback")));
    element_51f434.appendChild(el("div", "v2-workflow-content-title", _0x1538ad.title || _0x1538ad.typeLabel || workflowText("nodeFallback")));
    const _0xb883f5 = el("div", "v2-workflow-content-summary");
    _0xb883f5.textContent = _0x1538ad.summary || workflowText("empty.noNodePreviewContent");
    element_51f434.appendChild(_0xb883f5);
    element_20f83e.appendChild(element_51f434);
    return element_20f83e;
  }
  playDeleteShake(element_5f315d) {
    if (!element_5f315d) {
      return;
    }
    element_5f315d.classList.remove("is-delete-shaking");
    element_5f315d.offsetWidth;
    element_5f315d.classList.add("is-delete-shaking");
    window.setTimeout(() => {
      if (element_5f315d.isConnected) {
        element_5f315d.classList.remove("is-delete-shaking");
      }
    }, 240);
  }
  findWorkflowCard(_0x553dc6) {
    const _0x36ea9a = String(_0x553dc6 || "").trim();
    if (!_0x36ea9a || !this.sidebarContent) {
      return null;
    }
    for (const _0x577d18 of this.sidebarContent.querySelectorAll(".v2-workflow-card")) {
      if (_0x577d18?.dataset?.workflowId === _0x36ea9a) {
        return _0x577d18;
      }
    }
    return null;
  }
  setWorkflowDeleteConfirm(_0x2fab96, _0x1cc68a) {
    const _0x161970 = String(_0x2fab96 || "").trim();
    if (!_0x161970) {
      return false;
    }
    if (_0x1cc68a && this._pendingDeleteWorkflowId && this._pendingDeleteWorkflowId !== _0x161970) {
      this.setWorkflowDeleteConfirm(this._pendingDeleteWorkflowId, false);
    }
    const workflowCard = this.findWorkflowCard(_0x161970);
    if (!workflowCard) {
      return false;
    }
    const _0x5ae453 = workflowCard.querySelector(".v2-workflow-card-delete");
    const _0x2c0b61 = workflowCard.querySelector(".v2-workflow-card-delete-confirm");
    if (!_0x5ae453 || !_0x2c0b61) {
      return false;
    }
    _0x5ae453.hidden = _0x1cc68a;
    _0x2c0b61.hidden = !_0x1cc68a;
    workflowCard.classList.toggle("is-delete-confirming", _0x1cc68a);
    this._pendingDeleteWorkflowId = _0x1cc68a ? _0x161970 : this._pendingDeleteWorkflowId === _0x161970 ? "" : this._pendingDeleteWorkflowId;
    return true;
  }
  finishWorkflowRename(_0x49d320, _0x19718a = "") {
    const _0x2b1842 = String(_0x49d320 || "").trim();
    if (!_0x2b1842) {
      return false;
    }
    const workflowCard = this.findWorkflowCard(_0x2b1842);
    const element_4728a9 = workflowCard?.querySelector(".v2-workflow-card-title");
    if (!element_4728a9) {
      return false;
    }
    const workflowById = findWorkflowById(getState().workflows?.items || [], _0x2b1842);
    element_4728a9.classList.remove("is-editing");
    element_4728a9.dataset.action = "workflow-rename-open";
    element_4728a9.dataset.workflowId = _0x2b1842;
    element_4728a9.replaceChildren();
    element_4728a9.textContent = cleanText(_0x19718a || workflowById?.name) || workflowText("unnamedWorkflow");
    if (this._renamingWorkflowId === _0x2b1842) {
      this._renamingWorkflowId = "";
    }
    return true;
  }
  startWorkflowRename(_0x59521f) {
    const _0x5424f0 = String(_0x59521f || "").trim();
    if (!_0x5424f0) {
      return false;
    }
    if (this._renamingWorkflowId && this._renamingWorkflowId !== _0x5424f0) {
      this.finishWorkflowRename(this._renamingWorkflowId);
    }
    if (this._pendingDeleteWorkflowId) {
      this.setWorkflowDeleteConfirm(this._pendingDeleteWorkflowId, false);
    }
    const workflowById = findWorkflowById(getState().workflows?.items || [], _0x5424f0);
    const workflowCard = this.findWorkflowCard(_0x5424f0);
    const element_3efdc3 = workflowCard?.querySelector(".v2-workflow-card-title");
    if (!workflowById || !element_3efdc3) {
      return false;
    }
    this._renamingWorkflowId = _0x5424f0;
    element_3efdc3.classList.add("is-editing");
    element_3efdc3.removeAttribute("data-action");
    element_3efdc3.removeAttribute("data-workflow-id");
    const element_24f22f = el("input", "v2-workflow-card-title-input");
    element_24f22f.type = "text";
    element_24f22f.value = workflowById.name || "";
    element_24f22f.maxLength = WORKFLOW_LIMITS.nameMax;
    element_24f22f.dataset.role = "workflow-rename-input";
    element_24f22f.dataset.workflowId = _0x5424f0;
    element_24f22f.setAttribute("aria-label", workflowText("name"));
    element_3efdc3.replaceChildren(element_24f22f);
    window.requestAnimationFrame(() => {
      if (!element_24f22f.isConnected) {
        return;
      }
      element_24f22f.focus();
      element_24f22f.select?.();
    });
    return true;
  }
  handleSidebarClick(event) {
    const _0x3804cb = event.target.closest("[data-action]");
    const action = _0x3804cb?.dataset?.action;
    if (action === "workflow-back") {
      this._pendingDeleteWorkflowId = "";
      this._renamingWorkflowId = "";
      workspaceStore.setWorkflowUi({
        detailWorkflowId: null
      });
      return;
    }
    if (action === "workflow-open-create") {
      event.preventDefault();
      event.stopPropagation();
      this._pendingDeleteWorkflowId = "";
      this._renamingWorkflowId = "";
      this.openCreateModal(null);
      return;
    }
    const workflowId = _0x3804cb?.dataset?.workflowId;
    if (action === "workflow-delete-open" && workflowId) {
      event.preventDefault();
      event.stopPropagation();
      if (this._renamingWorkflowId) {
        this.finishWorkflowRename(this._renamingWorkflowId);
      }
      if (!this.setWorkflowDeleteConfirm(workflowId, true)) {
        this.renderSidebar();
      }
      return;
    }
    if (action === "workflow-delete-cancel") {
      event.preventDefault();
      event.stopPropagation();
      if (!this.setWorkflowDeleteConfirm(workflowId, false)) {
        this._pendingDeleteWorkflowId = "";
        this.renderSidebar();
      }
      return;
    }
    if (action === "workflow-delete-confirm" && workflowId) {
      event.preventDefault();
      event.stopPropagation();
      this.deleteWorkflowById(workflowId);
      return;
    }
    if (action === "workflow-rename-open" && workflowId) {
      event.preventDefault();
      event.stopPropagation();
      if (!this.startWorkflowRename(workflowId)) {
        this._renamingWorkflowId = String(workflowId);
        this.renderSidebar();
      }
      return;
    }
    if (action === "workflow-card-apply" && workflowId) {
      if (event.target.closest("button, input, textarea, select") || event.target.closest(".v2-workflow-card-title")) {
        return;
      }
      event.preventDefault();
      event.stopPropagation();
      this._pendingDeleteWorkflowId = "";
      this._renamingWorkflowId = "";
      this.applyWorkflow(workflowId);
      return;
    }
    if (action === "workflow-view" && workflowId) {
      if (event.target.closest("button, input, textarea, select") || event.target.closest(".v2-workflow-card-title")) {
        return;
      }
      event.preventDefault();
      event.stopPropagation();
      this._pendingDeleteWorkflowId = "";
      this._renamingWorkflowId = "";
      workspaceStore.setWorkflowUi({
        detailWorkflowId: workflowId
      });
      return;
    }
    if (action === "workflow-edit-meta" && workflowId) {
      this._pendingDeleteWorkflowId = "";
      this._renamingWorkflowId = "";
      this.openUpdateModal(workflowId, {
        metaOnly: true
      });
      return;
    }
    if (action === "workflow-open-update" && workflowId) {
      this._pendingDeleteWorkflowId = "";
      this._renamingWorkflowId = "";
      this.openUpdateModal(workflowId, {
        metaOnly: false
      });
      return;
    }
    if (action === "workflow-apply" && workflowId) {
      event.preventDefault();
      event.stopPropagation();
      this._pendingDeleteWorkflowId = "";
      this._renamingWorkflowId = "";
      this.applyWorkflow(workflowId);
      return;
    }
  }
  handleSidebarContextMenu(event) {
    if (event.target?.closest?.("select, " + TEXT_CONTEXT_MENU_TARGET_SELECTOR)) {
      return;
    }
    const _0x254535 = event.target?.closest?.(".v2-workflow-card");
    if (!_0x254535 || !this.sidebarPanel?.contains?.(_0x254535)) {
      return;
    }
    const _0x343ab6 = String(_0x254535.dataset.workflowId || "").trim();
    const workflowById = findWorkflowById(getState().workflows?.items || [], _0x343ab6);
    if (!workflowById) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    const applyingWorkflowId = getState().workflowUi?.applyingWorkflowId;
    const _0x53efc7 = [{
      label: workflowText("detailTitle"),
      icon: "details",
      shortcutActionId: "context-workflow-details",
      action: () => {
        this._pendingDeleteWorkflowId = "";
        this._renamingWorkflowId = "";
        workspaceStore.setWorkflowUi({
          detailWorkflowId: _0x343ab6
        });
      }
    }, {
      label: workflowText("loadToCanvas"),
      icon: "add-to-canvas",
      disabled: applyingWorkflowId === _0x343ab6,
      shortcutActionId: "context-workflow-load",
      action: () => {
        this._pendingDeleteWorkflowId = "";
        this._renamingWorkflowId = "";
        this.applyWorkflow(_0x343ab6);
      }
    }, {
      label: workflowText("rename"),
      icon: "edit",
      shortcutActionId: "context-workflow-rename",
      action: () => {
        if (!this.startWorkflowRename(_0x343ab6)) {
          this._renamingWorkflowId = _0x343ab6;
          this.renderSidebar();
        }
      }
    }];
    _0x53efc7.push({
      label: workflowText("editMeta"),
      icon: "edit",
      disabled: !WORKFLOW_UPDATE_ENTRY_ENABLED,
      shortcutActionId: "context-workflow-edit-meta",
      action: () => this.openUpdateModal(_0x343ab6, {
        metaOnly: true
      })
    }, {
      label: workflowText("updateContent"),
      icon: "update",
      disabled: !WORKFLOW_UPDATE_ENTRY_ENABLED,
      shortcutActionId: "context-workflow-update-content",
      action: () => this.openUpdateModal(_0x343ab6, {
        metaOnly: false
      })
    });
    _0x53efc7.push("sep", {
      label: workflowText("deleteWorkflow"),
      icon: "delete",
      danger: true,
      shortcutActionId: "context-workflow-delete",
      action: () => {
        if (this._renamingWorkflowId) {
          this.finishWorkflowRename(this._renamingWorkflowId);
        }
        if (!this.setWorkflowDeleteConfirm(_0x343ab6, true)) {
          this.renderSidebar();
        }
      }
    });
    this._contextMenuSession = showContextMenu(event.clientX, event.clientY, _0x53efc7, {
      ensureItemIcons: true,
      ownerElement: _0x254535,
      ownerRoot: this.sidebarPanel
    });
  }
  handleSidebarRenameKeydown(event) {
    const target = event.target;
    const workflowId = target?.dataset?.workflowId;
    if (!workflowId) {
      return;
    }
    if (event.key === "Enter") {
      event.preventDefault();
      event.stopPropagation();
      target.dataset.submitted = "1";
      this.commitWorkflowRename(workflowId, target.value);
      return;
    }
    if (event.key === "Escape") {
      event.preventDefault();
      event.stopPropagation();
      if (!this.finishWorkflowRename(workflowId)) {
        this._renamingWorkflowId = "";
        this.renderSidebar();
      }
    }
  }
  async commitWorkflowRename(_0x350027, _0x7ced9) {
    const _0x5be7a6 = String(_0x350027 || "").trim();
    const _0x4d1fe5 = cleanText(_0x7ced9);
    if (!_0x5be7a6) {
      return;
    }
    if (!_0x4d1fe5) {
      showToast(workflowText("errors.nameRequired"), "error");
      return;
    }
    const workflowById = findWorkflowById(getState().workflows?.items || [], _0x5be7a6);
    if (!workflowById) {
      return;
    }
    if (cleanText(workflowById.name) === _0x4d1fe5) {
      if (!this.finishWorkflowRename(_0x5be7a6, workflowById.name)) {
        this._renamingWorkflowId = "";
        this.renderSidebar();
      }
      return;
    }
    let _0x36791c = null;
    try {
      _0x36791c = await renameWorkflow(workflowById, _0x4d1fe5);
      this.finishWorkflowRename(_0x5be7a6, _0x36791c?.name || _0x4d1fe5);
      workspaceStore.upsertWorkflow(_0x36791c);
      showToast(workflowText("renamed"), "success");
    } catch (error_9f2e29) {
      this.finishWorkflowRename(_0x5be7a6, workflowById.name);
      showToast(error_9f2e29?.message || workflowText("renameFailed"), "error");
    } finally {
      this._renamingWorkflowId = "";
    }
  }
  async deleteWorkflowById(_0x561308) {
    const _0x49ad83 = String(_0x561308 || "").trim();
    if (!_0x49ad83) {
      return;
    }
    this.setWorkflowDeleteConfirm(_0x49ad83, false);
    this._pendingDeleteWorkflowId = "";
    this._renamingWorkflowId = "";
    try {
      await deleteWorkflow(_0x49ad83);
      const state = getState();
      const _0x327d20 = (state.workflows?.items || []).filter(_0x3a7ee2 => String(_0x3a7ee2?.id || "") !== _0x49ad83);
      workspaceStore.setWorkflows(_0x327d20);
      if (state.workflowUi?.detailWorkflowId === _0x49ad83) {
        workspaceStore.setWorkflowUi({
          detailWorkflowId: null
        });
      }
      showToast(workflowText("deleted"), "success");
    } catch (error_3f6bae) {
      showToast(error_3f6bae?.message || workflowText("deleteFailed"), "error");
    }
  }
  openCreateModal(_0x40a1d9 = null) {
    workspaceStore.openWorkflowModal({
      tab: "create",
      sourceGroupId: _0x40a1d9
    });
    this.resetCreateDraftFromCurrentSource();
    this.renderModal();
  }
  openUpdateModal(_0x317dfd, {
    metaOnly = false
  } = {}) {
    workspaceStore.openWorkflowModal({
      tab: "update",
      sourceGroupId: null
    });
    workspaceStore.setWorkflowUi({
      updateMetaOnly: metaOnly === true
    });
    this.selectUpdateTarget(_0x317dfd, {
      render: false
    });
    this.renderModal();
  }
  resetCreateDraftFromCurrentSource() {
    const workflowSourceCanvasState = this.getWorkflowSourceCanvasState();
    const workflowSourceContext = this.getWorkflowSourceContext();
    const workflowSourceSummary = buildWorkflowSourceSummary(workflowSourceCanvasState, workflowSourceContext);
    const defaultWorkflowCoverCandidate = this.getCoverCandidates(null, workflowSourceCanvasState)[0] || getDefaultWorkflowCoverCandidate();
    workspaceStore.resetWorkflowDraft({
      name: workflowSourceSummary.isEmpty ? "" : workflowSourceSummary.suggestedName,
      tags: workflowSourceSummary.isEmpty ? [] : workflowSourceSummary.suggestedTags,
      cover: defaultWorkflowCoverCandidate.src || "",
      selectedCoverId: defaultWorkflowCoverCandidate.id
    });
  }
  closeModal() {
    workspaceStore.closeWorkflowModal();
    this.renderModal();
  }
  getWorkflowSourceCanvasState() {
    const state = getState();
    const stateRaw = getStateRaw();
    return sliceCanvasStateForWorkflow(graphStore.serialize(), stateRaw?.nodes || {}, state.workflowUi?.sourceGroupId);
  }
  getWorkflowSourceContext() {
    const state = getState();
    const stateRaw = getStateRaw();
    const _0x2da9f5 = cleanText(state.workflowUi?.sourceGroupId);
    const _0x3f5734 = _0x2da9f5 ? stateRaw?.nodes?.[_0x2da9f5] : null;
    return {
      sourceGroupId: _0x2da9f5 || "",
      sourceLabel: _0x2da9f5 ? workflowText("source.currentGroup") : workflowText("source.wholeCanvas"),
      sourceName: cleanText(_0x3f5734?.name || _0x3f5734?.title || _0x3f5734?.label)
    };
  }
  getWorkflowSourceSummary(_0x3caf39 = this.getWorkflowSourceCanvasState(), _0x5d89e2 = {}) {
    return buildWorkflowSourceSummary(_0x3caf39, {
      ...this.getWorkflowSourceContext(),
      ..._0x5d89e2
    });
  }
  getCoverCandidates(_0x3b3553 = null, _0x12e620 = this.getWorkflowSourceCanvasState()) {
    const workflowSnapshotCoverCandidate = createWorkflowSnapshotCoverCandidate(_0x12e620);
    const workflowCoverCandidates = extractWorkflowCoverCandidates(_0x12e620?.nodes);
    const _0xc072c5 = [];
    if (_0x3b3553?.src) {
      _0xc072c5.push(_0x3b3553);
    }
    if (workflowSnapshotCoverCandidate?.src) {
      _0xc072c5.push(workflowSnapshotCoverCandidate);
    }
    _0xc072c5.push(...workflowCoverCandidates);
    if (_0xc072c5.length === 0) {
      _0xc072c5.push(getDefaultWorkflowCoverCandidate());
    }
    const set = new Set();
    return _0xc072c5.filter(_0x5bf26f => {
      const src = _0x5bf26f.src || _0x5bf26f.id;
      if (set.has(src)) {
        return false;
      }
      set.add(src);
      return true;
    });
  }
  getUpdateCoverCandidates(_0x29f02b, _0x5dc827 = null) {
    const workflowUi = getState().workflowUi || {};
    if (workflowUi.updateMetaOnly && _0x29f02b?.workflowData) {
      return this.getCoverCandidates(_0x5dc827, _0x29f02b.workflowData);
    }
    return this.getCoverCandidates(_0x5dc827);
  }
  renderModal() {
    if (!this.modal || !this.modalBody) {
      return;
    }
    const state = getState();
    const workflowUi = state.workflowUi || {};
    this.modal.classList.toggle("show", workflowUi.modalOpen === true);
    this.modal.setAttribute("aria-hidden", workflowUi.modalOpen === true ? "false" : "true");
    if (!workflowUi.modalOpen) {
      this.modalBody.replaceChildren();
      return;
    }
    for (const element_a6c83e of this.modal.querySelectorAll(".v2-workflow-modal-tab")) {
      element_a6c83e.classList.toggle("active", element_a6c83e.dataset.modalTab === (workflowUi.modalTab || "create"));
    }
    const _0x2ff9dc = workflowUi.modalTab === "update" && !WORKFLOW_UPDATE_ENTRY_ENABLED ? "create" : workflowUi.modalTab;
    if (this.modalTitleTextEl) {
      this.modalTitleTextEl.textContent = _0x2ff9dc === "update" ? workflowUi.updateMetaOnly ? workflowText("modal.editMetaTitle") : workflowText("modal.updateTitle") : workflowText("modal.createTitle");
    }
    this.modalBody.replaceChildren();
    if (_0x2ff9dc === "update") {
      this.renderUpdateForm();
    } else {
      this.renderCreateForm();
    }
  }
  renderCreateForm() {
    const state = getState();
    const workflowUi = state.workflowUi || {};
    const workflowSourceCanvasState = this.getWorkflowSourceCanvasState();
    const workflowSourceSummary = this.getWorkflowSourceSummary(workflowSourceCanvasState);
    const element_73a4ab = el("div", "v2-workflow-create-layout");
    element_73a4ab.appendChild(this.renderWorkflowSourcePanel(workflowSourceSummary));
    const _0x42fe8d = this.renderWorkflowMetaForm({
      mode: "create",
      candidates: this.getCoverCandidates(null, workflowSourceCanvasState),
      sourceSummary: workflowSourceSummary,
      submitText: workflowUi.saving ? workflowText("saving") : workflowText("createConfirm")
    });
    element_73a4ab.appendChild(_0x42fe8d);
    this.modalBody.appendChild(element_73a4ab);
  }
  renderUpdateForm() {
    const state = getState();
    const workflowUi = state.workflowUi || {};
    const _0x1ee5c5 = filterWorkflows(state.workflows?.items || [], workflowUi.updateSearchKeyword || "");
    const element_18f2f9 = el("div", "v2-workflow-create-layout v2-workflow-update-layout");
    const element_46e68b = el("section", "v2-workflow-update-picker v2-workflow-source-panel");
    const element_3415b1 = el("div", "v2-workflow-source-header");
    element_3415b1.appendChild(el("div", "v2-workflow-source-title", workflowText("updatePicker.title")));
    element_3415b1.appendChild(el("div", "v2-workflow-source-scope", workflowText("updatePicker.resultCount", {
      count: _0x1ee5c5.length
    })));
    element_46e68b.appendChild(element_3415b1);
    const _0x432373 = el("input", "v2-workflow-search-input");
    _0x432373.type = "search";
    _0x432373.placeholder = workflowText("updatePicker.searchPlaceholder");
    _0x432373.value = workflowUi.updateSearchKeyword || "";
    _0x432373.dataset.role = "workflow-update-search";
    element_46e68b.appendChild(_0x432373);
    const element_25ac61 = el("div", "v2-workflow-update-list");
    if (_0x1ee5c5.length === 0) {
      const _0x41c63b = el("div", "v2-workflow-source-empty");
      _0x41c63b.textContent = cleanText(workflowUi.updateSearchKeyword) ? workflowText("empty.noMatches") : workflowText("empty.noWorkflows");
      element_25ac61.appendChild(_0x41c63b);
    } else {
      for (const _0x550a14 of _0x1ee5c5) {
        const element_18461f = el("button", "v2-workflow-update-item");
        element_18461f.type = "button";
        element_18461f.dataset.action = "workflow-update-select";
        element_18461f.dataset.workflowId = _0x550a14.id;
        element_18461f.classList.toggle("active", workflowUi.updateTargetId === _0x550a14.id);
        element_18461f.append(this.renderCover(_0x550a14.cover, "v2-workflow-update-thumb"));
        const _0x22f8f7 = el("div", "v2-workflow-update-info");
        _0x22f8f7.append(el("span", "", _0x550a14.name), el("small", "", formatDateTime(_0x550a14.updatedAt)));
        element_18461f.appendChild(_0x22f8f7);
        element_25ac61.appendChild(element_18461f);
      }
    }
    element_46e68b.appendChild(element_25ac61);
    element_18f2f9.appendChild(element_46e68b);
    const workflowById = findWorkflowById(state.workflows?.items || [], workflowUi.updateTargetId);
    const element_ee0ffa = el("div", "v2-workflow-update-editor");
    if (workflowById) {
      const workflowSourceCanvasState = this.getWorkflowSourceCanvasState();
      const workflowSourceSummary = this.getWorkflowSourceSummary(workflowSourceCanvasState);
      const workflowSourceSummary2 = buildWorkflowSourceSummary(workflowById.workflowData, {
        sourceLabel: workflowText("source.historyWorkflow"),
        sourceName: workflowById.name
      });
      const _0x25f498 = workflowById.cover && workflowUi.draft?.cover === workflowById.cover ? {
        id: "existing-" + workflowById.id,
        src: workflowById.cover,
        nodeId: "",
        label: workflowText("currentCover")
      } : null;
      element_ee0ffa.appendChild(this.renderWorkflowMetaForm({
        mode: "update",
        target: workflowById,
        candidates: this.getUpdateCoverCandidates(workflowById, _0x25f498),
        sourceSummary: workflowUi.updateMetaOnly ? null : workflowSourceSummary,
        submitText: workflowUi.saving ? workflowText("updating") : workflowUi.updateMetaOnly ? workflowText("saveMeta") : workflowUi.updateConfirmOpen ? workflowText("confirmOverwrite") : workflowText("updateConfirm")
      }));
    } else {
      element_ee0ffa.appendChild(this.renderWorkflowMetaForm({
        mode: "update",
        candidates: [getDefaultWorkflowCoverCandidate()],
        submitText: workflowText("updateConfirm"),
        disabled: true
      }));
    }
    element_18f2f9.appendChild(element_ee0ffa);
    this.modalBody.appendChild(element_18f2f9);
  }
  renderWorkflowSourcePanel(_0x4919d0, {
    title = workflowText("source.savingContent")
  } = {}) {
    const element_8d3926 = el("section", "v2-workflow-source-panel");
    const element_2039db = el("div", "v2-workflow-source-header");
    element_2039db.appendChild(el("div", "v2-workflow-source-title", title));
    const element_471211 = el("div", "v2-workflow-source-scope", _0x4919d0.sourceLabel || workflowText("source.wholeCanvas"));
    if (_0x4919d0.sourceName) {
      element_471211.appendChild(el("span", "", " · " + _0x4919d0.sourceName));
    }
    element_2039db.appendChild(element_471211);
    element_8d3926.appendChild(element_2039db);
    if (_0x4919d0.isEmpty) {
      const _0x1b3509 = el("div", "v2-workflow-source-empty");
      _0x1b3509.textContent = _0x4919d0.sourceGroupId || _0x4919d0.sourceLabel === workflowText("source.currentGroup") ? workflowText("empty.noGroupNodes") : workflowText("empty.noCanvasNodes");
      element_8d3926.appendChild(_0x1b3509);
      return element_8d3926;
    }
    if (_0x4919d0.typeCounts.length > 0) {
      const element_5d603c = el("div", "v2-workflow-source-types");
      for (const _0x221d3e of _0x4919d0.typeCounts.slice(0, 6)) {
        element_5d603c.appendChild(el("span", "v2-workflow-source-type", _0x221d3e.label + " " + _0x221d3e.count));
      }
      element_8d3926.appendChild(element_5d603c);
    }
    const _0x46249a = _0x4919d0.previewItems.slice(0, 4);
    if (_0x46249a.length > 0) {
      const element_3bddaa = el("div", "v2-workflow-source-preview");
      for (const _0x48acd8 of _0x46249a) {
        element_3bddaa.appendChild(this.renderWorkflowContentItem(_0x48acd8));
      }
      if (_0x4919d0.previewItems.length > _0x46249a.length) {
        element_3bddaa.appendChild(el("div", "v2-workflow-source-more", workflowText("source.moreNodes", {
          count: _0x4919d0.previewItems.length - _0x46249a.length
        })));
      }
      element_8d3926.appendChild(element_3bddaa);
    }
    return element_8d3926;
  }
  renderWorkflowMetaForm({
    mode: _0x21f63c,
    candidates: _0x511177,
    submitText: _0x4bef90,
    sourceSummary = null,
    disabled = false
  }) {
    const workflowUi = getState().workflowUi || {};
    const draft = workflowUi.draft || {};
    const _0x104f29 = _0x21f63c === "create" || _0x21f63c === "update" && !workflowUi.updateMetaOnly;
    const isEmpty = _0x104f29 && sourceSummary?.isEmpty;
    const element_c8ebe6 = el("div", "v2-workflow-form");
    element_c8ebe6.dataset.workflowForm = _0x21f63c;
    element_c8ebe6.classList.toggle("is-disabled", disabled === true);
    const element_407d63 = el("div", "v2-workflow-cover-row");
    element_407d63.appendChild(this.renderCover(draft.cover, "v2-workflow-form-cover"));
    const element_48ec22 = el("div", "v2-workflow-cover-choices");
    for (const _0x245436 of _0x511177) {
      const element_4bcd6d = el("button", "v2-workflow-cover-choice");
      element_4bcd6d.type = "button";
      element_4bcd6d.dataset.action = "workflow-cover-select";
      element_4bcd6d.dataset.coverId = _0x245436.id;
      element_4bcd6d.dataset.coverSrc = _0x245436.src || "";
      element_4bcd6d.classList.toggle("active", _0x245436.id === draft.selectedCoverId);
      element_4bcd6d.title = _0x245436.label;
      element_4bcd6d.appendChild(this.renderCover(_0x245436.src, "v2-workflow-cover-choice-img"));
      element_48ec22.appendChild(element_4bcd6d);
    }
    element_407d63.appendChild(element_48ec22);
    element_c8ebe6.appendChild(element_407d63);
    element_c8ebe6.appendChild(this.renderTextField(workflowText("name"), "workflow-draft-name", draft.name || "", WORKFLOW_LIMITS.nameMax));
    element_c8ebe6.appendChild(this.renderTagsField(draft.tags || []));
    element_c8ebe6.appendChild(this.renderNoteField(draft.note || ""));
    const _0x2ef7b6 = el("div", "v2-workflow-form-error");
    _0x2ef7b6.dataset.role = "workflow-form-error";
    if (workflowUi.error) {
      _0x2ef7b6.textContent = workflowUi.error;
    }
    element_c8ebe6.appendChild(_0x2ef7b6);
    const _0x15dd90 = el("div", "v2-workflow-form-footer");
    const _0x229477 = el("button", "v2-workflow-secondary-btn", workflowText("cancel"));
    _0x229477.type = "button";
    _0x229477.dataset.action = "workflow-modal-close";
    const _0x4c54df = el("button", "v2-workflow-primary-btn", _0x4bef90);
    _0x4c54df.type = "button";
    _0x4c54df.dataset.action = _0x21f63c === "update" ? "workflow-update-submit" : "workflow-create-submit";
    _0x4c54df.disabled = disabled === true || workflowUi.saving === true || !cleanText(draft.name) || isEmpty;
    _0x15dd90.append(_0x229477, _0x4c54df);
    element_c8ebe6.appendChild(_0x15dd90);
    return element_c8ebe6;
  }
  renderTextField(_0x10f7b8, _0xb4e0be, _0x314d81, _0x42e83b) {
    const element_15830e = el("label", "v2-workflow-field");
    element_15830e.appendChild(el("span", "", _0x10f7b8));
    const _0x1df6d9 = el("input", "v2-workflow-input");
    _0x1df6d9.type = "text";
    _0x1df6d9.value = _0x314d81 || "";
    _0x1df6d9.maxLength = _0x42e83b;
    _0x1df6d9.dataset.role = _0xb4e0be;
    element_15830e.appendChild(_0x1df6d9);
    return element_15830e;
  }
  renderNoteField(_0x2107f5) {
    const element_318348 = el("label", "v2-workflow-field v2-workflow-note-field");
    element_318348.appendChild(el("span", "", workflowText("note")));
    const _0x33d7f6 = el("textarea", "v2-workflow-textarea");
    _0x33d7f6.maxLength = WORKFLOW_LIMITS.noteMax;
    _0x33d7f6.value = _0x2107f5 || "";
    _0x33d7f6.dataset.role = "workflow-draft-note";
    _0x33d7f6.placeholder = workflowText("notePlaceholder");
    element_318348.appendChild(_0x33d7f6);
    return element_318348;
  }
  renderTagsField(_0x4ae6ca) {
    const element_5bf4e7 = el("div", "v2-workflow-field");
    element_5bf4e7.appendChild(el("span", "", workflowText("tags")));
    const element_24fcf5 = el("div", "v2-workflow-tag-editor");
    for (const _0x3b6c89 of _0x4ae6ca) {
      const element_2df941 = el("span", "v2-workflow-tag-chip");
      element_2df941.appendChild(document.createTextNode(_0x3b6c89));
      const _0x2402f1 = el("button", "", "×");
      _0x2402f1.type = "button";
      _0x2402f1.dataset.action = "workflow-tag-remove";
      _0x2402f1.dataset.tag = _0x3b6c89;
      element_2df941.appendChild(_0x2402f1);
      element_24fcf5.appendChild(element_2df941);
    }
    const _0x517130 = el("div", "v2-workflow-tag-input-row");
    const _0x449fea = el("input", "v2-workflow-input v2-workflow-tag-input");
    _0x449fea.type = "text";
    _0x449fea.maxLength = WORKFLOW_LIMITS.tagLengthMax;
    _0x449fea.placeholder = _0x4ae6ca.length >= WORKFLOW_LIMITS.tagMax ? workflowText("tagLimitReached") : workflowText("addTagPlaceholder");
    _0x449fea.disabled = _0x4ae6ca.length >= WORKFLOW_LIMITS.tagMax;
    _0x449fea.value = getState().workflowUi?.tagDraft || "";
    _0x449fea.dataset.role = "workflow-tag-draft";
    const _0x16c00f = el("button", "v2-workflow-secondary-btn v2-workflow-tag-add-btn", workflowText("addTag"));
    _0x16c00f.type = "button";
    _0x16c00f.dataset.action = "workflow-tag-add";
    _0x16c00f.disabled = _0x4ae6ca.length >= WORKFLOW_LIMITS.tagMax;
    _0x517130.append(_0x449fea, _0x16c00f);
    element_5bf4e7.append(element_24fcf5, _0x517130);
    return element_5bf4e7;
  }
  handleModalKeydown(event) {
    if (event.key === "Escape") {
      this.closeModal();
      return;
    }
    if (event.key !== "Enter") {
      return;
    }
    const role = event.target?.dataset?.role;
    if (role !== "workflow-tag-draft") {
      return;
    }
    event.preventDefault();
    this.addDraftTag();
  }
  handleModalInput(_0x19181a) {
    const target = _0x19181a.target;
    const role = target?.dataset?.role;
    if (!role) {
      return;
    }
    if (role === "workflow-draft-name") {
      workspaceStore.setWorkflowDraft({
        name: target.value || ""
      });
      this.updateSubmitDisabled();
    } else if (role === "workflow-draft-note") {
      workspaceStore.setWorkflowDraft({
        note: target.value || ""
      });
    } else if (role === "workflow-tag-draft") {
      workspaceStore.setWorkflowUi({
        tagDraft: target.value || ""
      });
    } else if (role === "workflow-update-search") {
      workspaceStore.setWorkflowUi({
        updateSearchKeyword: target.value || "",
        updateConfirmOpen: false
      });
      this.renderModal();
    }
  }
  handleModalClick(_0x1ed839) {
    const _0x920039 = _0x1ed839.target.closest(".v2-workflow-modal-tab");
    if (_0x920039?.dataset?.modalTab) {
      workspaceStore.setWorkflowUi({
        modalTab: _0x920039.dataset.modalTab,
        updateConfirmOpen: false,
        updateMetaOnly: false,
        error: null
      });
      if (_0x920039.dataset.modalTab === "create") {
        this.resetCreateDraftFromCurrentSource();
      }
      this.renderModal();
      return;
    }
    const _0x27931c = _0x1ed839.target.closest("[data-action]");
    const action = _0x27931c?.dataset?.action;
    if (!action) {
      return;
    }
    if (action === "workflow-cover-select") {
      const coverId = _0x27931c.dataset.coverId;
      const _0x97b375 = coverId === DEFAULT_WORKFLOW_COVER_ID ? "" : _0x27931c.dataset.coverSrc || "";
      workspaceStore.setWorkflowDraft({
        selectedCoverId: coverId,
        cover: _0x97b375
      });
      workspaceStore.setWorkflowUi({
        updateConfirmOpen: false
      });
      this.updateCoverSelectionUi(coverId, _0x97b375);
      return;
    }
    if (action === "workflow-tag-add") {
      this.addDraftTag();
      return;
    }
    if (action === "workflow-tag-remove") {
      this.removeDraftTag(_0x27931c.dataset.tag);
      return;
    }
    if (action === "workflow-create-submit") {
      this.submitCreate();
      return;
    }
    if (action === "workflow-update-select") {
      this.selectUpdateTarget(_0x27931c.dataset.workflowId);
      return;
    }
    if (action === "workflow-update-submit") {
      this.submitUpdate();
    }
  }
  updateSubmitDisabled() {
    const _0x7834f9 = this.modalBody?.querySelector("[data-action='workflow-create-submit'], [data-action='workflow-update-submit']");
    if (_0x7834f9) {
      const workflowUi = getState().workflowUi || {};
      const _0x4bba39 = workflowUi.modalTab === "create" || workflowUi.modalTab === "update" && !workflowUi.updateMetaOnly;
      const isEmpty = _0x4bba39 && this.getWorkflowSourceSummary(this.getWorkflowSourceCanvasState()).isEmpty;
      _0x7834f9.disabled = workflowUi.saving === true || !cleanText(workflowUi.draft?.name) || isEmpty;
    }
  }
  updateCoverSelectionUi(_0x2302e9, _0x6108a1) {
    if (!this.modalBody) {
      return;
    }
    const _0x330570 = cleanText(_0x2302e9);
    for (const element_2d98dd of this.modalBody.querySelectorAll(".v2-workflow-cover-choice")) {
      element_2d98dd.classList.toggle("active", element_2d98dd.dataset.coverId === _0x330570);
    }
    const _0x2b67d0 = this.modalBody.querySelector(".v2-workflow-form-cover");
    if (!_0x2b67d0?.parentNode) {
      return;
    }
    _0x2b67d0.replaceWith(this.renderCover(_0x6108a1, "v2-workflow-form-cover"));
  }
  setFormError(_0x4be9ab) {
    workspaceStore.setWorkflowUi({
      error: _0x4be9ab || null
    });
    const _0x436236 = this.modalBody?.querySelector("[data-role='workflow-form-error']");
    if (_0x436236) {
      _0x436236.textContent = _0x4be9ab || "";
    }
  }
  addDraftTag() {
    const workflowUi = getState().workflowUi || {};
    const _0x1a8e38 = cleanText(workflowUi.tagDraft).slice(0, WORKFLOW_LIMITS.tagLengthMax);
    if (!_0x1a8e38) {
      return;
    }
    const workflowTags = normalizeWorkflowTags([...(workflowUi.draft?.tags || []), _0x1a8e38]);
    if ((workflowUi.draft?.tags || []).length >= WORKFLOW_LIMITS.tagMax) {
      this.setFormError(workflowText("errors.tagLimit", {
        limit: WORKFLOW_LIMITS.tagMax
      }));
      return;
    }
    if (workflowTags.length === (workflowUi.draft?.tags || []).length) {
      this.setFormError(workflowText("errors.tagExists"));
      return;
    }
    workspaceStore.setWorkflowDraft({
      tags: workflowTags
    });
    workspaceStore.setWorkflowUi({
      tagDraft: "",
      updateConfirmOpen: false,
      error: null
    });
    this.renderModal();
  }
  removeDraftTag(_0x738680) {
    const workflowUi = getState().workflowUi || {};
    const _0x142bbb = cleanText(_0x738680).toLowerCase();
    const _0x52ab0e = (workflowUi.draft?.tags || []).filter(_0x539df8 => cleanText(_0x539df8).toLowerCase() !== _0x142bbb);
    workspaceStore.setWorkflowDraft({
      tags: _0x52ab0e
    });
    workspaceStore.setWorkflowUi({
      updateConfirmOpen: false,
      error: null
    });
    this.renderModal();
  }
  selectUpdateTarget(_0x11aa7d, {
    render = true
  } = {}) {
    const workflowById = findWorkflowById(getState().workflows?.items || [], _0x11aa7d);
    if (!workflowById) {
      return;
    }
    const workflowUi = getState().workflowUi || {};
    const _0x6fcd1d = workflowById.cover ? {
      id: "existing-" + workflowById.id,
      src: workflowById.cover,
      nodeId: "",
      label: workflowText("currentCover")
    } : null;
    const defaultWorkflowCoverCandidate = this.getUpdateCoverCandidates(workflowById, workflowUi.updateMetaOnly ? _0x6fcd1d : null)[0] || getDefaultWorkflowCoverCandidate();
    const _0x20f0e6 = workflowById.cover ? "existing-" + workflowById.id : defaultWorkflowCoverCandidate.id;
    workspaceStore.setWorkflowUi({
      updateTargetId: workflowById.id,
      updateConfirmOpen: false,
      tagDraft: "",
      error: null
    });
    workspaceStore.setWorkflowDraft({
      name: workflowById.name,
      cover: workflowById.cover || defaultWorkflowCoverCandidate.src || "",
      tags: workflowById.tags || [],
      note: workflowById.note || "",
      selectedCoverId: _0x20f0e6
    });
    if (render) {
      this.renderModal();
    }
  }
  async submitCreate() {
    const workflowUi = getState().workflowUi || {};
    if (workflowUi.saving) {
      return;
    }
    const draft = workflowUi.draft || {};
    if (!cleanText(draft.name)) {
      this.setFormError(workflowText("errors.nameRequired"));
      return;
    }
    const workflowSourceCanvasState = this.getWorkflowSourceCanvasState();
    if (!Array.isArray(workflowSourceCanvasState.nodes) || workflowSourceCanvasState.nodes.length === 0) {
      this.setFormError(workflowUi.sourceGroupId ? workflowText("empty.noGroupNodes") : workflowText("empty.noCanvasNodes"));
      return;
    }
    workspaceStore.setWorkflowSaving(true);
    this.renderModal();
    try {
      const _0xa357e4 = await saveNewWorkflowFromCanvas(workflowSourceCanvasState, draft);
      const _0x3a7529 = this.modalBody?.querySelector(".v2-workflow-form-cover");
      workspaceStore.upsertWorkflow(_0xa357e4);
      playWorkflowSaveFly({
        sourceEl: _0x3a7529
      });
      workspaceStore.closeWorkflowModal();
      this.renderModal();
      showToast(workflowText("created"), "success");
    } catch (error_2de577) {
      workspaceStore.setWorkflowSaving(false);
      this.setFormError(error_2de577?.message || workflowText("saveFailed"));
      this.renderModal();
      showToast(workflowText("saveFailed"), "error");
    }
  }
  async submitUpdate() {
    const state = getState();
    const workflowUi = state.workflowUi || {};
    if (workflowUi.saving) {
      return;
    }
    const workflowById = findWorkflowById(state.workflows?.items || [], workflowUi.updateTargetId);
    if (!workflowById) {
      this.setFormError(workflowText("errors.selectWorkflowToUpdate"));
      return;
    }
    if (!cleanText(workflowUi.draft?.name)) {
      this.setFormError(workflowText("errors.nameRequired"));
      return;
    }
    if (workflowUi.updateMetaOnly) {
      workspaceStore.setWorkflowSaving(true);
      this.renderModal();
      try {
        const _0x370646 = await saveWorkflowMeta(workflowById, workflowUi.draft || {});
        const _0x39f98a = this.modalBody?.querySelector(".v2-workflow-form-cover");
        workspaceStore.upsertWorkflow(_0x370646);
        playWorkflowSaveFly({
          sourceEl: _0x39f98a
        });
        workspaceStore.closeWorkflowModal();
        this.renderModal();
        showToast(workflowText("metaSaved"), "success");
      } catch (error_26387) {
        workspaceStore.setWorkflowSaving(false);
        this.setFormError(error_26387?.message || workflowText("metaSaveFailed"));
        this.renderModal();
        showToast(workflowText("metaSaveFailed"), "error");
      }
      return;
    }
    const workflowSourceCanvasState = this.getWorkflowSourceCanvasState();
    if (!Array.isArray(workflowSourceCanvasState.nodes) || workflowSourceCanvasState.nodes.length === 0) {
      this.setFormError(workflowUi.sourceGroupId ? workflowText("empty.noGroupNodes") : workflowText("empty.noCanvasNodes"));
      return;
    }
    if (!workflowUi.updateConfirmOpen) {
      workspaceStore.setWorkflowUi({
        updateConfirmOpen: true,
        error: null
      });
      this.renderModal();
      return;
    }
    workspaceStore.setWorkflowSaving(true);
    this.renderModal();
    try {
      const _0x2e74d9 = await saveUpdatedWorkflowFromCanvas(workflowById.id, workflowSourceCanvasState, {
        ...(workflowUi.draft || {}),
        existingWorkflow: workflowById
      });
      const _0x4412e0 = this.modalBody?.querySelector(".v2-workflow-form-cover");
      workspaceStore.upsertWorkflow(_0x2e74d9);
      playWorkflowSaveFly({
        sourceEl: _0x4412e0
      });
      workspaceStore.closeWorkflowModal();
      this.renderModal();
      showToast(workflowText("updated"), "success");
    } catch (error_2fef7c) {
      workspaceStore.setWorkflowSaving(false);
      this.setFormError(error_2fef7c?.message || workflowText("updateFailed"));
      this.renderModal();
      showToast(workflowText("updateFailed"), "error");
    }
  }
  getCanvasCenterWorld() {
    const {
      viewport: viewport
    } = getState();
    const _0x31a6f9 = window.innerWidth / 2;
    const _0xf60718 = window.innerHeight / 2;
    const clientWidth = document.documentElement?.clientWidth || window.innerWidth || 0;
    const clientHeight = document.documentElement?.clientHeight || window.innerHeight || 0;
    if (!clientWidth || !clientHeight) {
      return screenToWorld(_0x31a6f9, _0xf60718, viewport);
    }
    let _0x16d31d = 0;
    let _0x143992 = 0;
    let _0x191ff3 = clientWidth;
    let _0x530ff1 = clientHeight;
    const _0x4ac9de = [];
    const _0x4595b7 = document.querySelector("header");
    if (_0x4595b7) {
      _0x4ac9de.push(_0x4595b7);
    }
    const _0x5f34cf = document.querySelector(".sidebar-floating");
    if (_0x5f34cf) {
      _0x4ac9de.push(_0x5f34cf);
    }
    if (this.sidebarPanel?.classList?.contains("show")) {
      _0x4ac9de.push(this.sidebarPanel);
    }
    const _0x1d9335 = 8;
    for (const element_d75c9c of _0x4ac9de) {
      if (!element_d75c9c?.isConnected) {
        continue;
      }
      const boundingClientRect = element_d75c9c.getBoundingClientRect();
      const _0x1527f5 = Math.max(_0x16d31d, boundingClientRect.left);
      const _0x2e8e8a = Math.max(_0x143992, boundingClientRect.top);
      const _0x5539fd = Math.min(_0x191ff3, boundingClientRect.right);
      const _0x1e0edf = Math.min(_0x530ff1, boundingClientRect.bottom);
      if (_0x5539fd <= _0x1527f5 || _0x1e0edf <= _0x2e8e8a) {
        continue;
      }
      if (boundingClientRect.left <= _0x16d31d + _0x1d9335 && boundingClientRect.right > _0x16d31d + _0x1d9335) {
        _0x16d31d = Math.max(_0x16d31d, boundingClientRect.right);
        continue;
      }
      if (boundingClientRect.right >= _0x191ff3 - _0x1d9335 && boundingClientRect.left < _0x191ff3 - _0x1d9335) {
        _0x191ff3 = Math.min(_0x191ff3, boundingClientRect.left);
        continue;
      }
      if (boundingClientRect.top <= _0x143992 + _0x1d9335 && boundingClientRect.bottom > _0x143992 + _0x1d9335) {
        _0x143992 = Math.max(_0x143992, boundingClientRect.bottom);
        continue;
      }
      if (boundingClientRect.bottom >= _0x530ff1 - _0x1d9335 && boundingClientRect.top < _0x530ff1 - _0x1d9335) {
        _0x530ff1 = Math.min(_0x530ff1, boundingClientRect.top);
      }
    }
    const _0x120344 = _0x191ff3 - _0x16d31d;
    const _0x4d0617 = _0x530ff1 - _0x143992;
    const _0x5a3862 = _0x120344 > 40 ? _0x16d31d + _0x120344 / 2 : _0x31a6f9;
    const _0x5bc921 = _0x4d0617 > 40 ? _0x143992 + _0x4d0617 / 2 : _0xf60718;
    return screenToWorld(_0x5a3862, _0x5bc921, viewport);
  }
  async applyWorkflow(_0x3ec8e0) {
    const state = getState();
    const workflowUi = state.workflowUi || {};
    if (workflowUi.applyingWorkflowId) {
      return;
    }
    const workflowById = findWorkflowById(state.workflows?.items || [], _0x3ec8e0);
    if (!workflowById) {
      showToast(workflowText("workflowMissing"), "error");
      return;
    }
    workspaceStore.setWorkflowApplying(workflowById.id);
    try {
      const workflowToCanvas = applyWorkflowToCanvas(workflowById, this.getCanvasCenterWorld());
      if (workflowToCanvas.nodes.length === 0) {
        showToast(workflowText("empty.noApplicableNodes"), "warn");
        return;
      }
      graphStore.batch(() => {
        for (const _0x135c49 of workflowToCanvas.nodes) {
          graphStore.addNode(_0x135c49);
        }
        for (const _0x48722a of workflowToCanvas.edges) {
          graphStore.addEdge(_0x48722a);
        }
        graphStore.setSelectedNodes(workflowToCanvas.nodes.map(_0xabb10d => _0xabb10d.id));
      });
      commit();
      const _0x307905 = Date.now();
      workspaceStore.markWorkflowUsed(workflowById.id, _0x307905);
      saveWorkflowUsage({
        ...workflowById,
        lastUsedAt: _0x307905
      }, _0x307905).catch(() => {});
      showToast(workflowText("applied"), "success");
    } catch (error_34c05a) {
      showToast(error_34c05a?.message || workflowText("applyFailed"), "error");
    } finally {
      workspaceStore.setWorkflowApplying(null);
    }
  }
}
export const workflowManager = new WorkflowManager();
