import { normalizeStoryClipFrames, upsertStoryClipFrame } from "./storyClipFrames.js";
function normalizeText(_0x28b150) {
  return String(_0x28b150 ?? "").trim();
}
function requireFunctions(_0xab2f16, _0x3f5434) {
  for (const [_0x3f17f9, _0x482761] of Object.entries(_0x3f5434)) {
    if (typeof _0x482761 !== "function") {
      throw new TypeError(_0xab2f16 + " requires " + _0x3f17f9 + ".");
    }
  }
}
function createCanvasBinding(_0x509ccb = {}) {
  const binding = _0x509ccb.binding || _0x509ccb.canvasBinding || {};
  return {
    ...binding,
    canvasId: binding.canvasId || _0x509ccb.canvasId,
    nodes: {
      ...(binding.nodes || {})
    },
    ...(binding.layout ? {
      layout: {
        ...binding.layout
      }
    } : {})
  };
}
export function createStoryCanvasSyncWorkspaceController({
  state: _0x39e836,
  root: _0x391c56,
  workspaceShell: element_47a889,
  loadingElement: element_542195,
  documentObject = globalThis.document,
  operations = {},
  projectTasks = {},
  persistence = {},
  presentation = {},
  getSelectedEpisode: _0x4b0335,
  getProjectCanvasEpisodes: _0x412c2b,
  resolveClipGenerationSettings: _0x558f9c
} = {}) {
  if (!_0x39e836 || typeof _0x39e836 !== "object") {
    throw new TypeError("Story canvas sync requires workspace state.");
  }
  requireFunctions("Story canvas sync project tasks", {
    createToken: projectTasks.createToken,
    isCurrent: projectTasks.isCurrent,
    isLive: projectTasks.isLive,
    syncEntry: projectTasks.syncEntry
  });
  requireFunctions("Story canvas sync persistence", {
    schedule: persistence.schedule
  });
  requireFunctions("Story canvas sync presentation", {
    closeMenu: presentation.closeMenu,
    handleMediaNodeChanges: presentation.handleMediaNodeChanges,
    refreshEpisodeRail: presentation.refreshEpisodeRail,
    refreshToolbar: presentation.refreshToolbar,
    requestWorkspaceMode: presentation.requestWorkspaceMode,
    showToast: presentation.showToast
  });
  requireFunctions("Story canvas sync projection", {
    getProjectCanvasEpisodes: _0x412c2b,
    getSelectedEpisode: _0x4b0335,
    resolveClipGenerationSettings: _0x558f9c
  });
  const map = new Map();
  let _0x2f9981 = null;
  let _0x1442a7 = null;
  let _0x488e07 = "";
  function _0x7edf9({
    pending = false,
    scope = "",
    captureFocus = false,
    refreshToolbar = true
  } = {}) {
    const _0x32b1ab = _0x39e836.canvasSyncPending === true;
    if (pending && captureFocus && !_0x32b1ab) {
      _0x1442a7 = documentObject?.activeElement || null;
      _0x488e07 = _0x1442a7?.closest?.(".story-canvas-sync-menu-wrap:not(.story-clip-export-menu-wrap)") ? ".story-canvas-sync-menu-wrap:not(.story-clip-export-menu-wrap) [data-story-action=\"toggle-canvas-sync-menu\"]" : "";
    }
    _0x39e836.canvasSyncPending = pending === true;
    _0x39e836.canvasSyncScope = _0x39e836.canvasSyncPending ? normalizeText(scope) : "";
    presentation.closeMenu();
    _0x391c56?.classList?.toggle?.("is-canvas-sync-pending", _0x39e836.canvasSyncPending);
    _0x391c56?.setAttribute?.("aria-busy", _0x39e836.canvasSyncPending ? "true" : "false");
    if (element_47a889) {
      element_47a889.inert = _0x39e836.canvasSyncPending;
      if (_0x39e836.canvasSyncPending) {
        element_47a889.setAttribute?.("inert", "");
      } else {
        element_47a889.removeAttribute?.("inert");
      }
    }
    if (element_542195) {
      element_542195.hidden = !_0x39e836.canvasSyncPending;
      element_542195.setAttribute?.("aria-hidden", _0x39e836.canvasSyncPending ? "false" : "true");
    }
    if (refreshToolbar) {
      presentation.refreshToolbar();
    }
    if (_0x39e836.canvasSyncPending) {
      if (captureFocus && !_0x32b1ab) {
        try {
          element_542195?.focus?.({
            preventScroll: true
          });
        } catch {
          element_542195?.focus?.();
        }
      }
      return;
    }
    const element_383dc4 = _0x1442a7?.isConnected ? _0x1442a7 : _0x488e07 ? _0x391c56?.querySelector?.(_0x488e07) : null;
    _0x1442a7 = null;
    _0x488e07 = "";
    if (element_383dc4?.isConnected && !_0x391c56?.hidden) {
      try {
        element_383dc4.focus?.({
          preventScroll: true
        });
      } catch {
        element_383dc4.focus?.();
      }
    }
  }
  async function _0x23e025(_0x1d3882, _0x25205f) {
    if (typeof operations.syncClipFrame !== "function" || !normalizeText(_0x1d3882?.data?.project?.canvasBinding?.canvasId) || !_0x25205f) {
      return false;
    }
    try {
      const _0x24c515 = await operations.syncClipFrame({
        project: _0x1d3882.data.project,
        frame: _0x25205f
      });
      if (!_0x24c515?.synced || !projectTasks.isLive(_0x1d3882)) {
        return false;
      }
      const _0x335c46 = normalizeStoryClipFrames(_0x1d3882.data.clipFrames).find(_0x1a0a7d => _0x1a0a7d.id === _0x25205f.id);
      if (!_0x335c46) {
        return false;
      }
      _0x1d3882.data.clipFrames = upsertStoryClipFrame(_0x1d3882.data.clipFrames, {
        ..._0x335c46,
        ..._0x24c515.frame
      });
      projectTasks.syncEntry(_0x1d3882);
      persistence.schedule({
        immediate: true
      });
      if (projectTasks.isCurrent(_0x1d3882) && _0x39e836.view === "episode") {
        presentation.refreshEpisodeRail({
          refreshContent: true
        });
      }
      return true;
    } catch (error_a8062d) {
      globalThis.console?.warn?.("[storyWorkspace] 片段帧同步到项目画布失败", error_a8062d);
      if (projectTasks.isCurrent(_0x1d3882)) {
        presentation.showToast(error_a8062d?.message || "片段帧同步到项目画布失败。", "warning");
      }
      return false;
    }
  }
  async function _0x2d3389(_0x21ba9b, {
    episodeId = ""
  } = {}) {
    const text = normalizeText(episodeId);
    const _0x9f88b0 = normalizeStoryClipFrames(_0x21ba9b?.data?.clipFrames).filter(_0x57d91f => !normalizeText(_0x57d91f.canvasNodeId) && _0x57d91f.captureSavePending !== true && _0x57d91f.isTransient !== true && (!text || normalizeText(_0x57d91f.episodeId) === text));
    for (const _0x3c6745 of _0x9f88b0) {
      if (!projectTasks.isLive(_0x21ba9b)) {
        return false;
      }
      if (!(await _0x23e025(_0x21ba9b, _0x3c6745))) {
        return false;
      }
    }
    return true;
  }
  function _0x33eb54(_0x6ce720, _0xf3883b, _0x11a965) {
    _0x6ce720.data.project.canvasBinding = createCanvasBinding(_0xf3883b);
    presentation.handleMediaNodeChanges({
      canvasId: _0xf3883b.canvasId,
      nodes: _0x11a965
    });
    projectTasks.syncEntry(_0x6ce720);
    persistence.schedule({
      immediate: true
    });
  }
  function _0x5b8b9c(_0x1d7f2c, _0x183c64, _0x330293) {
    const _0x1eedc1 = map.get(_0x1d7f2c.projectId);
    if (_0x1eedc1?.promise) {
      return _0x1eedc1.promise;
    }
    _0x7edf9({
      pending: true,
      scope: _0x183c64,
      captureFocus: true
    });
    const _0x43a925 = Promise.resolve().then(_0x330293);
    map.set(_0x1d7f2c.projectId, {
      scope: _0x183c64,
      promise: _0x43a925
    });
    _0x2f9981 = _0x43a925;
    _0x43a925.finally(() => {
      if (map.get(_0x1d7f2c.projectId)?.promise === _0x43a925) {
        map.delete(_0x1d7f2c.projectId);
      }
      if (_0x2f9981 === _0x43a925) {
        _0x2f9981 = null;
        _0x7edf9({
          pending: false
        });
      }
    });
    return _0x43a925;
  }
  async function _0x542dd5() {
    const token = projectTasks.createToken();
    const _0x4e4718 = _0x4b0335(token.data);
    if (!_0x4e4718) {
      return false;
    }
    const _0x193bf3 = map.get(token.projectId);
    if (_0x193bf3?.promise) {
      return _0x193bf3.promise;
    }
    if (typeof operations.createEpisodeCanvas !== "function") {
      presentation.showToast("项目关联画布服务尚未初始化。", "error");
      return false;
    }
    return _0x5b8b9c(token, "episode", async () => {
      try {
        const episodeCanvas = await operations.createEpisodeCanvas({
          project: token.data.project,
          episode: _0x4e4718,
          modelId: token.modelSettings.models.video,
          provider: token.modelSettings.videoProvider,
          generationParams: token.modelSettings.videoGenerationParams,
          resolveClipGenerationSettings: _0x302a2c => _0x558f9c(_0x302a2c, token)
        });
        if (!projectTasks.isLive(token)) {
          return false;
        }
        _0x33eb54(token, episodeCanvas, Array.isArray(episodeCanvas.nodes) ? episodeCanvas.nodes : []);
        const _0x46c315 = await _0x2d3389(token, {
          episodeId: _0x4e4718.id
        });
        if (!_0x46c315) {
          return false;
        }
        projectTasks.syncEntry(token);
        persistence.schedule({
          immediate: true
        });
        if (projectTasks.isCurrent(token)) {
          presentation.requestWorkspaceMode("canvas");
          presentation.showToast(episodeCanvas.reused ? "已同步本集到项目关联画布。" : "已创建项目关联画布并同步本集。", "success");
        }
        return true;
      } catch (error_1af98d) {
        if (projectTasks.isCurrent(token)) {
          presentation.showToast(error_1af98d?.message || "分集加入画布失败。", "error");
        }
        return false;
      }
    });
  }
  async function _0x86cf3a() {
    const token = projectTasks.createToken();
    const _0x459cd0 = _0x412c2b(token.data.episodes, _0x39e836.selectedEpisodeId);
    const _0x5a979d = _0x459cd0[0];
    if (!_0x5a979d) {
      return false;
    }
    const _0xc6809d = map.get(token.projectId);
    if (_0xc6809d?.promise) {
      return _0xc6809d.promise;
    }
    if (typeof operations.createProjectCanvas !== "function") {
      presentation.showToast("项目画布服务尚未初始化。", "error");
      return false;
    }
    return _0x5b8b9c(token, "project", async () => {
      try {
        const projectCanvas = await operations.createProjectCanvas({
          project: token.data.project,
          assets: token.data.assets,
          episodes: _0x459cd0,
          imageModelId: token.modelSettings.models.image,
          imageProvider: token.modelSettings.imageProvider,
          imageGenerationParams: token.modelSettings.imageGenerationParams,
          videoModelId: token.modelSettings.models.video,
          videoProvider: token.modelSettings.videoProvider,
          videoGenerationParams: token.modelSettings.videoGenerationParams
        });
        if (!projectTasks.isLive(token)) {
          return false;
        }
        _0x33eb54(token, projectCanvas, Array.isArray(projectCanvas.nodes) ? projectCanvas.nodes.map(_0x57c764 => _0x57c764?.node).filter(Boolean) : []);
        const _0x2cbc64 = await _0x2d3389(token, {
          episodeId: _0x5a979d.id
        });
        if (!_0x2cbc64) {
          return false;
        }
        projectTasks.syncEntry(token);
        persistence.schedule({
          immediate: true
        });
        if (projectTasks.isCurrent(token)) {
          presentation.requestWorkspaceMode("canvas");
          presentation.showToast(projectCanvas.reused ? "项目画布已同步：更新 " + (projectCanvas.updatedCount || 0) + " 项，新增 " + (projectCanvas.createdCount || 0) + " 项。" : "已创建项目画布，加入 " + (projectCanvas.createdCount || 0) + " 项内容。", "success");
        }
        return true;
      } catch (error_28bb00) {
        if (projectTasks.isCurrent(token)) {
          presentation.showToast(error_28bb00?.message || "项目同步到画布失败。", "error");
        }
        return false;
      }
    });
  }
  function _0x3dd752() {
    _0x2f9981 = null;
    map.clear();
    _0x7edf9({
      pending: false,
      refreshToolbar: false
    });
  }
  return Object.freeze({
    addProject: _0x86cf3a,
    addSelectedEpisode: _0x542dd5,
    destroy: _0x3dd752,
    syncFrame: _0x23e025
  });
}
