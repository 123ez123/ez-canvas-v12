import { registerSidebarSubmenu } from "./sidebarSubmenuController.js";
import { pickResultLocalPath } from "../utils/localMediaPath.js";
import { GENERATION_TASK_CENTER_EVENT, listGenerationTaskCenterUpdates } from "./generationTaskCenterEvents.js";
import { ACTIVE_TASK_STATUSES, TERMINAL_TASK_STATUSES, pruneTaskCenterRecords } from "./taskCenterModel.js";
import { createTaskCardView, syncTaskElements } from "./taskCenterListView.js";
import { resolveTaskCenterThumbnail } from "./taskCenterThumbnail.js";
import { createTaskCenterMediaController } from "./taskCenterMediaController.js";
import { executeTaskCenterAction } from "./taskCenterActions.js";
import { getProviderTaskConsoleUrl } from "../config/providerTaskConsole.js";
import AppStoreDefault from "../core/stores/appStore.js";
import { cancelTask } from "../core/generationTaskRuntime.js";
import { onLocaleChange, t } from "../i18n/index.js";
import { desktopBridge } from "../services/desktopBridge.js";
import { showContextMenu } from "./interaction/contextMenuPresenter.js";
const MAX_TASKS = 120;
function el(_0x505f99, _0x4e0a03 = "", _0x36a99a = "") {
  const element = document.createElement(_0x505f99);
  if (_0x4e0a03) {
    element.className = _0x4e0a03;
  }
  if (_0x36a99a) {
    element.textContent = _0x36a99a;
  }
  return element;
}
function taskCenterText(_0x4b4f50, _0x2e4d59 = {}) {
  return t("taskCenter." + _0x4b4f50, _0x2e4d59);
}
function normalizeTask(asset = {}) {
  const _0x415c9a = String(asset.taskId || "").trim();
  if (!_0x415c9a) {
    return null;
  }
  return {
    taskId: _0x415c9a,
    title: String(asset.title || ""),
    provider: String(asset.provider || ""),
    providerProfileId: String(asset.providerProfileId || ""),
    modelId: String(asset.modelId || ""),
    adapterType: String(asset.adapterType || ""),
    projectId: String(asset.projectId || ""),
    canvasId: String(asset.canvasId || ""),
    projectTitle: String(asset.projectTitle || ""),
    navigation: asset.navigation || null,
    nodeId: String(asset.nodeId || "").trim(),
    assetId: String(asset.assetId || "").trim(),
    kind: String(asset.kind || "").trim(),
    source: String(asset.source || "").trim() || "mediaTask",
    status: String(asset.status || "").trim() || "waiting",
    progress: asset.progress == null ? null : Math.max(0, Math.min(1, Number(asset.progress) || 0)),
    message: String(asset.message || "").trim(),
    error: String(asset.error || "").trim(),
    remoteTaskId: String(asset.remoteTaskId || "").trim(),
    cancellable: asset.cancellable === true,
    result: asset.result && typeof asset.result === "object" ? asset.result : null,
    thumbnail: asset.thumbnail || null,
    createdAt: Number(asset.createdAt || 0) || Date.now(),
    startedAt: Number(asset.startedAt || 0) || 0,
    finishedAt: Number(asset.finishedAt || 0) || 0,
    updatedAt: Date.now()
  };
}
function getTaskLabel(_0x280293) {
  const _0xd57e32 = String(_0x280293 || "").trim();
  if (!_0xd57e32) {
    return taskCenterText("taskKinds.mediaTask");
  }
  const _0x234a4d = "taskCenter.taskKinds." + _0xd57e32;
  const _0x4a14c3 = t(_0x234a4d);
  if (_0x4a14c3 === _0x234a4d) {
    return taskCenterText("taskKinds.mediaTask");
  } else {
    return _0x4a14c3;
  }
}
function getStatusLabel(_0x347795) {
  const _0xf4ca59 = String(_0x347795 || "").trim();
  if (!_0xf4ca59) {
    return taskCenterText("statuses.fallback");
  }
  const _0x5dfb44 = "taskCenter.statuses." + _0xf4ca59;
  const _0x1b0398 = t(_0x5dfb44);
  if (_0x1b0398 === _0x5dfb44) {
    return taskCenterText("statuses.fallback");
  } else {
    return _0x1b0398;
  }
}
function formatDuration(_0x6b7f11) {
  const _0x2ab5a4 = Math.max(0, Math.floor(Number(_0x6b7f11 || 0) / 1000));
  const _0x353d2e = Math.floor(_0x2ab5a4 / 60);
  const _0x5554af = _0x2ab5a4 % 60;
  if (_0x353d2e <= 0) {
    return _0x5554af + "s";
  }
  return _0x353d2e + "m " + String(_0x5554af).padStart(2, "0") + "s";
}
function getTaskDuration(response_87afd6) {
  const _0x2c33ab = Number(response_87afd6.startedAt || response_87afd6.createdAt || 0) || 0;
  const _0x1cca9e = Number(response_87afd6.finishedAt || 0) || (ACTIVE_TASK_STATUSES.has(response_87afd6.status) ? Date.now() : 0);
  if (!_0x2c33ab || !_0x1cca9e) {
    return "";
  }
  return formatDuration(_0x1cca9e - _0x2c33ab);
}
function getResultLocalPath(_0x4185b7) {
  return pickResultLocalPath(_0x4185b7);
}
function sortTasks(_0x2ff3bc) {
  const _0x2ad85a = {
    processing: 0,
    waiting: 1,
    failed: 2,
    complete: 3,
    cancelled: 4
  };
  return [..._0x2ff3bc].sort((response_350bf6, response_8552c6) => {
    const _0x4554a6 = _0x2ad85a[response_350bf6.status] ?? 9;
    const _0xe00d18 = _0x2ad85a[response_8552c6.status] ?? 9;
    if (_0x4554a6 !== _0xe00d18) {
      return _0x4554a6 - _0xe00d18;
    }
    return Number(response_8552c6.createdAt || 0) - Number(response_350bf6.createdAt || 0);
  });
}
function getElectronMediaTaskApi() {
  if (desktopBridge.mediaTask.isAvailable()) {
    return desktopBridge.mediaTask;
  } else {
    return null;
  }
}
export class TaskCenterManager {
  constructor({
    generationCancelTask = cancelTask,
    generationStore = AppStoreDefault,
    contextMenuPresenter = showContextMenu
  } = {}) {
    this.generationCancelTask = generationCancelTask;
    this.generationStore = generationStore;
    this.contextMenuPresenter = contextMenuPresenter;
    this.contextMenuSession = null;
    this.panel = null;
    this.listEl = null;
    this.summaryEl = null;
    this.titleEl = null;
    this.clearBtn = null;
    this.badgeEl = null;
    this.tasks = new Map();
    this.cardViews = new Map();
    this.sectionViews = new Map();
    this.pendingActions = new Set();
    this.renderTimer = 0;
    this.clockTimer = 0;
    this.unsubscribe = null;
    this.unsubscribeGenerationTasks = null;
    this.unsubscribeLocale = null;
    this.initPanel();
    this.bindLocaleChange();
    this.bindMediaTasks();
    this.bindGenerationTasks();
  }
  initPanel() {
    const elementById = document.getElementById("btnTasks");
    this.badgeEl = document.getElementById("taskCenterBadge");
    const body = document.querySelector(".sidebar-floating") || document.body;
    this.panel = el("div", "v2-task-center-panel canvas-toolbar-panel-surface");
    this.panel.setAttribute("aria-label", taskCenterText("ariaLabel"));
    const _0x3509ae = el("div", "v2-task-center-header");
    this.titleEl = el("div", "v2-task-center-title", taskCenterText("title"));
    this.clearBtn = el("button", "v2-task-center-action", taskCenterText("clearDone"));
    this.clearBtn.type = "button";
    this.clearBtn.dataset.taskAction = "clear-terminal";
    _0x3509ae.append(this.titleEl, this.clearBtn);
    this.summaryEl = el("div", "v2-task-center-summary");
    this.listEl = el("div", "v2-task-center-list");
    this.mediaController = createTaskCenterMediaController(this.listEl);
    this.panel.append(_0x3509ae, this.summaryEl, this.listEl);
    body.appendChild(this.panel);
    if (elementById) {
      registerSidebarSubmenu({
        key: "tasks",
        button: elementById,
        panel: this.panel,
        open: () => this.show(),
        close: () => this.hide(),
        isOpen: () => this.panel.classList.contains("show")
      });
    }
    this.panel.addEventListener("click", _0x41a846 => this.handleClick(_0x41a846));
    this.panel.addEventListener("contextmenu", _0x2d1013 => this.handleContextMenu(_0x2d1013));
    this.panel.addEventListener("wheel", _0x14227d => this.handleWheel(_0x14227d), {
      passive: false
    });
    this.render();
  }
  handleWheel(event) {
    event.stopPropagation();
    event.stopImmediatePropagation?.();
    if (!this.listEl || this.listEl.contains(event.target)) {
      return;
    }
    const _0x5d139e = Number(event.deltaY || 0);
    if (!_0x5d139e) {
      return;
    }
    const _0x3ad60f = Number(this.listEl.scrollHeight || 0) > Number(this.listEl.clientHeight || 0);
    if (!_0x3ad60f) {
      return;
    }
    event.preventDefault?.();
    this.listEl.scrollTop = Math.max(0, Number(this.listEl.scrollTop || 0) + _0x5d139e);
  }
  bindLocaleChange() {
    this.unsubscribeLocale = onLocaleChange(() => {
      this.render();
    });
  }
  bindMediaTasks() {
    const electronMediaTaskApi = getElectronMediaTaskApi();
    if (!electronMediaTaskApi) {
      this.render();
      return;
    }
    if (typeof electronMediaTaskApi.onUpdate === "function") {
      this.unsubscribe = electronMediaTaskApi.onUpdate(_0x4cbfdb => {
        this.upsertTask(_0x4cbfdb || {});
      });
    }
    if (typeof electronMediaTaskApi.list === "function") {
      electronMediaTaskApi.list({
        limit: MAX_TASKS
      }).then(_0x570313 => {
        if (!Array.isArray(_0x570313)) {
          return;
        }
        _0x570313.forEach(_0x5be58e => this.upsertTask(_0x5be58e, {
          silent: true
        }));
        this.scheduleRender();
      }).catch(() => {});
    }
  }
  bindGenerationTasks() {
    if (!globalThis.window?.addEventListener) {
      return;
    }
    const _0x206b57 = _0x1c2683 => {
      this.upsertTask({
        ...(_0x1c2683?.detail || {}),
        source: _0x1c2683?.detail?.source || "generation"
      });
    };
    window.addEventListener(GENERATION_TASK_CENTER_EVENT, _0x206b57);
    listGenerationTaskCenterUpdates().forEach(_0x41f084 => this.upsertTask(_0x41f084));
    this.unsubscribeGenerationTasks = () => {
      window.removeEventListener(GENERATION_TASK_CENTER_EVENT, _0x206b57);
    };
  }
  show() {
    this.panel?.classList.add("show");
    this.mediaController?.setVisible(true);
    document.getElementById("btnTasks")?.classList.add("active");
    this.render();
    this.startClock();
  }
  hide() {
    this.closeContextMenu();
    this.mediaController?.setVisible(false);
    this.panel?.classList.remove("show");
    document.getElementById("btnTasks")?.classList.remove("active");
    this.stopClock();
    if (this.renderTimer) {
      window.cancelAnimationFrame?.(this.renderTimer);
    }
    this.renderTimer = 0;
  }
  startClock() {
    if (this.clockTimer) {
      return;
    }
    this.clockTimer = window.setInterval(() => {
      if (!this.hasActiveTasks()) {
        this.stopClock();
        return;
      }
      this.render();
    }, 1000);
  }
  stopClock() {
    if (!this.clockTimer) {
      return;
    }
    window.clearInterval(this.clockTimer);
    this.clockTimer = 0;
  }
  closeContextMenu() {
    this.contextMenuSession?.close?.();
    this.contextMenuSession = null;
    this.contextMenuTaskId = "";
  }
  hasActiveTasks() {
    return [...this.tasks.values()].some(response_c28dac => ACTIVE_TASK_STATUSES.has(response_c28dac.status));
  }
  retireDuplicateGenerationTasks(response_b6ac9b) {
    if (response_b6ac9b?.source !== "generation" || response_b6ac9b.kind !== "dreaminaVideo" || !response_b6ac9b.nodeId || !ACTIVE_TASK_STATUSES.has(response_b6ac9b.status)) {
      return;
    }
    for (const [_0x5c54a9, response_fe2f03] of this.tasks.entries()) {
      if (_0x5c54a9 === response_b6ac9b.taskId) {
        continue;
      }
      if (response_fe2f03?.source === "generation" && response_fe2f03.kind === "dreaminaVideo" && response_fe2f03.nodeId === response_b6ac9b.nodeId && response_fe2f03.canvasId === response_b6ac9b.canvasId && response_fe2f03.projectId === response_b6ac9b.projectId && ACTIVE_TASK_STATUSES.has(response_fe2f03.status)) {
        this.tasks.set(_0x5c54a9, {
          ...response_fe2f03,
          status: "complete",
          progress: 1,
          message: response_fe2f03.message || "Replaced by latest task",
          finishedAt: response_fe2f03.finishedAt || Date.now(),
          updatedAt: Date.now()
        });
      }
    }
  }
  upsertTask(_0x50196b, {
    silent = false
  } = {}) {
    const response_488247 = this.tasks.get(_0x50196b?.taskId);
    const task = normalizeTask({
      ...response_488247,
      ..._0x50196b,
      createdAt: _0x50196b?.createdAt || response_488247?.createdAt,
      finishedAt: _0x50196b?.finishedAt || response_488247?.finishedAt
    });
    if (!task) {
      return;
    }
    if (ACTIVE_TASK_STATUSES.has(task.status)) {
      task.finishedAt = 0;
      if (response_488247 && TERMINAL_TASK_STATUSES.has(response_488247.status) && !_0x50196b.createdAt) {
        task.createdAt = Date.now();
      }
    }
    if (TERMINAL_TASK_STATUSES.has(task.status) && !task.finishedAt) {
      task.finishedAt = Date.now();
    }
    this.retireDuplicateGenerationTasks(task);
    const response_4f3314 = this.tasks.get(task.taskId);
    if (response_4f3314 && this.contextMenuTaskId === task.taskId && (response_4f3314.status !== task.status || response_4f3314.cancellable !== task.cancellable)) {
      this.closeContextMenu();
    }
    this.tasks.set(task.taskId, {
      ...(response_4f3314 || {}),
      ...task,
      updatedAt: Date.now()
    });
    this.trimTasks();
    if (!silent) {
      this.scheduleRender();
    }
    if (ACTIVE_TASK_STATUSES.has(task.status) && this.panel?.classList.contains("show")) {
      this.startClock();
    }
  }
  trimTasks() {
    if (this.tasks.size <= MAX_TASKS) {
      return;
    }
    const _0x2e8b27 = pruneTaskCenterRecords([...this.tasks.values()], MAX_TASKS);
    this.tasks = new Map(_0x2e8b27.map(_0x53325c => [_0x53325c.taskId, _0x53325c]));
  }
  scheduleRender() {
    if (!this.panel?.classList.contains("show")) {
      this.updateBadge();
      return;
    }
    if (this.renderTimer) {
      return;
    }
    this.renderTimer = window.requestAnimationFrame(() => {
      this.renderTimer = 0;
      this.render();
    });
  }
  getTaskGroups() {
    const _0x113737 = sortTasks([...this.tasks.values()]);
    return {
      active: _0x113737.filter(response_38ddac => ACTIVE_TASK_STATUSES.has(response_38ddac.status)),
      failed: _0x113737.filter(response_425cee => response_425cee.status === "failed"),
      done: _0x113737.filter(response_ebaf => TERMINAL_TASK_STATUSES.has(response_ebaf.status) && response_ebaf.status !== "failed")
    };
  }
  updateBadge(_0x1c54c7) {
    const _0x32e834 = _0x1c54c7 ? _0x1c54c7.active.length : [...this.tasks.values()].filter(response_f12e52 => ACTIVE_TASK_STATUSES.has(response_f12e52.status)).length;
    if (!this.badgeEl) {
      return;
    }
    if (this.badgeEl.hidden !== _0x32e834 <= 0) {
      this.badgeEl.hidden = _0x32e834 <= 0;
    }
    const _0x4b0b2a = _0x32e834 > 99 ? "99+" : String(_0x32e834);
    if (this.badgeEl.textContent !== _0x4b0b2a) {
      this.badgeEl.textContent = _0x4b0b2a;
    }
  }
  render() {
    if (!this.listEl || !this.summaryEl) {
      return;
    }
    if (!this.panel?.classList.contains("show")) {
      this.updateBadge();
      return;
    }
    const taskGroups = this.getTaskGroups();
    this.updateBadge(taskGroups);
    const _0x3bd8b0 = taskGroups.failed.length;
    const _0x3f51e1 = taskGroups.done.length;
    this.panel?.setAttribute("aria-label", taskCenterText("ariaLabel"));
    if (this.clearBtn) {
      this.clearBtn.textContent = taskCenterText("clearDone");
    }
    if (this.titleEl) {
      this.titleEl.textContent = taskCenterText("title");
    }
    this.summaryEl.textContent = taskCenterText("summary", {
      active: taskGroups.active.length,
      failed: _0x3bd8b0,
      done: _0x3f51e1
    });
    if (this.clearBtn) {
      this.clearBtn.hidden = _0x3f51e1 + _0x3bd8b0 <= 0;
    }
    const _0x4a826b = [];
    for (const [_0x2938c6, _0x564a9b] of Object.entries(taskGroups)) {
      if (!_0x564a9b.length) {
        const _0x55b00d = this.sectionViews.get(_0x2938c6);
        if (_0x55b00d) {
          syncTaskElements(_0x55b00d, [_0x55b00d.children[0]]);
        }
        continue;
      }
      let element_1c7455 = this.sectionViews.get(_0x2938c6);
      if (!element_1c7455) {
        element_1c7455 = el("section", "v2-task-center-section");
        element_1c7455.appendChild(el("div", "v2-task-center-section-title"));
        this.sectionViews.set(_0x2938c6, element_1c7455);
      }
      element_1c7455.children[0].textContent = taskCenterText("sections." + _0x2938c6);
      syncTaskElements(element_1c7455, [element_1c7455.children[0], ..._0x564a9b.map(_0x12ec2c => this.renderTaskCard(_0x12ec2c))]);
      _0x4a826b.push(element_1c7455);
    }
    if (!_0x4a826b.length) {
      this.emptyEl ||= el("div", "v2-task-center-empty");
      this.emptyEl.textContent = taskCenterText("empty");
      _0x4a826b.push(this.emptyEl);
    }
    syncTaskElements(this.listEl, _0x4a826b);
    for (const _0x17fc5c of this.cardViews.keys()) {
      if (!this.tasks.has(_0x17fc5c)) {
        this.cardViews.delete(_0x17fc5c);
      }
    }
    this.mediaController?.sync(this.cardViews.values());
  }
  renderTaskCard(response_4cdf2f) {
    let _0x363c2b = this.cardViews.get(response_4cdf2f.taskId);
    if (!_0x363c2b) {
      _0x363c2b = createTaskCardView(response_4cdf2f.taskId);
      this.cardViews.set(response_4cdf2f.taskId, _0x363c2b);
    }
    const taskDuration = getTaskDuration(response_4cdf2f);
    const _0x2f510c = [];
    const _0x219fb1 = (_0x4c3eaf, _0xd63875, _0x240f89 = {}) => _0x2f510c.push({
      id: _0x4c3eaf,
      label: this.pendingActions.has(response_4cdf2f.taskId + ":" + _0x4c3eaf) ? taskCenterText("pendingAction") : taskCenterText(_0xd63875),
      pending: this.pendingActions.has(response_4cdf2f.taskId + ":" + _0x4c3eaf),
      ..._0x240f89
    });
    if (ACTIVE_TASK_STATUSES.has(response_4cdf2f.status) && response_4cdf2f.cancellable) {
      _0x219fb1("cancel", "actions.cancel", {
        danger: true
      });
    }
    if (response_4cdf2f.navigation) {
      _0x219fb1("locate", "actions.locate");
    }
    if (getProviderTaskConsoleUrl(response_4cdf2f)) {
      _0x219fb1("api-console", "actions.apiConsole");
    }
    if (response_4cdf2f.remoteTaskId) {
      _0x219fb1("copy-task-id", "actions.copyTaskId");
    }
    const resultLocalPath = getResultLocalPath(response_4cdf2f.result);
    if (resultLocalPath) {
      _0x219fb1("reveal", "actions.reveal", {
        localPath: resultLocalPath
      });
    }
    if (response_4cdf2f.error) {
      _0x219fb1("copy-error", "actions.copyError");
    }
    const _0x4f762c = response_4cdf2f.status === "complete" ? response_4cdf2f.thumbnail || resolveTaskCenterThumbnail(response_4cdf2f.result, response_4cdf2f.kind) : null;
    _0x363c2b.update({
      title: response_4cdf2f.title || getTaskLabel(response_4cdf2f.kind),
      context: [response_4cdf2f.projectTitle, response_4cdf2f.provider, response_4cdf2f.modelId].filter(Boolean).join(" · "),
      meta: [response_4cdf2f.message || getStatusLabel(response_4cdf2f.status), taskDuration ? taskCenterText("duration", {
        duration: taskDuration
      }) : ""].filter(Boolean).join(" · "),
      status: response_4cdf2f.status,
      statusLabel: getStatusLabel(response_4cdf2f.status),
      active: ACTIVE_TASK_STATUSES.has(response_4cdf2f.status),
      progress: response_4cdf2f.progress,
      error: response_4cdf2f.error,
      remoteId: response_4cdf2f.remoteTaskId,
      actions: _0x2f510c,
      thumbnail: _0x4f762c,
      thumbnailLabel: _0x4f762c ? taskCenterText("resultPreview", {
        count: _0x4f762c.count
      }) : ""
    });
    return _0x363c2b.card;
  }
  handleClick(event) {
    const _0x5834a6 = event.target.closest("[data-task-action]");
    if (!_0x5834a6 || _0x5834a6.disabled) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    const taskAction = _0x5834a6.dataset.taskAction || "";
    this.runTaskAction(taskAction, {
      taskId: _0x5834a6.dataset.taskId || "",
      localPath: _0x5834a6.dataset.localPath || ""
    });
  }
  handleContextMenu(event) {
    const _0x39c6f9 = event.target?.closest?.(".v2-task-card");
    if (!_0x39c6f9 || !this.panel?.contains?.(_0x39c6f9)) {
      return;
    }
    const _0x5939bd = String(_0x39c6f9.dataset.taskId || "");
    const response_13eb10 = this.tasks.get(_0x5939bd);
    if (!response_13eb10) {
      return;
    }
    const _0x3d8530 = [];
    if (ACTIVE_TASK_STATUSES.has(response_13eb10.status) && response_13eb10.cancellable === true) {
      _0x3d8530.push({
        label: taskCenterText("actions.cancel"),
        icon: "cancel",
        danger: true,
        shortcutActionId: "context-task-cancel",
        action: () => this.runTaskAction("cancel", {
          taskId: _0x5939bd
        })
      });
    }
    const resultLocalPath = getResultLocalPath(response_13eb10.result);
    if (resultLocalPath) {
      _0x3d8530.push({
        label: taskCenterText("actions.reveal"),
        icon: "reveal",
        shortcutActionId: "context-task-reveal",
        disabled: !desktopBridge.shell.canShowItemInFolder(),
        action: () => this.runTaskAction("reveal", {
          localPath: resultLocalPath
        })
      });
    }
    if (response_13eb10.error) {
      _0x3d8530.push({
        label: taskCenterText("actions.copyError"),
        icon: "copy",
        shortcutActionId: "context-task-copy-error",
        action: () => this.runTaskAction("copy-error", {
          taskId: _0x5939bd
        })
      });
    }
    if (!_0x3d8530.length) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    this.closeContextMenu();
    this.contextMenuTaskId = _0x5939bd;
    this.contextMenuSession = this.contextMenuPresenter(event.clientX, event.clientY, _0x3d8530, {
      ensureItemIcons: true,
      ownerElement: _0x39c6f9,
      ownerRoot: this.panel
    });
  }
  runTaskAction(_0x1a9087, {
    taskId = "",
    localPath = ""
  } = {}) {
    if (_0x1a9087 === "clear-terminal") {
      this.closeContextMenu();
      for (const [_0x402ded, response_5910bd] of this.tasks) {
        if (TERMINAL_TASK_STATUSES.has(response_5910bd.status)) {
          this.tasks.delete(_0x402ded);
        }
      }
      this.render();
      return Promise.resolve();
    }
    const _0x40cdea = taskId + ":" + _0x1a9087;
    if (this.pendingActions.has(_0x40cdea)) {
      return Promise.resolve();
    }
    this.pendingActions.add(_0x40cdea);
    this.render();
    return executeTaskCenterAction(this, _0x1a9087, this.tasks.get(taskId), localPath, taskCenterText).catch(_0x444e40 => window.showToast?.(_0x444e40?.message || taskCenterText("actionFailed"), "error")).finally(() => {
      this.pendingActions.delete(_0x40cdea);
      this.render();
    });
  }
}
export function initTaskCenterManager(_0x5e8125 = {}) {
  if (globalThis.window?.__aiCanvasTaskCenterManager) {
    return globalThis.window.__aiCanvasTaskCenterManager;
  }
  const taskCenterManager = new TaskCenterManager(_0x5e8125);
  globalThis.window.__aiCanvasTaskCenterManager = taskCenterManager;
  return taskCenterManager;
}
