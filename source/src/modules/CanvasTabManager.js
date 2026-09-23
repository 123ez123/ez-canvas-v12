import { clearRendererCache } from "../core/renderer.js";
import { captureBackgroundTaskCanvas } from "./backgroundTaskCanvasSnapshot.js";
import { warmupCanvasVisibleMedia } from "../core/canvasMediaWarmup.js";
import { getCanvasMediaSchedulerStats } from "./canvasMediaScheduler.js";
import { resetHistory } from "./history.js";
import AppStoreDefault, { createStore } from "../core/stores/appStore.js";
import { isGenerationTaskTerminalStatus } from "../core/generationTaskLifecycle.js";
import { handoffActiveGenerationTasks, hasActiveGenerationTasksForStore, restoreActiveGenerationTasks } from "../core/generationTaskRuntime.js";
import { startVideoThumbBackfill } from "./videoThumbBackfill.js";
import { sanitizeMultiCanvasDataForPersistence } from "../utils/thumbnailPersistence.js";
import { createStableSignature } from "../utils/stableSignature.js";
import { flushAllPendingPromptHtmlCommits } from "./nodePromptShared.js";
import { captureCanvasVisualSnapshot, captureCanvasVisualSnapshotFromElectron, hideCanvasVisualSnapshotOverlay, normalizeCanvasVisualSnapshot } from "./canvasVisualSnapshot.js";
import { t } from "../i18n/index.js";
import { desktopBridge } from "../services/desktopBridge.js";
import { saveTextDownload } from "../services/downloadSaveService.js";
import { showContextMenu } from "./interaction/contextMenuPresenter.js";
import { assertCanvasProjectSaveAllowed, normalizeCanvasProjectAccess } from "../services/canvasProjectAccess.js";
import { createCanvasProjectBadge } from "../components/sharedProjectIcon.js";
function canvasTabsText(_0x2376c0, _0x24fbe3 = {}) {
  return t("canvasTabs." + _0x2376c0, _0x24fbe3);
}
function markPerf(_0x29d6e7) {
  if (typeof performance?.mark !== "function") {
    return;
  }
  performance.mark(_0x29d6e7);
}
function measurePerf(_0x1ede88, _0x562b32, _0x36c79f) {
  if (typeof performance?.measure !== "function") {
    return;
  }
  try {
    performance.measure(_0x1ede88, _0x562b32, _0x36c79f);
  } catch {}
}
const CANVAS_MEDIA_WARMUP_OPEN_DELAY_MS = 350;
const CANVAS_MEDIA_WARMUP_OPEN_MAX_JOBS = 96;
const CANVAS_MEDIA_WARMUP_SNAPSHOT_MAX_JOBS = 48;
const VISUAL_SNAPSHOT_BACKFILL_DELAYS_MS = [1200, 3000, 7000, 14000, 22000];
const DENSE_VISUAL_SNAPSHOT_NODE_COUNT = 120;
const DENSE_VISUAL_SNAPSHOT_BACKFILL_DELAYS_MS = [9000, 18000, 30000, 45000];
const VISUAL_SNAPSHOT_BACKFILL_RETRY_MS = 2500;
const VISUAL_SNAPSHOT_INTERACTION_SETTLE_MS = 500;
function countCanvasNodes(_0x1664dc) {
  if (Array.isArray(_0x1664dc)) {
    return _0x1664dc.length;
  }
  if (_0x1664dc && typeof _0x1664dc === "object") {
    return Object.keys(_0x1664dc).length;
  }
  return 0;
}
function isChromeShellRuntime() {
  const _0x27b263 = String(globalThis.location?.search || globalThis.window?.location?.search || "");
  return new URLSearchParams(_0x27b263).get("aicRuntime") === "chrome-shell";
}
function createEmptyCanvasSnapshot() {
  return {
    nodes: [],
    edges: [],
    viewport: {
      x: 0,
      y: 0,
      zoom: 1.1
    },
    assets: [],
    storyboard3dProjects: [],
    _persistRevHint: 0,
    _contentPersistRevHint: 0
  };
}
function cloneMultiDataSnapshot(_0x32f455) {
  if (typeof structuredClone === "function") {
    try {
      return structuredClone(_0x32f455);
    } catch {}
  }
  try {
    return JSON.parse(JSON.stringify(_0x32f455));
  } catch {
    return {
      canvases: [],
      activeCanvasId: null
    };
  }
}
function isRecoverableTaskStatus(_0x5e8d8c) {
  const _0x20e5bc = String(_0x5e8d8c || "").trim();
  return !_0x20e5bc || !isGenerationTaskTerminalStatus(_0x20e5bc);
}
function markRecoveringGenerationNode(_0x2ee44a) {
  if (!_0x2ee44a || typeof _0x2ee44a !== "object") {
    return _0x2ee44a;
  }
  if (!_0x2ee44a.generationStartTime || _0x2ee44a.generationDuration != null) {
    return _0x2ee44a;
  }
  const _0x49d20e = {
    ..._0x2ee44a
  };
  let _0x19f44f = false;
  if (String(_0x49d20e.rhTaskId || "").trim() && isRecoverableTaskStatus(_0x49d20e.rhTaskStatus)) {
    _0x49d20e.rhTaskRecovering = true;
    _0x19f44f = true;
  }
  if (String(_0x49d20e.dreaminaSubmitId || "").trim() && isRecoverableTaskStatus(_0x49d20e.dreaminaTaskStatus) && isRecoverableTaskStatus(_0x49d20e.dreaminaTaskPhase)) {
    _0x49d20e.dreaminaTaskRecovering = true;
    _0x19f44f = true;
  }
  if (String(_0x49d20e.asyncTaskId || "").trim() && isRecoverableTaskStatus(_0x49d20e.asyncTaskStatus)) {
    _0x49d20e.asyncTaskRecovering = true;
    _0x19f44f = true;
  }
  if (!_0x19f44f) {
    return _0x2ee44a;
  }
  _0x49d20e.isGenerating = true;
  _0x49d20e.jobStatus = isRecoverableTaskStatus(_0x49d20e.jobStatus) ? "running" : _0x49d20e.jobStatus;
  _0x49d20e.generationDuration = null;
  return _0x49d20e;
}
function markRecoveringGenerationSnapshot(_0xb6794e) {
  if (!_0xb6794e || typeof _0xb6794e !== "object") {
    return _0xb6794e;
  }
  if (Array.isArray(_0xb6794e.nodes)) {
    return {
      ..._0xb6794e,
      nodes: _0xb6794e.nodes.map(_0x224ea3 => markRecoveringGenerationNode(_0x224ea3))
    };
  }
  if (_0xb6794e.nodes && typeof _0xb6794e.nodes === "object") {
    return {
      ..._0xb6794e,
      nodes: Object.fromEntries(Object.entries(_0xb6794e.nodes).map(([_0x1d9849, _0x2570ae]) => [_0x1d9849, markRecoveringGenerationNode(_0x2570ae)]))
    };
  }
  return _0xb6794e;
}
function getCanvasNodesList(_0x37e571 = {}) {
  const nodes = _0x37e571?.nodes;
  if (Array.isArray(nodes)) {
    return nodes;
  }
  if (nodes && typeof nodes === "object") {
    return Object.values(nodes);
  }
  return [];
}
function hasLiveGenerationNode(_0x26e28a = {}) {
  if (!_0x26e28a || typeof _0x26e28a !== "object") {
    return false;
  }
  if (_0x26e28a.isGenerating !== true || _0x26e28a.generationDuration != null) {
    return false;
  }
  const _0x5b42f9 = [_0x26e28a.jobStatus, _0x26e28a.rhTaskStatus, _0x26e28a.dreaminaTaskStatus, _0x26e28a.dreaminaTaskPhase, _0x26e28a.asyncTaskStatus, _0x26e28a.mediaTaskStatus];
  return !_0x5b42f9.some(_0x21c24c => {
    const _0x492e8c = String(_0x21c24c || "").trim().toLowerCase();
    if (!_0x492e8c || _0x492e8c === "idle") {
      return false;
    }
    return isGenerationTaskTerminalStatus(_0x492e8c);
  });
}
function canvasHasLiveGeneration(_0x3edecf = {}) {
  return getCanvasNodesList(_0x3edecf).some(_0x3c2a96 => hasLiveGenerationNode(_0x3c2a96));
}
export function buildTabsRenderSignature(_0x178f21 = [], _0x5961ea = null) {
  return (_0x5961ea || "") + "::" + (Array.isArray(_0x178f21) ? _0x178f21 : []).map(_0x224ae5 => (_0x224ae5?.id || "") + ":" + (_0x224ae5?.name || "")).join("|");
}
export function getCanvasTabScrollMetrics(element_ef8b7f = {}) {
  const _0x5df2b3 = Math.max(0, Number(element_ef8b7f.scrollWidth) || 0);
  const _0x5d0a6b = Math.max(0, Number(element_ef8b7f.clientWidth) || Number(element_ef8b7f.getBoundingClientRect?.().width) || Number(element_ef8b7f.offsetWidth) || 0);
  const _0x37a754 = Math.max(0, _0x5df2b3 - _0x5d0a6b);
  const _0x1ff9fb = Math.min(_0x37a754, Math.max(0, Number(element_ef8b7f.scrollLeft) || 0));
  return {
    clientWidth: _0x5d0a6b,
    maxScrollLeft: _0x37a754,
    scrollLeft: _0x1ff9fb,
    scrollWidth: _0x5df2b3
  };
}
export function scrollCanvasTabsWithWheel(_0xf2a679, event_54ec71 = {}) {
  if (!_0xf2a679) {
    return false;
  }
  const {
    clientWidth: clientWidth,
    maxScrollLeft: maxScrollLeft,
    scrollLeft: scrollLeft
  } = getCanvasTabScrollMetrics(_0xf2a679);
  if (maxScrollLeft <= 1) {
    return false;
  }
  const _0x58aae7 = Number(event_54ec71.deltaX) || 0;
  const _0x271d6c = Number(event_54ec71.deltaY) || 0;
  const _0x24084e = Math.abs(_0x58aae7) > Math.abs(_0x271d6c) && _0x58aae7 !== 0 ? _0x58aae7 : _0x271d6c;
  if (!_0x24084e) {
    return false;
  }
  const _0x21fd85 = Number(event_54ec71.deltaMode) || 0;
  const _0x1155cc = _0x21fd85 === 1 ? 16 : _0x21fd85 === 2 ? Math.max(clientWidth, 1) : 1;
  const _0x49fc24 = Math.min(maxScrollLeft, Math.max(0, scrollLeft + _0x24084e * _0x1155cc));
  if (_0x49fc24 === scrollLeft) {
    return false;
  }
  _0xf2a679.scrollLeft = _0x49fc24;
  event_54ec71.preventDefault?.();
  return true;
}
function normalizeCanvasProjectContext(project = {}, project2 = {}) {
  const _0x208d0b = String(project2.canvasId || "").trim();
  const _0x39ee3b = String(project.projectName || project2.projectName || "").trim();
  return {
    projectId: String(project.projectId || project2.projectId || _0x208d0b).trim(),
    filename: String(project.filename || "").trim(),
    projectName: _0x39ee3b,
    recentId: String(project.recentId || "").trim(),
    displayPath: String(project.displayPath || "").trim(),
    lastModified: Math.max(0, Number(project.lastModified || 0) || 0),
    isTemporary: project.isTemporary === true,
    workspaceProjectScoped: project.workspaceProjectScoped !== false
  };
}
function captureCurrentProjectContext(_0x1f8fe3 = {}) {
  if (typeof window === "undefined") {
    return normalizeCanvasProjectContext({}, {
      canvasId: _0x1f8fe3?.id,
      projectName: _0x1f8fe3?.name
    });
  }
  return normalizeCanvasProjectContext({
    projectId: window.currentProjectId,
    filename: window._v2CurrentFile,
    projectName: globalThis.document?.getElementById?.("projectNameText")?.textContent || _0x1f8fe3?.name,
    recentId: window._v2CurrentRecentProjectId,
    displayPath: window._v2CurrentProjectDisplayPath,
    lastModified: window._v2CurrentProjectLastModified,
    workspaceProjectScoped: window._v2WorkspaceProjectScoped !== false
  }, {
    canvasId: _0x1f8fe3?.id,
    projectName: _0x1f8fe3?.name
  });
}
const CanvasTabManager = {
  _canvases: [],
  _projectBadges: new Map(),
  _activeId: null,
  _projectContextByCanvasId: new Map(),
  _lastPersistRevByCanvas: new Map(),
  _lastContentPersistRevByCanvas: new Map(),
  _savedSignatureByCanvas: new Map(),
  _lastTabsRenderSignature: "",
  _tabContainerBound: false,
  _visualSnapshotBackfillTimers: [],
  _visualSnapshotIdleRetryTimer: null,
  _visualSnapshotIdleRetryCanvasId: null,
  _visualSnapshotBackfillCapturePromise: null,
  _visualSnapshotBackfillGeneration: 0,
  _visualSnapshotInteractionGuardDocument: null,
  _visualSnapshotInteractionGuardHandlers: null,
  _visualSnapshotActivePointers: new Set(),
  _visualSnapshotSettleUntil: 0,
  _mediaWarmupTimer: null,
  _tabOverflowResizeObserver: null,
  _taskSafeCanvasTransitionPromise: null,
  _backgroundTaskStores: new Map(),
  _showTaskTransitionBlocked(_0x580f09, _0x254826 = "switchBlockedByTasks") {
    const _0x332a27 = Math.max(1, Number(_0x580f09?.blockers?.length || _0x580f09?.activeCount || 0));
    window.showToast?.(canvasTabsText(_0x254826, {
      count: _0x332a27
    }), "warn");
  },
  async _runTaskSafeCanvasTransition(_0x24add7) {
    if ((await AppStoreDefault.getGraphMutationPolicy?.()?.beforeWorkspaceTransition?.()) === false) {
      return false;
    }
    if (this._taskSafeCanvasTransitionPromise) {
      return this._taskSafeCanvasTransitionPromise;
    }
    const _0x39a0fc = (async () => {
      return _0x24add7();
    })();
    this._taskSafeCanvasTransitionPromise = _0x39a0fc;
    try {
      return await _0x39a0fc;
    } finally {
      if (this._taskSafeCanvasTransitionPromise === _0x39a0fc) {
        this._taskSafeCanvasTransitionPromise = null;
      }
    }
  },
  _getStorePersistRev() {
    return Number(AppStoreDefault.getStateRaw()?._persistRev || 0);
  },
  _getStoreContentPersistRev() {
    return Number(AppStoreDefault.getStateRaw()?._contentPersistRev || 0);
  },
  _rememberCanvasPersistRev(_0x2b68d4 = this._activeId) {
    if (!_0x2b68d4) {
      return;
    }
    this._lastPersistRevByCanvas.set(_0x2b68d4, this._getStorePersistRev());
    this._lastContentPersistRevByCanvas.set(_0x2b68d4, this._getStoreContentPersistRev());
  },
  _scheduleWorkspaceCacheSave() {
    return window._triggerLocalCacheSave?.();
  },
  _syncBackgroundTaskCanvas(_0x250766, _0x25c7cd, {
    persist = true,
    updatedNodeId: _0x3475b2
  } = {}) {
    const index = this._canvases.findIndex(_0x801fef => _0x801fef.id === _0x250766);
    if (index === -1 || !_0x25c7cd) {
      return false;
    }
    const _0x1f3db8 = captureBackgroundTaskCanvas(_0x25c7cd, this._canvases[index], _0x3475b2);
    const snapshot = _0x1f3db8.snapshot;
    const _0x2c2ba7 = Number(_0x25c7cd.getStateRaw()?._persistRev || 0);
    const _0x4bd771 = Number(_0x25c7cd.getStateRaw()?._contentPersistRev || 0);
    const _0x34cd48 = this._buildCanvasRecord(this._canvases[index], snapshot);
    _0x34cd48._persistRevHint = _0x2c2ba7;
    _0x34cd48._contentPersistRevHint = _0x4bd771;
    this._canvases[index] = _0x34cd48;
    _0x1f3db8.remember(_0x34cd48);
    if (persist) {
      this._scheduleWorkspaceCacheSave();
      this._notifyDirtyStateChanged();
    }
    return true;
  },
  _handoffActiveCanvasTasks(_0x38764b = this._activeId) {
    if (!_0x38764b || !hasActiveGenerationTasksForStore(AppStoreDefault)) {
      return {
        ok: true,
        movedCount: 0,
        taskScopeId: _0x38764b || ""
      };
    }
    let _0x209306 = null;
    let _0x38963a = null;
    try {
      _0x209306 = createStore();
      _0x209306.hydrateTrustedSnapshot(AppStoreDefault.serialize(), {
        preserveLiveGeneration: true
      });
      _0x38963a = handoffActiveGenerationTasks({
        sourceStore: AppStoreDefault,
        targetStore: _0x209306,
        taskScopeId: _0x38764b,
        mirrorTaskState: ({
          updatedNodeId: _0x126180
        } = {}) => this._syncBackgroundTaskCanvas(_0x38764b, _0x209306, {
          persist: true,
          updatedNodeId: _0x126180
        })
      });
      if (_0x38963a.movedCount > 0) {
        this._backgroundTaskStores.set(_0x38764b, _0x209306);
        this._syncBackgroundTaskCanvas(_0x38764b, _0x209306, {
          persist: false
        });
      }
      return _0x38963a;
    } catch (error_3c34bf) {
      restoreActiveGenerationTasks({
        taskScopeId: _0x38764b,
        targetStore: AppStoreDefault
      });
      this._backgroundTaskStores.delete(_0x38764b);
      console.error("[CanvasTabManager] Failed to hand off active generation tasks:", error_3c34bf);
      return {
        ok: false,
        movedCount: 0,
        activeCount: Number(_0x38963a?.movedCount || 1),
        taskScopeId: _0x38764b,
        blockers: [{
          reason: "background-store-handoff-failed",
          error: error_3c34bf
        }]
      };
    }
  },
  _restoreActiveCanvasTasks(_0x22273e = this._activeId) {
    const _0x147786 = restoreActiveGenerationTasks({
      taskScopeId: _0x22273e,
      targetStore: AppStoreDefault
    });
    this._backgroundTaskStores.delete(_0x22273e);
    return _0x147786;
  },
  _scheduleWorkspaceMetaCacheSave() {
    return window._triggerLocalCacheMetaSave?.() ?? window._triggerLocalCacheSave?.();
  },
  _markCanvasMetaDirty() {
    return this._scheduleWorkspaceMetaCacheSave();
  },
  _notifyDirtyStateChanged() {
    if (typeof window === "undefined" || typeof window.dispatchEvent !== "function") {
      return;
    }
    if (typeof CustomEvent === "function") {
      window.dispatchEvent(new CustomEvent("aicanvas:dirty-state-changed"));
      return;
    }
    if (typeof Event === "function") {
      window.dispatchEvent(new Event("aicanvas:dirty-state-changed"));
    }
  },
  _notifyActiveCanvasChanged(_0x5ba0b4 = "switch") {
    const _activeId = this._activeId || "";
    if (!_activeId || typeof window === "undefined" || typeof window.dispatchEvent !== "function") {
      return;
    }
    const _0x2452e0 = {
      canvasId: _activeId,
      reason: _0x5ba0b4,
      projectContext: this.getCanvasProjectContext(_activeId)
    };
    if (typeof CustomEvent === "function") {
      window.dispatchEvent(new CustomEvent("aicanvas:active-canvas-changed", {
        detail: _0x2452e0
      }));
      return;
    }
    if (typeof Event === "function") {
      const event = new Event("aicanvas:active-canvas-changed");
      event.detail = _0x2452e0;
      window.dispatchEvent(event);
    }
  },
  _applyActiveCanvasProjectContext() {
    if (typeof window === "undefined") {
      return false;
    }
    const canvasProjectContext = this.getCanvasProjectContext();
    if (!canvasProjectContext) {
      return false;
    }
    window.currentProjectId = canvasProjectContext.projectId;
    window._v2CurrentFile = canvasProjectContext.filename;
    window._v2CurrentRecentProjectId = canvasProjectContext.recentId;
    window._v2CurrentProjectDisplayPath = canvasProjectContext.displayPath;
    window._v2CurrentProjectLastModified = canvasProjectContext.lastModified;
    window._v2WorkspaceProjectScoped = canvasProjectContext.workspaceProjectScoped;
    const _0x42c2d5 = globalThis.document?.getElementById?.("projectNameText");
    if (_0x42c2d5) {
      _0x42c2d5.textContent = canvasProjectContext.projectName || this._canvases.find(_0x46d034 => _0x46d034?.id === this._activeId)?.name || "";
      _0x42c2d5.parentElement?.querySelector?.(".canvas-project-badge")?.remove();
      const canvasProjectAccess = this.getCanvasProjectAccess();
      const canvasProjectBadge = createCanvasProjectBadge(canvasProjectAccess);
      if (canvasProjectBadge) {
        _0x42c2d5.before?.(canvasProjectBadge);
      }
    }
    return true;
  },
  setCanvasProjectContext(_0x34c238, _0x320d34 = {}, {
    persist = true
  } = {}) {
    const _0x3816f4 = this._canvases.find(_0x24aebf => _0x24aebf?.id === _0x34c238);
    if (!_0x3816f4) {
      return null;
    }
    const canvasProjectContext = normalizeCanvasProjectContext(_0x320d34, {
      canvasId: _0x34c238,
      projectName: _0x3816f4.name
    });
    this._projectContextByCanvasId.set(_0x34c238, canvasProjectContext);
    if (_0x34c238 === this._activeId) {
      this._applyActiveCanvasProjectContext();
      this._notifyActiveCanvasChanged("context");
    }
    if (persist) {
      this._markCanvasMetaDirty();
    }
    return {
      ...canvasProjectContext
    };
  },
  getCanvasProjectContext(_0x21d6ea = this._activeId) {
    const _0x56b55c = this._projectContextByCanvasId.get(_0x21d6ea);
    if (_0x56b55c) {
      return {
        ..._0x56b55c
      };
    } else {
      return null;
    }
  },
  findCanvasIdByProjectIdentity(project = {}) {
    const _0x3356a7 = (_0x370c2b, {
      path = false
    } = {}) => {
      const _0x48d885 = String(_0x370c2b || "").trim().toLowerCase();
      if (path) {
        return _0x48d885.replace(/\\/g, "/");
      } else {
        return _0x48d885;
      }
    };
    const _0x1d2137 = _0x3356a7(project.projectName);
    const _0x3098a5 = [["recentId", _0x3356a7(project.recentId)], ["displayPath", _0x3356a7(project.displayPath, {
      path: true
    })], ["filename", _0x3356a7(project.filename, {
      path: true
    })], ["projectId", _0x3356a7(project.projectId)]].filter(([, _0x2f5417]) => _0x2f5417);
    for (const [_0x2059f7, _0xb36cc0] of _0x3098a5) {
      const _0x5e58eb = [];
      for (const _0x5c8f7e of this._canvases) {
        const _0x1d8dc4 = this._projectContextByCanvasId.get(_0x5c8f7e?.id);
        if (!_0x1d8dc4) {
          continue;
        }
        const _0x5302f4 = _0x3356a7(_0x1d8dc4[_0x2059f7], {
          path: _0x2059f7 === "displayPath" || _0x2059f7 === "filename"
        });
        if (_0x5302f4 === _0xb36cc0) {
          _0x5e58eb.push({
            canvas: _0x5c8f7e,
            context: _0x1d8dc4
          });
        }
      }
      if (_0x5e58eb.length === 0) {
        continue;
      }
      if (_0x1d2137) {
        const _0xd800b9 = _0x5e58eb.find(({
          canvas: _0x51620f
        }) => _0x3356a7(_0x51620f?.name) === _0x1d2137) || _0x5e58eb.find(({
          context: _0xc3939c
        }) => _0x3356a7(_0xc3939c?.projectName) === _0x1d2137);
        if (_0xd800b9) {
          return _0xd800b9.canvas.id;
        }
      }
      return _0x5e58eb[0].canvas.id;
    }
    if (_0x1d2137) {
      const _0x151295 = this._canvases.filter(_0x5e7628 => _0x3356a7(_0x5e7628?.name) === _0x1d2137);
      if (_0x151295.length === 1) {
        return _0x151295[0].id;
      }
    }
    return "";
  },
  _getTabsRenderSignature() {
    return buildTabsRenderSignature(this._canvases, this._activeId) + this._canvases.map(_0x46eb7d => this._projectBadges.get(_0x46eb7d.id) || "").join(":");
  },
  getCanvasProjectAccess(_0xd858f2 = this._activeId) {
    const canvasProjectAccess = normalizeCanvasProjectAccess(this._canvases.find(_0x2a137d => _0x2a137d.id === _0xd858f2)?.projectAccess);
    if (canvasProjectAccess) {
      return {
        ...canvasProjectAccess,
        badge: this._projectBadges.get(_0xd858f2) || ""
      };
    } else {
      return null;
    }
  },
  setCanvasProjectAccess(_0x43a3e2, _0x51cb22) {
    const _0x484a7d = this._canvases.find(_0x54e4b8 => _0x54e4b8.id === _0x43a3e2);
    if (!_0x484a7d) {
      return;
    }
    const canvasProjectAccess = normalizeCanvasProjectAccess(_0x51cb22);
    if (canvasProjectAccess?.badge) {
      this._projectBadges.set(_0x43a3e2, canvasProjectAccess.badge);
    } else {
      this._projectBadges.delete(_0x43a3e2);
    }
    const _0x4221d2 = canvasProjectAccess ? {
      ...canvasProjectAccess,
      badge: ""
    } : null;
    if (JSON.stringify(_0x484a7d.projectAccess) !== JSON.stringify(_0x4221d2)) {
      _0x484a7d.projectAccess = _0x4221d2;
      this._markCanvasMetaDirty();
    }
    this.renderTabs();
    if (_0x43a3e2 === this._activeId) {
      this._applyActiveCanvasProjectContext();
    }
  },
  _buildCanvasStructureDigest(_0x21a39a, _0x20ece7) {
    const _0x4da48c = Array.isArray(_0x21a39a) ? _0x21a39a : _0x21a39a && typeof _0x21a39a === "object" ? Object.values(_0x21a39a) : [];
    let _0x2b201a = "" + _0x4da48c.length;
    for (const _0x2077ba of _0x4da48c) {
      if (!_0x2077ba || typeof _0x2077ba !== "object") {
        continue;
      }
      _0x2b201a += "|";
      for (const _0x1064b3 of _0x20ece7) {
        _0x2b201a += String(_0x2077ba[_0x1064b3] ?? "") + ",";
      }
    }
    return _0x2b201a;
  },
  _buildCanvasSavedSignature(_0xde241f) {
    const _0x3dcc49 = _0xde241f?.viewport && typeof _0xde241f.viewport === "object" ? _0xde241f.viewport : {
      x: 0,
      y: 0,
      zoom: 1.1
    };
    const _0x4b5883 = Number.isFinite(_0xde241f?._persistRevHint) ? Number(_0xde241f._persistRevHint) : 0;
    return createStableSignature({
      id: _0xde241f?.id ?? null,
      name: _0xde241f?.name ?? "未命名画布",
      persistRevHint: _0x4b5883,
      viewport: {
        x: Number(_0x3dcc49.x) || 0,
        y: Number(_0x3dcc49.y) || 0,
        zoom: Number(_0x3dcc49.zoom) || 1.1
      },
      nodes: this._buildCanvasStructureDigest(_0xde241f?.nodes, ["id", "type", "x", "y", "width", "height", "parentId"]),
      edges: this._buildCanvasStructureDigest(_0xde241f?.edges, ["id", "sourceId", "targetId"]),
      assets: this._buildCanvasStructureDigest(_0xde241f?.assets, ["id", "type", "localPath"]),
      storyboard3dProjects: this._buildCanvasStructureDigest(_0xde241f?.storyboard3dProjects, ["id", "name", "updatedAt"])
    });
  },
  _resetSavedCanvasSignatures({
    markClean = true
  } = {}) {
    this._savedSignatureByCanvas = new Map();
    if (!markClean) {
      return;
    }
    this._canvases.forEach(_0x1686be => {
      if (!_0x1686be?.id) {
        return;
      }
      this._savedSignatureByCanvas.set(_0x1686be.id, this._buildCanvasSavedSignature(_0x1686be));
    });
  },
  _removeTabContextMenu() {
    this._tabContextMenuSession?.close?.({
      restoreFocus: false
    });
    this._tabContextMenuSession = null;
    document.getElementById("tab-context-menu")?.remove();
  },
  _startTabRename(element_37572b) {
    if (!element_37572b) {
      return;
    }
    element_37572b.contentEditable = "true";
    element_37572b.focus();
    const range = document.createRange();
    range.selectNodeContents(element_37572b);
    const _0x4a118 = window.getSelection?.();
    if (!_0x4a118) {
      return;
    }
    _0x4a118.removeAllRanges();
    _0x4a118.addRange(range);
  },
  _commitTabRename(element_34f982, {
    deferRender = false
  } = {}) {
    if (!element_34f982) {
      return;
    }
    const _0x354b84 = element_34f982.closest(".canvas-tab");
    const id = _0x354b84?.dataset?.id;
    if (!id) {
      return;
    }
    const _0x22aef8 = this._canvases.find(_0x179493 => _0x179493.id === id);
    if (!_0x22aef8) {
      return;
    }
    const _0x5cd34e = _0x22aef8.name;
    const _0x1c3fda = String(element_34f982.textContent || "").trim();
    element_34f982.contentEditable = "false";
    this.renameCanvas(id, _0x1c3fda);
    element_34f982.textContent = this._canvases.find(_0x4bf24d => _0x4bf24d.id === id)?.name || _0x5cd34e;
    if (deferRender) {
      window.setTimeout(() => this.renderTabs(), 0);
      return;
    }
    this.renderTabs();
  },
  _bindTabContainerEvents(element_5b69da) {
    if (this._tabContainerBound || !element_5b69da) {
      return;
    }
    this._tabContainerBound = true;
    let _0x3ebe56 = "";
    let _0x446203 = 0;
    const _0x422c9f = _0x3bb213 => {
      const _0xcec7f1 = _0x3bb213.target.closest(".canvas-tab");
      if (!_0xcec7f1 || !element_5b69da.contains(_0xcec7f1)) {
        return "";
      }
      return _0xcec7f1.dataset.id || "";
    };
    const _0xfc6bf5 = event_9d406 => {
      if (event_9d406.button !== 1) {
        return false;
      }
      const _0x171cce = _0x422c9f(event_9d406);
      if (!_0x171cce) {
        return false;
      }
      event_9d406.preventDefault();
      event_9d406.stopPropagation();
      _0x3ebe56 = _0x171cce;
      _0x446203 = Date.now();
      this.deleteCanvas(_0x171cce);
      return true;
    };
    element_5b69da.addEventListener("click", event_15a0a7 => {
      const element_573a6e = event_15a0a7.target.closest(".canvas-tab");
      if (!element_573a6e || !element_5b69da.contains(element_573a6e)) {
        return;
      }
      const id = element_573a6e.dataset.id;
      if (!id) {
        return;
      }
      const _0x49ff29 = this._canvases.find(_0x18a569 => _0x18a569.id === id);
      if (!_0x49ff29) {
        return;
      }
      const _0x259118 = event_15a0a7.target.closest(".canvas-tab-close");
      if (_0x259118) {
        event_15a0a7.stopPropagation();
        this.deleteCanvas(id);
        return;
      }
      const _0x598950 = element_573a6e.querySelector(".canvas-tab-name");
      const _0x24a671 = id === this._activeId;
      if (_0x24a671) {
        if (_0x598950?.contentEditable === "true") {
          return;
        }
        this._startTabRename(_0x598950);
        return;
      }
      this.switchTo(id);
    });
    element_5b69da.addEventListener("pointerdown", _0x1756d9 => {
      _0xfc6bf5(_0x1756d9);
    });
    element_5b69da.addEventListener("auxclick", event_35baff => {
      if (event_35baff.button !== 1) {
        return;
      }
      const _0x379e6b = _0x422c9f(event_35baff);
      if (!_0x379e6b) {
        return;
      }
      event_35baff.preventDefault();
      event_35baff.stopPropagation();
      if (_0x379e6b === _0x3ebe56 && Date.now() - _0x446203 < 800) {
        return;
      }
      _0x3ebe56 = _0x379e6b;
      _0x446203 = Date.now();
      this.deleteCanvas(_0x379e6b);
    });
    element_5b69da.addEventListener("contextmenu", async event => {
      const _0xf7fe7 = event.target.closest(".canvas-tab");
      if (!_0xf7fe7 || !element_5b69da.contains(_0xf7fe7)) {
        return;
      }
      const id = _0xf7fe7.dataset.id;
      if (!id) {
        return;
      }
      const _0x21fe8e = this._canvases.find(_0x7b086c => _0x7b086c.id === id);
      if (!_0x21fe8e) {
        return;
      }
      event.preventDefault();
      event.stopPropagation();
      const _0x40143a = () => {
        this._showTabContextMenu(_0x21fe8e, {
          clientX: event.clientX,
          clientY: event.clientY
        });
      };
      if (id !== this._activeId) {
        await this.switchTo(id);
      }
      _0x40143a();
    });
    element_5b69da.addEventListener("focusout", _0x302fdf => {
      const _0x265ed6 = _0x302fdf.target.closest(".canvas-tab-name");
      if (!_0x265ed6 || !element_5b69da.contains(_0x265ed6)) {
        return;
      }
      if (_0x265ed6.contentEditable !== "true") {
        return;
      }
      this._commitTabRename(_0x265ed6, {
        deferRender: true
      });
    });
    element_5b69da.addEventListener("keydown", event => {
      const element_1c1dd2 = event.target.closest(".canvas-tab-name");
      if (!element_1c1dd2 || !element_5b69da.contains(element_1c1dd2)) {
        return;
      }
      if (element_1c1dd2.contentEditable !== "true") {
        return;
      }
      if (event.key === "Enter") {
        event.preventDefault();
        element_1c1dd2.blur();
        return;
      }
      if (event.key === "Escape") {
        event.preventDefault();
        const id = element_1c1dd2.closest(".canvas-tab")?.dataset?.id;
        const _0x517bb8 = this._canvases.find(_0x5b374d => _0x5b374d.id === id);
        if (_0x517bb8) {
          element_1c1dd2.textContent = _0x517bb8.name;
        }
        element_1c1dd2.blur();
      }
    });
    element_5b69da.addEventListener("scroll", () => this._updateTabScrollHints(element_5b69da), {
      passive: true
    });
    element_5b69da.addEventListener("wheel", event_555a0e => {
      event_555a0e.stopPropagation?.();
      if (scrollCanvasTabsWithWheel(element_5b69da, event_555a0e)) {
        this._updateTabScrollHints(element_5b69da);
      }
    }, {
      passive: false
    });
    const ResizeObserver = globalThis.ResizeObserver;
    if (typeof ResizeObserver === "function") {
      this._tabOverflowResizeObserver?.disconnect?.();
      this._tabOverflowResizeObserver = new ResizeObserver(() => {
        this._updateTabScrollHints(element_5b69da);
      });
      this._tabOverflowResizeObserver.observe(element_5b69da);
      const _0xbcdc73 = this._getTabScrollShell(element_5b69da);
      if (_0xbcdc73 && _0xbcdc73 !== element_5b69da) {
        this._tabOverflowResizeObserver.observe(_0xbcdc73);
      }
    }
    this._updateTabScrollHints(element_5b69da);
  },
  _getTabScrollShell(_0x43ce18) {
    return _0x43ce18?.closest?.(".canvas-tabs-wrap") || globalThis.document?.getElementById?.("canvasTabsWrap") || null;
  },
  _updateTabScrollHints(_0x562dc2) {
    const element_4f51d5 = this._getTabScrollShell(_0x562dc2);
    if (!element_4f51d5?.classList) {
      return;
    }
    const {
      maxScrollLeft: maxScrollLeft,
      scrollLeft: scrollLeft
    } = getCanvasTabScrollMetrics(_0x562dc2);
    const _0x5d05be = maxScrollLeft > 1;
    element_4f51d5.classList.toggle("has-overflow", _0x5d05be);
    element_4f51d5.classList.toggle("has-left-fade", _0x5d05be && scrollLeft > 1);
    element_4f51d5.classList.toggle("has-right-fade", _0x5d05be && scrollLeft < maxScrollLeft - 1);
  },
  _revealActiveTab(_0x3b3d7b) {
    const _0xa1902a = _0x3b3d7b?.querySelector?.(".canvas-tab.active");
    _0xa1902a?.scrollIntoView?.({
      behavior: "auto",
      block: "nearest",
      inline: "nearest"
    });
  },
  _showTabContextMenu(_0x137235, {
    clientX = 0,
    clientY = 0
  } = {}) {
    if (!_0x137235) {
      return;
    }
    this._removeTabContextMenu();
    const _0x3bcabf = [{
      label: canvasTabsText("contextMenu.save"),
      icon: "save",
      shortcutActionId: "save",
      action: () => {
        window._v2SaveProject?.(_0x137235.name, {
          canvasId: _0x137235.id
        });
      }
    }, {
      label: canvasTabsText("contextMenu.saveAs"),
      icon: "save-as",
      shortcutActionId: "context-canvas-tab-save-as",
      action: async () => {
        try {
          assertCanvasProjectSaveAllowed({
            canvases: [_0x137235]
          }, this);
        } catch (error_506075) {
          window.showToast?.(error_506075.message, "warn");
          return;
        }
        if (desktopBridge.project.isAvailable() && typeof window._v2SaveProjectAsLocal === "function") {
          window._v2SaveProjectAsLocal({
            canvasId: _0x137235.id
          });
          return;
        }
        const multiDataSnapshot = this.getMultiDataSnapshot({
          sanitizeForPersistence: true
        }) || {};
        const _0x6054a7 = Array.isArray(multiDataSnapshot.canvases) ? multiDataSnapshot.canvases : [];
        const _0x34fa26 = _0x6054a7.find(_0x4f93d8 => String(_0x4f93d8?.id || "") === String(_0x137235.id || "")) || _0x137235;
        const _0x412fd1 = {
          ...multiDataSnapshot,
          canvases: _0x34fa26 ? [_0x34fa26] : [],
          activeCanvasId: _0x34fa26?.id || _0x137235.id || null
        };
        const _0x458369 = _0x137235.name + ".aicanvas";
        const _0x4233d4 = await saveTextDownload({
          filename: _0x458369,
          content: JSON.stringify(_0x412fd1, null, 2),
          mimeType: "application/json",
          filterName: "EZ Canvas Project"
        });
        if (_0x4233d4?.canceled) {
          return;
        }
        window.showToast?.(canvasTabsText("downloadedWorkflow", {
          filename: _0x458369
        }));
      }
    }];
    if (typeof window._v2ExportCurrentProjectPackage === "function") {
      _0x3bcabf.push({
        label: canvasTabsText("contextMenu.collectProject"),
        icon: "package-export",
        shortcutActionId: "context-canvas-tab-collect-project",
        action: () => {
          window._v2ExportCurrentProjectPackage({
            canvasId: _0x137235.id,
            projectName: _0x137235.name
          });
        }
      });
    }
    _0x3bcabf.push("sep", {
      label: canvasTabsText("contextMenu.delete"),
      icon: "delete",
      danger: true,
      shortcutActionId: "context-canvas-tab-delete",
      action: () => void this.deleteCanvas(_0x137235.id)
    });
    this._tabContextMenuSession = showContextMenu(clientX, clientY, _0x3bcabf, {
      className: "v2-canvas-ctx-menu canvas-tab-context-menu",
      ensureItemIcons: true,
      restoreTarget: document.querySelector?.(".canvas-tab[data-id=\"" + (globalThis.CSS?.escape?.(String(_0x137235.id)) || String(_0x137235.id)) + "\"]"),
      onClose: () => {
        this._tabContextMenuSession = null;
      }
    });
    this._tabContextMenuSession.menu.id = "tab-context-menu";
  },
  _clearCanvasSurface() {
    clearRendererCache();
    const elementById = document.getElementById("v2-canvas");
    if (!elementById) {
      return;
    }
    Array.from(elementById.children).forEach(element_4b1cae => {
      if (element_4b1cae.classList.contains("v2-node")) {
        element_4b1cae.remove();
      }
    });
  },
  _buildCanvasRecord(_0x4d4ec3 = {}, _0x474536 = {}) {
    const emptyCanvasSnapshot = createEmptyCanvasSnapshot();
    const _persistRevHint = Number.isFinite(_0x4d4ec3?._persistRevHint) ? _0x4d4ec3._persistRevHint : Number.isFinite(_0x474536?._persistRevHint) ? _0x474536._persistRevHint : emptyCanvasSnapshot._persistRevHint;
    const _contentPersistRevHint = Number.isFinite(_0x4d4ec3?._contentPersistRevHint) ? _0x4d4ec3._contentPersistRevHint : Number.isFinite(_0x474536?._contentPersistRevHint) ? _0x474536._contentPersistRevHint : emptyCanvasSnapshot._contentPersistRevHint;
    return {
      ..._0x4d4ec3,
      ...(_0x4d4ec3.projectAccess ? {
        projectAccess: {
          ...normalizeCanvasProjectAccess(_0x4d4ec3.projectAccess),
          badge: ""
        }
      } : {}),
      nodes: Array.isArray(_0x474536?.nodes) ? _0x474536.nodes : _0x474536?.nodes && typeof _0x474536.nodes === "object" ? _0x474536.nodes : emptyCanvasSnapshot.nodes,
      edges: Array.isArray(_0x474536?.edges) ? _0x474536.edges : _0x474536?.edges && typeof _0x474536.edges === "object" ? _0x474536.edges : emptyCanvasSnapshot.edges,
      viewport: _0x474536?.viewport && typeof _0x474536.viewport === "object" ? {
        ..._0x474536.viewport
      } : {
        ...emptyCanvasSnapshot.viewport
      },
      assets: Array.isArray(_0x474536?.assets) ? _0x474536.assets : emptyCanvasSnapshot.assets,
      storyboard3dProjects: Array.isArray(_0x474536?.storyboard3dProjects) ? _0x474536.storyboard3dProjects : emptyCanvasSnapshot.storyboard3dProjects,
      visualSnapshot: normalizeCanvasVisualSnapshot(_0x474536?.visualSnapshot) || normalizeCanvasVisualSnapshot(_0x4d4ec3?.visualSnapshot) || null,
      _persistRevHint: _persistRevHint,
      _contentPersistRevHint: _contentPersistRevHint
    };
  },
  _clearVisualSnapshotBackfillTimers() {
    for (const _0x13bbb4 of this._visualSnapshotBackfillTimers || []) {
      clearTimeout(_0x13bbb4);
    }
    this._visualSnapshotBackfillTimers = [];
    this._clearVisualSnapshotIdleRetryTimer();
  },
  _clearVisualSnapshotIdleRetryTimer() {
    if (this._visualSnapshotIdleRetryTimer !== null) {
      clearTimeout(this._visualSnapshotIdleRetryTimer);
    }
    this._visualSnapshotIdleRetryTimer = null;
    this._visualSnapshotIdleRetryCanvasId = null;
  },
  _getVisualSnapshotNow() {
    return Date.now();
  },
  _holdVisualSnapshotCaptureAfterInteraction() {
    this._visualSnapshotSettleUntil = Math.max(Number(this._visualSnapshotSettleUntil) || 0, this._getVisualSnapshotNow() + VISUAL_SNAPSHOT_INTERACTION_SETTLE_MS);
  },
  _invalidateVisualSnapshotBackfillCapture() {
    this._visualSnapshotBackfillGeneration = (Number(this._visualSnapshotBackfillGeneration) || 0) + 1;
    return this._visualSnapshotBackfillGeneration;
  },
  _deferVisualSnapshotBackfillAfterInteraction() {
    this._holdVisualSnapshotCaptureAfterInteraction();
    this._invalidateVisualSnapshotBackfillCapture();
    this._clearVisualSnapshotBackfillTimers();
    if (this._activeId) {
      this._scheduleVisualSnapshotIdleRetry(this._activeId);
    }
  },
  _bindVisualSnapshotInteractionGuard() {
    const element_3d590d = typeof document !== "undefined" ? document : null;
    if (!element_3d590d || typeof element_3d590d.addEventListener !== "function") {
      return;
    }
    if (this._visualSnapshotInteractionGuardDocument === element_3d590d) {
      return;
    }
    const _visualSnapshotInteractionGuardDocument = this._visualSnapshotInteractionGuardDocument;
    const _visualSnapshotInteractionGuardHandlers = this._visualSnapshotInteractionGuardHandlers;
    if (_visualSnapshotInteractionGuardDocument && _visualSnapshotInteractionGuardHandlers) {
      _visualSnapshotInteractionGuardDocument.removeEventListener?.("pointerdown", _visualSnapshotInteractionGuardHandlers.pointerdown, true);
      _visualSnapshotInteractionGuardDocument.removeEventListener?.("pointerup", _visualSnapshotInteractionGuardHandlers.pointerup, true);
      _visualSnapshotInteractionGuardDocument.removeEventListener?.("pointercancel", _visualSnapshotInteractionGuardHandlers.pointercancel, true);
      _visualSnapshotInteractionGuardDocument.removeEventListener?.("wheel", _visualSnapshotInteractionGuardHandlers.wheel, true);
    }
    this._visualSnapshotActivePointers = new Set();
    const _0xc56ae8 = event_1fb86f => Number.isFinite(event_1fb86f?.pointerId) ? event_1fb86f.pointerId : "primary";
    const _0x39fd08 = {
      pointerdown: _0x14489a => {
        this._visualSnapshotActivePointers.add(_0xc56ae8(_0x14489a));
        this._deferVisualSnapshotBackfillAfterInteraction();
      },
      pointerup: _0x2e8d27 => {
        this._visualSnapshotActivePointers.delete(_0xc56ae8(_0x2e8d27));
        this._deferVisualSnapshotBackfillAfterInteraction();
      },
      pointercancel: _0x4bb483 => {
        this._visualSnapshotActivePointers.delete(_0xc56ae8(_0x4bb483));
        this._deferVisualSnapshotBackfillAfterInteraction();
      },
      wheel: () => {
        this._deferVisualSnapshotBackfillAfterInteraction();
      }
    };
    element_3d590d.addEventListener("pointerdown", _0x39fd08.pointerdown, true);
    element_3d590d.addEventListener("pointerup", _0x39fd08.pointerup, true);
    element_3d590d.addEventListener("pointercancel", _0x39fd08.pointercancel, true);
    element_3d590d.addEventListener("wheel", _0x39fd08.wheel, {
      capture: true,
      passive: true
    });
    this._visualSnapshotInteractionGuardDocument = element_3d590d;
    this._visualSnapshotInteractionGuardHandlers = _0x39fd08;
  },
  _getActiveCanvasNodeCount() {
    const _0x4ec14a = this._canvases.find(_0x1b4e4b => _0x1b4e4b.id === this._activeId);
    const _0x348492 = countCanvasNodes(_0x4ec14a?.nodes);
    if (_0x348492 > 0) {
      return _0x348492;
    }
    return countCanvasNodes(AppStoreDefault.getStateRaw?.()?.nodes);
  },
  _resolveVisualSnapshotBackfillDelays() {
    if (this._getActiveCanvasNodeCount() >= DENSE_VISUAL_SNAPSHOT_NODE_COUNT) {
      return DENSE_VISUAL_SNAPSHOT_BACKFILL_DELAYS_MS;
    } else {
      return VISUAL_SNAPSHOT_BACKFILL_DELAYS_MS;
    }
  },
  _isViewportBusyForVisualSnapshot() {
    const _0x56e2da = typeof document !== "undefined" ? document : null;
    const classList = _0x56e2da?.body?.classList;
    const classList2 = _0x56e2da?.documentElement?.classList;
    return Boolean(classList?.contains?.("is-panning") || classList?.contains?.("is-zooming") || classList?.contains?.("is-viewport-animating") || classList?.contains?.("is-dragging") || classList2?.contains?.("is-connecting-mode"));
  },
  _isVisualSnapshotInteractionBusy() {
    if (this._isViewportBusyForVisualSnapshot()) {
      this._holdVisualSnapshotCaptureAfterInteraction();
      return true;
    }
    if ((this._visualSnapshotActivePointers?.size || 0) > 0) {
      return true;
    }
    return this._getVisualSnapshotNow() < (Number(this._visualSnapshotSettleUntil) || 0);
  },
  _hasPendingVideoLoadForVisualSnapshot() {
    const _0x27ad34 = typeof document !== "undefined" ? document : null;
    const element_3aae48 = _0x27ad34?.getElementById?.("v2-canvas");
    if (!element_3aae48?.querySelectorAll) {
      return false;
    }
    return Array.from(element_3aae48.querySelectorAll("video")).some(_0x3f0de2 => {
      if (_0x3f0de2?.isConnected === false || _0x3f0de2?.error) {
        return false;
      }
      const _0x65ee = String(_0x3f0de2?.currentSrc || _0x3f0de2?.getAttribute?.("src") || _0x3f0de2?.src || "").trim();
      return !!_0x65ee && Number(_0x3f0de2?.readyState || 0) < 2;
    });
  },
  _shouldDeferVisualSnapshotBackfill() {
    if (this._isVisualSnapshotInteractionBusy()) {
      return true;
    }
    if (this._getActiveCanvasNodeCount() < DENSE_VISUAL_SNAPSHOT_NODE_COUNT) {
      return false;
    }
    if (this._hasPendingVideoLoadForVisualSnapshot()) {
      return true;
    }
    const canvasMediaSchedulerStats = getCanvasMediaSchedulerStats();
    return Number(canvasMediaSchedulerStats.imagePreloadActive || 0) > 0 || Number(canvasMediaSchedulerStats.imagePreloadQueued || 0) > 0;
  },
  _isVisualSnapshotWorthReplacing(_0x495c63, _0x4933b0, {
    force = false
  } = {}) {
    if (!_0x4933b0) {
      return false;
    }
    if (!_0x495c63) {
      return true;
    }
    const _0x43076b = Math.max(0, Number(_0x495c63.readyMediaNodeCount ?? _0x495c63.mediaNodeCount) || 0);
    const _0x1f0117 = Math.max(0, Number(_0x4933b0.readyMediaNodeCount ?? _0x4933b0.mediaNodeCount) || 0);
    if (_0x1f0117 > _0x43076b) {
      return true;
    }
    if (_0x1f0117 < _0x43076b) {
      return false;
    }
    const _0x48aa15 = Math.max(0, Number(_0x495c63.visibleNodeCount) || 0);
    const _0x5f081d = Math.max(0, Number(_0x4933b0.visibleNodeCount) || 0);
    if (_0x5f081d > _0x48aa15) {
      return true;
    }
    return force && _0x5f081d >= _0x48aa15;
  },
  _captureActiveVisualSnapshot({
    force = false,
    persistIfChanged = false
  } = {}) {
    if (!this._activeId) {
      return null;
    }
    if (this._isVisualSnapshotInteractionBusy()) {
      this._scheduleVisualSnapshotIdleRetry(this._activeId);
      return null;
    }
    const index = this._canvases.findIndex(_0x312b4b => _0x312b4b.id === this._activeId);
    if (index === -1) {
      return null;
    }
    if (typeof document === "undefined") {
      return null;
    }
    const elementById = document.getElementById("v2-canvas");
    if (!elementById) {
      return null;
    }
    const _0x2d3094 = AppStoreDefault.getStateRaw?.() || {};
    const _0x2ab636 = captureCanvasVisualSnapshot({
      canvasEl: elementById,
      containerEl: elementById.parentElement || document.getElementById("v2-container"),
      nodes: _0x2d3094.nodes,
      edges: _0x2d3094.edges,
      viewport: _0x2d3094.viewport,
      force: force
    });
    if (!_0x2ab636) {
      return null;
    }
    const visualSnapshot = this._canvases[index]?.visualSnapshot || null;
    if (!this._isVisualSnapshotWorthReplacing(visualSnapshot, _0x2ab636, {
      force: force
    })) {
      return null;
    }
    this._canvases[index] = {
      ...this._canvases[index],
      visualSnapshot: _0x2ab636
    };
    if (persistIfChanged) {
      this._scheduleWorkspaceMetaCacheSave();
    }
    return _0x2ab636;
  },
  _getActiveVisualSnapshotCaptureInput({
    force = false
  } = {}) {
    if (!this._activeId) {
      return null;
    }
    const index = this._canvases.findIndex(_0xd1d50e => _0xd1d50e.id === this._activeId);
    if (index === -1) {
      return null;
    }
    if (typeof document === "undefined") {
      return null;
    }
    const elementById = document.getElementById("v2-canvas");
    if (!elementById) {
      return null;
    }
    const _0x597d22 = AppStoreDefault.getStateRaw?.() || {};
    return {
      idx: index,
      canvasId: this._activeId,
      canvasEl: elementById,
      containerEl: elementById.parentElement || document.getElementById("v2-container"),
      nodes: _0x597d22.nodes,
      edges: _0x597d22.edges,
      viewport: _0x597d22.viewport,
      force: force
    };
  },
  async _captureActiveVisualSnapshotAsync({
    force = false,
    persistIfChanged = false
  } = {}) {
    const _0x4c439d = Number(this._visualSnapshotBackfillGeneration) || 0;
    const _0x13baa7 = this._getActiveVisualSnapshotCaptureInput({
      force: force
    });
    if (!_0x13baa7) {
      return null;
    }
    if (this._isVisualSnapshotInteractionBusy()) {
      this._scheduleVisualSnapshotIdleRetry(_0x13baa7.canvasId);
      return null;
    }
    let _0x4aad63 = await captureCanvasVisualSnapshotFromElectron(_0x13baa7);
    if (this._activeId !== _0x13baa7.canvasId || _0x4c439d !== (Number(this._visualSnapshotBackfillGeneration) || 0) || this._isVisualSnapshotInteractionBusy()) {
      if (this._activeId === _0x13baa7.canvasId) {
        this._scheduleVisualSnapshotIdleRetry(_0x13baa7.canvasId);
      }
      return null;
    }
    if (!_0x4aad63) {
      if (isChromeShellRuntime() && countCanvasNodes(_0x13baa7.nodes) >= DENSE_VISUAL_SNAPSHOT_NODE_COUNT) {
        return null;
      }
      _0x4aad63 = captureCanvasVisualSnapshot(_0x13baa7);
    }
    if (!_0x4aad63) {
      return null;
    }
    if (this._activeId !== _0x13baa7.canvasId || _0x4c439d !== (Number(this._visualSnapshotBackfillGeneration) || 0) || this._isVisualSnapshotInteractionBusy()) {
      if (this._activeId === _0x13baa7.canvasId) {
        this._scheduleVisualSnapshotIdleRetry(_0x13baa7.canvasId);
      }
      return null;
    }
    const index = this._canvases.findIndex(_0x27fa52 => _0x27fa52.id === _0x13baa7.canvasId);
    if (index === -1) {
      return null;
    }
    const visualSnapshot = this._canvases[index]?.visualSnapshot || null;
    if (!this._isVisualSnapshotWorthReplacing(visualSnapshot, _0x4aad63, {
      force: force
    })) {
      return null;
    }
    this._canvases[index] = {
      ...this._canvases[index],
      visualSnapshot: _0x4aad63
    };
    if (persistIfChanged) {
      this._scheduleWorkspaceMetaCacheSave();
    }
    return _0x4aad63;
  },
  _showCanvasVisualSnapshot(_0x452b2c) {
    hideCanvasVisualSnapshotOverlay();
    this._scheduleCanvasVisibleMediaWarmup(_0x452b2c, {
      delayMs: CANVAS_MEDIA_WARMUP_OPEN_DELAY_MS,
      maxJobs: CANVAS_MEDIA_WARMUP_SNAPSHOT_MAX_JOBS
    });
    return false;
  },
  _warmupCanvasVisibleMedia(_0x5d6b7d, {
    maxJobs: _0x3a496f
  } = {}) {
    if (typeof document === "undefined" || !_0x5d6b7d) {
      return null;
    }
    if (typeof document.getElementById !== "function") {
      return null;
    }
    const elementById = document.getElementById("v2-canvas");
    const parentElement = elementById?.parentElement || document.getElementById("v2-container");
    return warmupCanvasVisibleMedia({
      canvas: _0x5d6b7d,
      containerEl: parentElement,
      maxJobs: _0x3a496f
    });
  },
  _clearCanvasVisibleMediaWarmupTimer() {
    if (this._mediaWarmupTimer !== null) {
      clearTimeout(this._mediaWarmupTimer);
      this._mediaWarmupTimer = null;
    }
  },
  _scheduleCanvasVisibleMediaWarmup(_0x4fe8dd, {
    delayMs = CANVAS_MEDIA_WARMUP_OPEN_DELAY_MS,
    maxJobs = CANVAS_MEDIA_WARMUP_OPEN_MAX_JOBS
  } = {}) {
    this._clearCanvasVisibleMediaWarmupTimer();
    if (!_0x4fe8dd) {
      return null;
    }
    const id = _0x4fe8dd.id || null;
    const _0x42064a = setTimeout(() => {
      this._mediaWarmupTimer = null;
      if (id && this._activeId !== id) {
        return;
      }
      this._warmupCanvasVisibleMedia(_0x4fe8dd, {
        maxJobs: maxJobs
      });
    }, Math.max(0, Number(delayMs) || 0));
    _0x42064a?.unref?.();
    this._mediaWarmupTimer = _0x42064a;
    return _0x42064a;
  },
  _scheduleVisualSnapshotBackfill() {
    this._clearVisualSnapshotBackfillTimers();
    if (!this._activeId) {
      return;
    }
    this._invalidateVisualSnapshotBackfillCapture();
    this._bindVisualSnapshotInteractionGuard();
    const _activeId = this._activeId;
    this._visualSnapshotBackfillTimers = this._resolveVisualSnapshotBackfillDelays().map(_0x462aaf => this._scheduleVisualSnapshotBackfillTimer(_activeId, _0x462aaf));
  },
  _scheduleVisualSnapshotIdleRetry(_0x5dd572, _0x37270d = VISUAL_SNAPSHOT_BACKFILL_RETRY_MS) {
    if (this._visualSnapshotIdleRetryTimer !== null && this._visualSnapshotIdleRetryCanvasId === _0x5dd572) {
      return this._visualSnapshotIdleRetryTimer;
    }
    this._clearVisualSnapshotIdleRetryTimer();
    const _0x1d8a41 = setTimeout(() => {
      if (this._visualSnapshotIdleRetryTimer !== _0x1d8a41) {
        return;
      }
      this._visualSnapshotIdleRetryTimer = null;
      this._visualSnapshotIdleRetryCanvasId = null;
      if (this._activeId !== _0x5dd572) {
        return;
      }
      if (this._shouldDeferVisualSnapshotBackfill()) {
        this._scheduleVisualSnapshotIdleRetry(_0x5dd572);
        return;
      }
      this._requestVisualSnapshotBackfillCapture(_0x5dd572);
    }, Math.max(0, Number(_0x37270d) || 0));
    _0x1d8a41?.unref?.();
    this._visualSnapshotIdleRetryTimer = _0x1d8a41;
    this._visualSnapshotIdleRetryCanvasId = _0x5dd572;
    return _0x1d8a41;
  },
  _requestVisualSnapshotBackfillCapture(_0x52566c) {
    if (this._activeId !== _0x52566c) {
      return Promise.resolve(null);
    }
    if (this._shouldDeferVisualSnapshotBackfill()) {
      this._scheduleVisualSnapshotIdleRetry(_0x52566c);
      return Promise.resolve(null);
    }
    if (this._visualSnapshotBackfillCapturePromise) {
      return this._visualSnapshotBackfillCapturePromise;
    }
    const _0x2f2ab9 = this._captureActiveVisualSnapshotAsync({
      force: false,
      persistIfChanged: true
    });
    const _0x2de6a1 = Promise.resolve(_0x2f2ab9).finally(() => {
      if (this._visualSnapshotBackfillCapturePromise === _0x2de6a1) {
        this._visualSnapshotBackfillCapturePromise = null;
      }
    });
    this._visualSnapshotBackfillCapturePromise = _0x2de6a1;
    return _0x2de6a1;
  },
  _scheduleVisualSnapshotBackfillTimer(_0x15db3a, _0x3094fe) {
    const _0x2eb5d4 = setTimeout(() => {
      this._visualSnapshotBackfillTimers = (this._visualSnapshotBackfillTimers || []).filter(_0x19c9de => _0x19c9de !== _0x2eb5d4);
      if (this._activeId !== _0x15db3a) {
        return;
      }
      if (this._shouldDeferVisualSnapshotBackfill()) {
        this._scheduleVisualSnapshotIdleRetry(_0x15db3a);
        return;
      }
      this._clearVisualSnapshotIdleRetryTimer();
      this._requestVisualSnapshotBackfillCapture(_0x15db3a);
    }, Math.max(0, Number(_0x3094fe) || 0));
    _0x2eb5d4?.unref?.();
    return _0x2eb5d4;
  },
  _hydrateCanvasSnapshot(_0x3b6882, {
    preserveLiveGeneration = false
  } = {}) {
    markPerf("hydrateTrustedSnapshot:start");
    AppStoreDefault.hydrateTrustedSnapshot(_0x3b6882, {
      preserveLiveGeneration: preserveLiveGeneration
    });
    markPerf("hydrateTrustedSnapshot:end");
    measurePerf("hydrateTrustedSnapshot", "hydrateTrustedSnapshot:start", "hydrateTrustedSnapshot:end");
    this._rememberCanvasPersistRev();
  },
  hydrateActiveCanvasSnapshot(_0x242e94) {
    if (!this._activeId) {
      return;
    }
    const index = this._canvases.findIndex(_0x41cd95 => _0x41cd95.id === this._activeId);
    if (index === -1) {
      return;
    }
    this._canvases[index] = this._buildCanvasRecord(this._canvases[index], _0x242e94);
    this._scheduleCanvasVisibleMediaWarmup(this._canvases[index]);
    this._clearCanvasSurface();
    this._hydrateCanvasSnapshot(this._canvases[index]);
    this._scheduleVisualSnapshotBackfill();
  },
  init(_0x1d31ae, {
    markClean = true
  } = {}) {
    this._projectBadges = new Map();
    this._bindVisualSnapshotInteractionGuard();
    this._invalidateVisualSnapshotBackfillCapture();
    this._backgroundTaskStores = new Map();
    this._canvases = Array.isArray(_0x1d31ae.canvases) ? _0x1d31ae.canvases.map(_0x24341e => this._buildCanvasRecord(_0x24341e, _0x24341e)) : [];
    const map = new Map((Array.isArray(_0x1d31ae?.projectContexts) ? _0x1d31ae.projectContexts : []).filter(_0x282f4d => _0x282f4d?.canvasId).map(_0x3ca670 => [String(_0x3ca670.canvasId), _0x3ca670]));
    this._projectContextByCanvasId = new Map();
    this._lastPersistRevByCanvas = new Map();
    this._lastContentPersistRevByCanvas = new Map();
    this._savedSignatureByCanvas = new Map();
    this._lastTabsRenderSignature = "";
    if (this._canvases.length === 0) {
      const _0x3a6739 = "canvas_default_" + Date.now();
      this._canvases.push({
        id: _0x3a6739,
        name: canvasTabsText("defaultCanvasName"),
        ...createEmptyCanvasSnapshot()
      });
      this._activeId = _0x3a6739;
      this._projectContextByCanvasId.set(_0x3a6739, normalizeCanvasProjectContext({
        projectName: this._canvases[0].name,
        isTemporary: true
      }, {
        canvasId: _0x3a6739,
        projectName: this._canvases[0].name
      }));
      this._hydrateCanvasSnapshot(this._canvases[0]);
    } else {
      const _0x1ccb8d = this._canvases.find(_0xb4181 => _0xb4181?.id === _0x1d31ae.activeCanvasId) || this._canvases[0];
      this._activeId = _0x1ccb8d?.id ?? null;
      const _0x11fd85 = captureCurrentProjectContext(_0x1ccb8d);
      this._canvases.forEach(_0x4dc74a => {
        const _0x186246 = map.get(String(_0x4dc74a?.id));
        const _0x4c0e27 = _0x4dc74a.id === this._activeId ? _0x11fd85 : {
          projectId: _0x4dc74a.name || _0x4dc74a.id,
          projectName: _0x4dc74a.name,
          isTemporary: true,
          workspaceProjectScoped: true
        };
        this._projectContextByCanvasId.set(_0x4dc74a.id, normalizeCanvasProjectContext(_0x186246 || _0x4c0e27, {
          canvasId: _0x4dc74a.id,
          projectName: _0x4dc74a.name
        }));
      });
      if (_0x1ccb8d) {
        this._showCanvasVisualSnapshot(_0x1ccb8d);
        this._hydrateCanvasSnapshot(_0x1ccb8d);
        this._scheduleVisualSnapshotBackfill();
      }
    }
    resetHistory();
    this._resetSavedCanvasSignatures({
      markClean: markClean
    });
    this.renderTabs();
    startVideoThumbBackfill();
    this._applyActiveCanvasProjectContext();
    this._notifyActiveCanvasChanged("init");
    this._notifyDirtyStateChanged();
  },
  replaceWorkspace(_0xa110b8, {
    markClean = true
  } = {}) {
    this._flushCurrentCanvas();
    this._clearVisualSnapshotBackfillTimers();
    this._clearCanvasVisibleMediaWarmupTimer();
    this._clearCanvasSurface();
    this.init(_0xa110b8, {
      markClean: markClean
    });
    this._scheduleWorkspaceCacheSave();
    return true;
  },
  _flushCurrentCanvas() {
    if (!this._activeId) {
      return;
    }
    const index = this._canvases.findIndex(_0x2c810e => _0x2c810e.id === this._activeId);
    if (index === -1) {
      return;
    }
    flushAllPendingPromptHtmlCommits();
    const _0x8cf9f2 = this._getStorePersistRev();
    if (this._lastPersistRevByCanvas.get(this._activeId) === _0x8cf9f2) {
      return;
    }
    const _0x1ff3de = this._getStoreContentPersistRev();
    if (this._lastContentPersistRevByCanvas.get(this._activeId) === _0x1ff3de) {
      const viewport = AppStoreDefault.getStateRaw()?.viewport || {};
      this._canvases[index] = {
        ...this._canvases[index],
        viewport: {
          x: Number(viewport.x) || 0,
          y: Number(viewport.y) || 0,
          zoom: Number(viewport.zoom) || 1.1
        },
        _persistRevHint: _0x8cf9f2,
        _contentPersistRevHint: _0x1ff3de
      };
      this._lastPersistRevByCanvas.set(this._activeId, _0x8cf9f2);
      return;
    }
    const _0x5bfce6 = markRecoveringGenerationSnapshot(AppStoreDefault.serialize());
    const _0x4369fa = this._buildCanvasRecord(this._canvases[index], _0x5bfce6);
    _0x4369fa._persistRevHint = _0x8cf9f2;
    _0x4369fa._contentPersistRevHint = _0x1ff3de;
    this._canvases[index] = _0x4369fa;
    this._lastPersistRevByCanvas.set(this._activeId, _0x8cf9f2);
    this._lastContentPersistRevByCanvas.set(this._activeId, _0x1ff3de);
  },
  async switchTo(_0x488be3) {
    if (_0x488be3 === this._activeId) {
      return;
    }
    if (!this._canvases.some(_0x2080d5 => _0x2080d5.id === _0x488be3)) {
      return;
    }
    return this._runTaskSafeCanvasTransition(() => {
      let _0x3db134 = this._canvases.find(_0x284c17 => _0x284c17.id === _0x488be3);
      if (!_0x3db134 || _0x488be3 === this._activeId) {
        return false;
      }
      this._flushCurrentCanvas();
      const _0x5186ec = this._handoffActiveCanvasTasks(this._activeId);
      if (_0x5186ec?.ok === false) {
        this._showTaskTransitionBlocked(_0x5186ec);
        return false;
      }
      const _0x3a3313 = this._backgroundTaskStores.get(_0x488be3);
      if (_0x3a3313) {
        this._syncBackgroundTaskCanvas(_0x488be3, _0x3a3313, {
          persist: false
        });
        _0x3db134 = this._canvases.find(_0x3c17b2 => _0x3c17b2.id === _0x488be3);
      }
      this._showCanvasVisualSnapshot(_0x3db134);
      this._clearCanvasSurface();
      this._activeId = _0x488be3;
      this._hydrateCanvasSnapshot(_0x3db134, {
        preserveLiveGeneration: canvasHasLiveGeneration(_0x3db134)
      });
      this._restoreActiveCanvasTasks(_0x488be3);
      this._scheduleVisualSnapshotBackfill();
      resetHistory();
      this.renderTabs();
      startVideoThumbBackfill();
      this._applyActiveCanvasProjectContext();
      this._notifyActiveCanvasChanged("switch");
      this._markCanvasMetaDirty();
      this._notifyDirtyStateChanged();
      return true;
    });
  },
  async addCanvas() {
    return this._runTaskSafeCanvasTransition(() => {
      this._flushCurrentCanvas();
      const _0x10f179 = this._handoffActiveCanvasTasks(this._activeId);
      if (_0x10f179?.ok === false) {
        this._showTaskTransitionBlocked(_0x10f179);
        return false;
      }
      this._clearCanvasSurface();
      const _0x43b27e = "canvas_" + Date.now();
      const _0x567292 = canvasTabsText("newCanvasName", {
        index: this._canvases.length + 1
      });
      this._canvases.push({
        id: _0x43b27e,
        name: _0x567292,
        ...createEmptyCanvasSnapshot()
      });
      this._projectContextByCanvasId.set(_0x43b27e, normalizeCanvasProjectContext({
        projectName: _0x567292,
        isTemporary: true
      }, {
        canvasId: _0x43b27e,
        projectName: _0x567292
      }));
      this._activeId = _0x43b27e;
      this._hydrateCanvasSnapshot(createEmptyCanvasSnapshot());
      this._scheduleVisualSnapshotBackfill();
      resetHistory();
      this.renderTabs();
      startVideoThumbBackfill();
      this._applyActiveCanvasProjectContext();
      this._notifyActiveCanvasChanged("add");
      this._markCanvasMetaDirty();
      this._notifyDirtyStateChanged();
      return true;
    });
  },
  async _confirmDeleteDirtyCanvas(_0x912305, {
    skipDirtyConfirm = false
  } = {}) {
    if (skipDirtyConfirm || !this.isCanvasDirty(_0x912305?.id)) {
      return true;
    }
    return this._showUnsavedDeleteConfirm(_0x912305);
  },
  _showUnsavedDeleteConfirm(_0x25efd8) {
    if (typeof document === "undefined" || !document.body) {
      return Promise.resolve(false);
    }
    document.getElementById("canvas-delete-confirm-overlay")?.remove();
    return new Promise(_0x2c55b7 => {
      const element = document.createElement("div");
      element.id = "canvas-delete-confirm-overlay";
      element.className = "custom-confirm-overlay";
      const element2 = document.createElement("div");
      element2.className = "custom-confirm-box";
      const element3 = document.createElement("div");
      element3.className = "confirm-title";
      element3.textContent = canvasTabsText("deleteUnsaved.title");
      const element4 = document.createElement("div");
      element4.className = "confirm-msg";
      element4.textContent = canvasTabsText("deleteUnsaved.message", {
        name: _0x25efd8?.name || canvasTabsText("untitledCanvas")
      });
      const element5 = document.createElement("div");
      element5.className = "confirm-btns";
      const element6 = document.createElement("button");
      element6.type = "button";
      element6.className = "confirm-btn confirm-cancel";
      element6.textContent = canvasTabsText("deleteUnsaved.cancel");
      const element7 = document.createElement("button");
      element7.type = "button";
      element7.className = "confirm-btn confirm-ok";
      element7.textContent = canvasTabsText("deleteUnsaved.delete");
      element5.appendChild(element6);
      element5.appendChild(element7);
      element2.appendChild(element3);
      element2.appendChild(element4);
      element2.appendChild(element5);
      element.appendChild(element2);
      document.body.appendChild(element);
      let _0x9d1866 = false;
      const _0x97c493 = _0x482a26 => {
        if (_0x9d1866) {
          return;
        }
        _0x9d1866 = true;
        document.removeEventListener("keydown", _0x2f2a0d, true);
        element.remove();
        _0x2c55b7(_0x482a26);
      };
      const _0x2f2a0d = event => {
        if (event.key === "Escape") {
          event.preventDefault();
          _0x97c493(false);
          return;
        }
        if (event.key === "Enter" && !event.isComposing) {
          event.preventDefault();
          _0x97c493(true);
        }
      };
      element.addEventListener("click", _0x31903f => {
        if (_0x31903f.target === element) {
          _0x97c493(false);
        }
      });
      element6.addEventListener("click", () => _0x97c493(false));
      element7.addEventListener("click", () => _0x97c493(true));
      document.addEventListener("keydown", _0x2f2a0d, true);
      element6.focus?.();
    });
  },
  async deleteCanvas(_0x470a93, _0x5b766c = {}) {
    if (_0x470a93 === this._activeId && (await AppStoreDefault.getGraphMutationPolicy?.()?.beforeWorkspaceTransition?.()) === false) {
      return false;
    }
    if (this._canvases.length <= 1) {
      window.showToast(canvasTabsText("keepOneCanvas"), "warn");
      return false;
    }
    const index = this._canvases.findIndex(_0x3754ca => _0x3754ca.id === _0x470a93);
    if (index === -1) {
      return false;
    }
    if (_0x470a93 === this._activeId) {
      this._flushCurrentCanvas();
    }
    const _0x52a6b5 = this._canvases[index];
    if (canvasHasLiveGeneration(_0x52a6b5)) {
      this._showTaskTransitionBlocked({
        activeCount: 1
      }, "deleteBlockedByTasks");
      return false;
    }
    const _0x4f9645 = await this._confirmDeleteDirtyCanvas(_0x52a6b5, _0x5b766c);
    if (!_0x4f9645) {
      return false;
    }
    this._canvases.splice(index, 1);
    this._projectContextByCanvasId.delete(_0x470a93);
    this._backgroundTaskStores.delete(_0x470a93);
    this._lastPersistRevByCanvas.delete(_0x470a93);
    this._lastContentPersistRevByCanvas.delete(_0x470a93);
    this._savedSignatureByCanvas.delete(_0x470a93);
    if (this._activeId === _0x470a93) {
      const _0x30227d = this._canvases[Math.max(0, index - 1)];
      this._activeId = _0x30227d.id;
      this._showCanvasVisualSnapshot(_0x30227d);
      this._clearCanvasSurface();
      this._hydrateCanvasSnapshot(_0x30227d, {
        preserveLiveGeneration: canvasHasLiveGeneration(_0x30227d)
      });
      this._scheduleVisualSnapshotBackfill();
      resetHistory();
      this._applyActiveCanvasProjectContext();
      this._notifyActiveCanvasChanged("delete");
    }
    this.renderTabs();
    startVideoThumbBackfill();
    this._markCanvasMetaDirty();
    this._notifyDirtyStateChanged();
    return true;
  },
  renameCanvas(_0x2a88a8, _0x3532bb) {
    const _0x1b0330 = this._canvases.find(_0x18b909 => _0x18b909.id === _0x2a88a8);
    if (!_0x1b0330) {
      return;
    }
    const _0x489176 = String(_0x3532bb || "").trim();
    const _0x217ae1 = String(_0x1b0330.name || "").trim();
    if (!_0x489176 || _0x489176 === _0x217ae1) {
      return;
    }
    _0x1b0330.name = _0x489176;
    this.renderTabs();
    this._markCanvasMetaDirty();
    this._notifyDirtyStateChanged();
  },
  captureCanvasSaveCheckpoint(_0x28f9e8 = this._activeId, {
    name: _0x54ff80
  } = {}) {
    if (_0x28f9e8 === this._activeId) {
      this._flushCurrentCanvas();
    }
    const _0x49f3fd = this._canvases.find(_0x6eff8d => _0x6eff8d.id === _0x28f9e8);
    if (!_0x49f3fd) {
      return null;
    }
    return Object.freeze({
      canvasId: _0x28f9e8,
      signature: this._buildCanvasSavedSignature(_0x54ff80 === undefined ? _0x49f3fd : {
        ..._0x49f3fd,
        name: _0x54ff80
      })
    });
  },
  markCanvasClean(_0x298185 = this._activeId, {
    checkpoint: _0x1d4e0d
  } = {}) {
    if (!_0x298185) {
      return false;
    }
    if (_0x1d4e0d && _0x1d4e0d.canvasId !== _0x298185) {
      return false;
    }
    if (_0x298185 === this._activeId) {
      this._flushCurrentCanvas();
    }
    const _0x33b231 = this._canvases.find(_0x49dc24 => _0x49dc24.id === _0x298185);
    if (!_0x33b231) {
      return false;
    }
    this._savedSignatureByCanvas.set(_0x298185, _0x1d4e0d?.signature || this._buildCanvasSavedSignature(_0x33b231));
    this._notifyDirtyStateChanged();
    return true;
  },
  markAllCanvasesClean() {
    this._flushCurrentCanvas();
    this._resetSavedCanvasSignatures({
      markClean: true
    });
    this._notifyDirtyStateChanged();
    return true;
  },
  isCanvasDirty(_0x2fbef6 = this._activeId) {
    if (!_0x2fbef6) {
      return false;
    }
    if (_0x2fbef6 === this._activeId) {
      this._flushCurrentCanvas();
    }
    const _0x5ae96d = this._canvases.find(_0x1fa473 => _0x1fa473.id === _0x2fbef6);
    if (!_0x5ae96d) {
      return false;
    }
    const _0x1b169d = this._savedSignatureByCanvas.get(_0x2fbef6);
    if (!_0x1b169d) {
      return true;
    }
    return _0x1b169d !== this._buildCanvasSavedSignature(_0x5ae96d);
  },
  hasDirtyCanvases() {
    this._flushCurrentCanvas();
    return this._canvases.some(_0x4a0942 => {
      const id = _0x4a0942?.id;
      if (!id) {
        return false;
      }
      const _0x78f61b = this._savedSignatureByCanvas.get(id);
      return !_0x78f61b || _0x78f61b !== this._buildCanvasSavedSignature(_0x4a0942);
    });
  },
  getMultiDataSnapshot({
    sanitizeForPersistence = false,
    captureVisualSnapshot = true,
    includeProjectContexts = false
  } = {}) {
    this._flushCurrentCanvas();
    if (captureVisualSnapshot) {
      this._captureActiveVisualSnapshot({
        force: false
      });
    }
    const _0x3bfd89 = cloneMultiDataSnapshot({
      canvases: this._canvases,
      activeCanvasId: this._activeId,
      ...(includeProjectContexts ? {
        projectContexts: this._canvases.map(_0x35f466 => {
          const _0x4013e5 = this._projectContextByCanvasId.get(_0x35f466?.id);
          if (_0x4013e5) {
            return {
              canvasId: _0x35f466.id,
              ..._0x4013e5
            };
          } else {
            return null;
          }
        }).filter(Boolean)
      } : {})
    });
    if (!sanitizeForPersistence) {
      return _0x3bfd89;
    }
    return sanitizeMultiCanvasDataForPersistence(_0x3bfd89 || {});
  },
  getMultiData() {
    return this.getMultiDataSnapshot();
  },
  getPersistableMultiDataSnapshot({
    includeProjectContexts = false
  } = {}) {
    this._flushCurrentCanvas();
    return {
      canvases: this._canvases.map(_0x2a159f => ({
        ..._0x2a159f,
        viewport: {
          ...(_0x2a159f?.viewport || {})
        }
      })),
      activeCanvasId: this._activeId,
      ...(includeProjectContexts ? {
        projectContexts: this._canvases.map(_0xff469c => {
          const _0x599dfb = this._projectContextByCanvasId.get(_0xff469c?.id);
          if (_0x599dfb) {
            return {
              canvasId: _0xff469c.id,
              ..._0x599dfb
            };
          } else {
            return null;
          }
        }).filter(Boolean)
      } : {})
    };
  },
  getActiveCanvasId() {
    return this._activeId || "";
  },
  getPersistenceRevisionSnapshot() {
    const _activeId = this._activeId || "";
    const _0x1a3d49 = this._getStorePersistRev();
    return {
      activeCanvasId: _activeId,
      canvases: this._canvases.map(_0x3d3506 => ({
        id: String(_0x3d3506?.id || ""),
        name: String(_0x3d3506?.name || ""),
        persistRev: _0x3d3506?.id === _activeId ? _0x1a3d49 : Number(_0x3d3506?._persistRevHint) || 0,
        contentPersistRev: _0x3d3506?.id === _activeId ? this._getStoreContentPersistRev() : Number(_0x3d3506?._contentPersistRevHint) || 0
      }))
    };
  },
  renderTabs() {
    const elementById = document.getElementById("canvasTabs");
    if (!elementById) {
      return;
    }
    this._bindTabContainerEvents(elementById);
    const _0x4cac6d = this._getTabsRenderSignature();
    if (_0x4cac6d === this._lastTabsRenderSignature) {
      return;
    }
    this._lastTabsRenderSignature = _0x4cac6d;
    this._removeTabContextMenu();
    const documentFragment = document.createDocumentFragment();
    this._canvases.forEach(_0x4fcb96 => {
      const _0x5be112 = _0x4fcb96.id === this._activeId;
      const element = document.createElement("div");
      element.className = "canvas-tab" + (_0x5be112 ? " active" : "");
      element.dataset.id = _0x4fcb96.id;
      const element2 = document.createElement("span");
      element2.className = "canvas-tab-name";
      element2.dataset.tooltip = _0x4fcb96.name;
      element2.dataset.tooltipOverflow = "true";
      element2.textContent = _0x4fcb96.name;
      const element3 = document.createElement("button");
      element3.type = "button";
      element3.className = "canvas-tab-close";
      element3.title = canvasTabsText("closeCanvas");
      element3.textContent = "×";
      element.appendChild(element2);
      const canvasProjectAccess = this.getCanvasProjectAccess(_0x4fcb96.id);
      const canvasProjectBadge = createCanvasProjectBadge(canvasProjectAccess);
      if (canvasProjectBadge) {
        element.prepend(canvasProjectBadge);
      }
      element.appendChild(element3);
      documentFragment.appendChild(element);
    });
    elementById.replaceChildren(documentFragment);
    this._revealActiveTab(elementById);
    this._updateTabScrollHints(elementById);
  }
};
export default CanvasTabManager;
export { CanvasTabManager };
