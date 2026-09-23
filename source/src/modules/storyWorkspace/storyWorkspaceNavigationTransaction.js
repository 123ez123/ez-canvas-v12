import { isStoryVideoReplicationAssetLocalizationComplete } from "./storyVideoReplication.js";
import { isStoryCollaborationProject } from "./storyCollaborationPolicy.js";
const STORY_WORKSPACE_STEP_COUNT = 3;
function normalizeText(_0x3341ab) {
  return String(_0x3341ab ?? "").trim();
}
function cloneNavigationValue(_0x29ecbd, _0x338ff2) {
  if (_0x29ecbd === undefined) {
    return _0x338ff2;
  }
  try {
    return JSON.parse(JSON.stringify(_0x29ecbd));
  } catch {
    return _0x338ff2;
  }
}
export function normalizeStoryWorkspaceStep(_0x5ee419) {
  if (_0x5ee419 === 0 || _0x5ee419 === "0") {
    return 0;
  }
  const _0x1ae5a6 = Math.trunc(Number(_0x5ee419) || 1);
  return Math.max(1, Math.min(STORY_WORKSPACE_STEP_COUNT, _0x1ae5a6));
}
export function canReuseStoryStepNavigation({
  view = "",
  hasNavigation = false,
  isEpisodeToolbar = false
} = {}) {
  return view === "project" && Boolean(hasNavigation) && !isEpisodeToolbar;
}
export function getStoryVideoEpisodes(_0x5929ee = []) {
  if (Array.isArray(_0x5929ee)) {
    return _0x5929ee.filter(_0xcd6167 => _0xcd6167 && normalizeText(_0xcd6167?.script?.fullText) !== "");
  } else {
    return [];
  }
}
function normalizeStoryWorkspaceProjectData(_0x2001ed) {
  if (_0x2001ed && typeof _0x2001ed === "object" && !Array.isArray(_0x2001ed)) {
    return _0x2001ed;
  } else {
    return {};
  }
}
export function getStoryWorkspaceStepBlockMessage(_0x2d23f2 = {}, _0x571079 = 1) {
  const storyWorkspaceStep = normalizeStoryWorkspaceStep(_0x571079);
  const storyWorkspaceProjectData = normalizeStoryWorkspaceProjectData(_0x2d23f2);
  if (storyWorkspaceStep === 0) {
    if (isStoryCollaborationProject(storyWorkspaceProjectData)) {
      return "";
    } else {
      return "当前项目没有故事构思步骤。";
    }
  }
  if (storyWorkspaceProjectData.project?.collaboration?.stage === "writing") {
    return "请先确认故事构思中的正文。";
  }
  if (storyWorkspaceStep === 1) {
    return "";
  }
  if (!getStoryVideoEpisodes(storyWorkspaceProjectData.episodes).length) {
    return "请先至少完成一集分集剧本正文。";
  }
  if (storyWorkspaceProjectData.project?.sourceMode === "video-replication" && !isStoryVideoReplicationAssetLocalizationComplete(storyWorkspaceProjectData)) {
    return "请先完成资产本地化。";
  }
  return "";
}
export function canEnterStoryWorkspaceStep(_0x27292c = {}, _0x253ced = 1) {
  return !getStoryWorkspaceStepBlockMessage(_0x27292c, _0x253ced);
}
export function isStoryWorkspaceStepNavigationDisabled(_0x4e5c96 = {}, _0x34e7dd = 1) {
  const storyWorkspaceStep = normalizeStoryWorkspaceStep(_0x34e7dd);
  const storyWorkspaceProjectData = normalizeStoryWorkspaceProjectData(_0x4e5c96);
  return !canEnterStoryWorkspaceStep(storyWorkspaceProjectData, storyWorkspaceStep) || storyWorkspaceStep > 1 && storyWorkspaceProjectData.project?.outlineStatus === "stale";
}
export function getStoryWorkspaceTransitionDirection(_0xcc2f67, _0x4c0ce1) {
  const storyWorkspaceStep = normalizeStoryWorkspaceStep(_0xcc2f67);
  const storyWorkspaceStep2 = normalizeStoryWorkspaceStep(_0x4c0ce1);
  if (storyWorkspaceStep === storyWorkspaceStep2) {
    return "none";
  }
  if (storyWorkspaceStep2 > storyWorkspaceStep) {
    return "forward";
  } else {
    return "backward";
  }
}
export function getStoryWorkspacePageTransitionDirection(_0x1211c6, _0x1267ca, _0x52de9f) {
  if (normalizeText(_0x1211c6) === "episode") {
    return "backward";
  }
  return getStoryWorkspaceTransitionDirection(_0x1267ca, _0x52de9f);
}
export function getStoryEpisodeGenerationControlState(_0x43254f = {}, _0x16b549 = "") {
  const text = normalizeText(_0x16b549);
  const _0x579fe1 = (Array.isArray(_0x43254f.splittingEpisodeIds) ? _0x43254f.splittingEpisodeIds : []).some(_0xef2f9a => normalizeText(_0xef2f9a) === text);
  const text2 = normalizeText(_0x43254f.storyPlanningOperation);
  const _0x4da749 = Boolean(text2 && text2 !== "splitting-episode");
  return {
    isGenerating: _0x579fe1,
    disabled: _0x579fe1 || _0x4da749
  };
}
function captureNavigationSnapshot(_0x307670) {
  return {
    view: _0x307670.view,
    step: _0x307670.step,
    selectedEpisodeId: _0x307670.selectedEpisodeId,
    selectedClipId: _0x307670.selectedClipId,
    episodeSelectionMode: _0x307670.episodeSelectionMode,
    selectedEpisodeIds: [...(_0x307670.selectedEpisodeIds || [])],
    clipSelectionMode: _0x307670.clipSelectionMode,
    selectedClipGenerationIds: [...(_0x307670.selectedClipGenerationIds || [])],
    characterVoicePanelMotion: _0x307670.characterVoicePanelMotion,
    pendingCharacterVoiceAssetId: _0x307670.pendingCharacterVoiceAssetId,
    pendingDeleteClipId: _0x307670.pendingDeleteClipId,
    selectedAssetId: _0x307670.selectedAssetId,
    assetFilter: _0x307670.assetFilter,
    assetSelectionMode: _0x307670.assetSelectionMode,
    selectedAssetIds: [...(_0x307670.selectedAssetIds || [])],
    characterVoiceEditor: cloneNavigationValue(_0x307670.characterVoiceEditor, null),
    outlineSectionOpenState: cloneNavigationValue(_0x307670.outlineSectionOpenState || {}, {}),
    clipAdjustmentOpen: _0x307670.clipAdjustmentOpen,
    clipAdjustmentInstruction: _0x307670.clipAdjustmentInstruction,
    clipAdjustmentLanguage: _0x307670.clipAdjustmentLanguage,
    clipAdjustmentLanguageOpen: _0x307670.clipAdjustmentLanguageOpen,
    clipPromptHistoryOpen: _0x307670.clipPromptHistoryOpen,
    models: {
      ...(_0x307670.models || {})
    },
    videoProvider: _0x307670.videoProvider,
    videoProviderProfileId: _0x307670.videoProviderProfileId,
    videoProviderProfileIdByModel: cloneNavigationValue(_0x307670.videoProviderProfileIdByModel || {}, {}),
    videoGenerationParams: {
      ...(_0x307670.videoGenerationParams || {})
    },
    videoGenerationParamsByModel: cloneNavigationValue(_0x307670.videoGenerationParamsByModel || {}, {})
  };
}
function restoreNavigationSnapshot(_0x22dce8, _0x8414d7) {
  Object.assign(_0x22dce8, _0x8414d7);
}
export function createStoryWorkspaceNavigationTransaction({
  state: _0x41e73a,
  toolbarEl = null,
  windowObject = globalThis.window,
  renderAdapter = {},
  onClipSelected = () => {},
  onCommit = () => {},
  notify = () => {},
  logger = globalThis.console
} = {}) {
  if (!_0x41e73a || typeof _0x41e73a !== "object") {
    throw new Error("[storyWorkspaceNavigation] state is required");
  }
  if (typeof renderAdapter.render !== "function") {
    throw new Error("[storyWorkspaceNavigation] renderAdapter.render is required");
  }
  let _0x1071a8 = 0;
  let _0x34040c = false;
  let _0x11af60 = null;
  function _0x168d12({
    restore = true
  } = {}) {
    const _0x217653 = _0x11af60;
    if (!_0x217653) {
      return;
    }
    _0x217653.cancelWait?.();
    if (restore) {
      restoreNavigationSnapshot(_0x41e73a, _0x217653.snapshot);
    }
    if (_0x11af60 === _0x217653) {
      _0x11af60 = null;
    }
    _0x14d7a2();
  }
  function _0x2ced62() {
    const _0x107d9b = ++_0x1071a8;
    _0x168d12();
    const _0x451555 = captureNavigationSnapshot(_0x41e73a);
    _0x11af60 = {
      token: _0x107d9b,
      snapshot: _0x451555,
      cancelWait: null
    };
    return {
      token: _0x107d9b,
      snapshot: _0x451555
    };
  }
  function _0x25c21c(_0x2add14) {
    if (_0x11af60?.token === _0x2add14) {
      _0x11af60 = null;
    }
  }
  function _0xd367eb() {
    const element_19272e = toolbarEl?.querySelector?.(".story-step-navigation");
    const _0x3c6e39 = toolbarEl?.querySelector?.(".story-project-toolbar");
    const canReuseStoryStepNavigation2 = canReuseStoryStepNavigation({
      view: _0x41e73a.view,
      hasNavigation: Boolean(element_19272e),
      isEpisodeToolbar: Boolean(_0x3c6e39?.classList?.contains("story-project-toolbar--episode"))
    });
    if (!canReuseStoryStepNavigation2) {
      return false;
    }
    element_19272e.dataset.activeStep = String(_0x41e73a.step);
    element_19272e.querySelectorAll("[data-story-step]").forEach(element_4b50f9 => {
      const storyWorkspaceStep = normalizeStoryWorkspaceStep(element_4b50f9.dataset.storyStep);
      const _0x45e61d = storyWorkspaceStep === _0x41e73a.step;
      element_4b50f9.classList.toggle("is-active", _0x45e61d);
      element_4b50f9.setAttribute("aria-current", _0x45e61d ? "step" : "false");
      element_4b50f9.disabled = isStoryWorkspaceStepNavigationDisabled(_0x41e73a.data, storyWorkspaceStep);
    });
    return true;
  }
  function _0x12bed6(_0x32646f) {
    const element_28701e = toolbarEl?.querySelector?.(".story-project-toolbar--episode");
    const element_4d9979 = element_28701e?.querySelector(".story-episode-toolbar-current");
    const element_2c7574 = element_28701e?.querySelector("[data-story-step=\"" + normalizeStoryWorkspaceStep(_0x32646f) + "\"]");
    if (!element_28701e || !element_4d9979 || !element_2c7574) {
      return false;
    }
    const _0x4ad197 = element_4d9979.getBoundingClientRect?.();
    const _0x34d058 = element_2c7574.getBoundingClientRect?.();
    if (!_0x4ad197?.width || !_0x34d058?.width) {
      return false;
    }
    element_4d9979.style.setProperty("--story-episode-exit-x", _0x34d058.left - _0x4ad197.left + "px");
    element_4d9979.style.setProperty("--story-episode-exit-width", _0x34d058.width + "px");
    element_2c7574.classList.add("is-episode-exit-target");
    element_28701e.classList.add("is-switching-from-episode");
    return true;
  }
  function _0x3f6c37() {
    const element_1f86aa = toolbarEl?.querySelector?.(".story-project-toolbar:not(.story-project-toolbar--episode)");
    const element_882373 = element_1f86aa?.querySelector(".story-episode-toolbar-current[data-story-episode-state=\"inactive\"]");
    const element_3a7f61 = element_1f86aa?.querySelector("[data-story-step=\"" + normalizeStoryWorkspaceStep(_0x41e73a.step) + "\"]");
    if (!element_1f86aa || !element_882373 || !element_3a7f61) {
      return false;
    }
    const _0x549d4e = element_882373.getBoundingClientRect?.();
    const _0xf59fa = element_3a7f61.getBoundingClientRect?.();
    if (!_0x549d4e?.width || !_0xf59fa?.width) {
      return false;
    }
    element_882373.style.setProperty("--story-episode-enter-x", _0xf59fa.left - _0x549d4e.left + "px");
    element_882373.style.setProperty("--story-episode-enter-width", _0xf59fa.width + "px");
    element_1f86aa.classList.add("is-switching-to-episode");
    element_882373.getBoundingClientRect?.();
    windowObject?.requestAnimationFrame?.(() => {
      if (!element_1f86aa.isConnected || !element_1f86aa.classList.contains("is-switching-to-episode")) {
        return;
      }
      element_1f86aa.classList.add("is-switching-to-episode-ready");
    });
    return true;
  }
  function _0x14d7a2() {
    toolbarEl?.querySelectorAll?.(".story-project-toolbar").forEach(element_2d3f99 => {
      element_2d3f99.classList.remove("is-switching-to-episode", "is-switching-to-episode-ready", "is-switching-from-episode");
    });
    toolbarEl?.querySelectorAll?.(".story-episode-toolbar-current").forEach(_0x5e348b => {
      _0x5e348b.style.removeProperty("--story-episode-enter-x");
      _0x5e348b.style.removeProperty("--story-episode-enter-width");
      _0x5e348b.style.removeProperty("--story-episode-exit-x");
      _0x5e348b.style.removeProperty("--story-episode-exit-width");
    });
    toolbarEl?.querySelectorAll?.(".is-episode-exit-target").forEach(element_5a2b42 => {
      element_5a2b42.classList.remove("is-episode-exit-target");
    });
  }
  function _0x239b47(_0xb28413) {
    if (typeof windowObject?.requestAnimationFrame !== "function") {
      return Promise.resolve();
    }
    return new Promise(_0x8c764e => {
      const _0x14dbff = _0x11af60?.token === _0xb28413 ? _0x11af60 : null;
      if (!_0x14dbff) {
        _0x8c764e();
        return;
      }
      let _0x32f4e4 = 0;
      let _0xfcc554 = 0;
      let _0x25376a = false;
      const _0x46730a = () => {
        if (_0x25376a) {
          return;
        }
        _0x25376a = true;
        if (_0x14dbff.cancelWait === _0x14a5f8) {
          _0x14dbff.cancelWait = null;
        }
        _0x8c764e();
      };
      const _0x14a5f8 = () => {
        if (typeof windowObject.cancelAnimationFrame === "function") {
          if (_0x32f4e4) {
            windowObject.cancelAnimationFrame(_0x32f4e4);
          }
          if (_0xfcc554) {
            windowObject.cancelAnimationFrame(_0xfcc554);
          }
        }
        _0x46730a();
      };
      _0x14dbff.cancelWait = _0x14a5f8;
      _0x32f4e4 = windowObject.requestAnimationFrame(() => {
        _0x32f4e4 = 0;
        _0xfcc554 = windowObject.requestAnimationFrame(() => {
          _0xfcc554 = 0;
          _0x46730a();
        });
      });
    });
  }
  function _0x2db7d0({
    token: _0x117300,
    snapshot: _0x4f3854,
    operation: _0x120c43,
    error: _0x447010,
    message: _0x269a0f
  }) {
    if (_0x34040c || _0x117300 !== _0x1071a8) {
      return false;
    }
    restoreNavigationSnapshot(_0x41e73a, _0x4f3854);
    if (_0x11af60?.token === _0x117300) {
      _0x11af60 = null;
    }
    _0x14d7a2();
    logger?.error?.("[storyWorkspace][" + _0x120c43 + "] 导航失败", _0x447010);
    try {
      renderAdapter.renderToolbar?.();
    } catch (error_c8d076) {
      logger?.error?.("[storyWorkspace][" + _0x120c43 + "] 工具栏恢复失败", error_c8d076);
    }
    try {
      renderAdapter.render({
        direction: "none",
        updateToolbar: false,
        capturePageState: false
      });
    } catch (error_2a75cc) {
      logger?.error?.("[storyWorkspace][" + _0x120c43 + "] 页面恢复失败", error_2a75cc);
    }
    notify(_0x269a0f, "error");
    return false;
  }
  function _0x23a337(_0x2a0965, _0x339d54) {
    if (_0x34040c || _0x2a0965 !== _0x1071a8) {
      return;
    }
    try {
      renderAdapter.renderToolbar?.();
    } catch (error_4d5ba1) {
      logger?.error?.("[storyWorkspace][" + _0x339d54 + "] 工具栏收尾失败", error_4d5ba1);
      notify("工具栏更新失败，请重试。", "error");
      throw error_4d5ba1;
    } finally {
      _0x14d7a2();
    }
  }
  async function _0x118634(_0x30088b = {}) {
    if (_0x34040c) {
      return false;
    }
    const storyWorkspaceStep = normalizeStoryWorkspaceStep(_0x30088b.step);
    const storyWorkspaceStepBlockMessage = getStoryWorkspaceStepBlockMessage(_0x41e73a.data, storyWorkspaceStep);
    if (storyWorkspaceStepBlockMessage) {
      notify(storyWorkspaceStepBlockMessage, "warn");
      return false;
    }
    const {
      token: token,
      snapshot: snapshot
    } = _0x2ced62();
    try {
      const _0x5b2324 = _0x41e73a.view === "episode";
      const storyWorkspacePageTransitionDirection = getStoryWorkspacePageTransitionDirection(_0x41e73a.view, _0x41e73a.step, storyWorkspaceStep);
      if (_0x5b2324) {
        _0x12bed6(storyWorkspaceStep);
      }
      if (storyWorkspaceStep !== _0x41e73a.step) {
        _0x41e73a.episodeSelectionMode = false;
        _0x41e73a.selectedEpisodeIds = [];
        _0x41e73a.clipSelectionMode = false;
        _0x41e73a.selectedClipGenerationIds = [];
        _0x41e73a.characterVoicePanelMotion = "";
        _0x41e73a.pendingCharacterVoiceAssetId = "";
      }
      _0x41e73a.pendingDeleteClipId = "";
      _0x41e73a.view = "project";
      _0x41e73a.step = storyWorkspaceStep;
      if (normalizeText(_0x30088b.assetFilter)) {
        _0x41e73a.assetFilter = normalizeText(_0x30088b.assetFilter);
      }
      if (normalizeText(_0x30088b.assetId)) {
        _0x41e73a.selectedAssetId = normalizeText(_0x30088b.assetId);
        _0x41e73a.characterVoiceEditor = null;
        _0x41e73a.characterVoicePanelMotion = "";
        _0x41e73a.pendingCharacterVoiceAssetId = "";
      }
      if (normalizeText(_0x30088b.outlineSectionId)) {
        const text = normalizeText(_0x30088b.outlineSectionId);
        _0x41e73a.outlineSectionOpenState = {
          ...(_0x41e73a.outlineSectionOpenState || {}),
          ...(text.startsWith("episode-") ? {
            episodes: true
          } : {}),
          [text]: true
        };
      }
      if (storyWorkspaceStep === 2) {
        const _0x55af36 = (_0x41e73a.data?.assets || []).some(_0x4e9ffb => normalizeText(_0x4e9ffb?.id) === normalizeText(_0x41e73a.selectedAssetId) && _0x4e9ffb?.kind === _0x41e73a.assetFilter);
        if (!_0x55af36) {
          const _0xbbe484 = (_0x41e73a.data?.assets || []).find(_0x362a92 => _0x362a92.kind === _0x41e73a.assetFilter);
          _0x41e73a.selectedAssetId = _0xbbe484?.id || "";
        }
        _0x41e73a.assetSelectionMode = false;
        _0x41e73a.selectedAssetIds = [];
      }
      const _0x15f75c = _0x5b2324 ? false : _0xd367eb();
      const _0x51786f = await Promise.resolve(renderAdapter.render({
        direction: storyWorkspacePageTransitionDirection,
        updateToolbar: !_0x5b2324 && !_0x15f75c,
        onTransitionComplete: _0x5b2324 ? () => _0x23a337(token, "go-to-step") : null
      }));
      if (_0x34040c || token !== _0x1071a8) {
        return false;
      }
      if (_0x51786f !== true) {
        throw new Error("story workspace page transition was interrupted");
      }
      onCommit();
      _0x25c21c(token);
      return true;
    } catch (error_3ad122) {
      return _0x2db7d0({
        token: token,
        snapshot: snapshot,
        operation: "go-to-step",
        error: error_3ad122,
        message: "切换步骤失败，请重试。"
      });
    }
  }
  async function _0x387352(_0x4b0968, _0x4d0942 = "") {
    if (_0x34040c) {
      return false;
    }
    const storyWorkspaceStepBlockMessage = getStoryWorkspaceStepBlockMessage(_0x41e73a.data, 3);
    if (storyWorkspaceStepBlockMessage) {
      notify(storyWorkspaceStepBlockMessage, "warn");
      return false;
    }
    const _0x2b59f1 = (_0x41e73a.data?.episodes || []).find(_0x49d2fd => normalizeText(_0x49d2fd?.id) === normalizeText(_0x4b0968));
    if (!_0x2b59f1) {
      return false;
    }
    if (getStoryEpisodeGenerationControlState(_0x41e73a, _0x2b59f1.id).disabled) {
      return false;
    }
    if (!Array.isArray(_0x2b59f1.clips) || !_0x2b59f1.clips.length) {
      return false;
    }
    const {
      token: token,
      snapshot: snapshot
    } = _0x2ced62();
    try {
      const _0x40a981 = _0x41e73a.view !== "episode";
      const _0x5b8970 = _0x41e73a.view === "episode" && _0x41e73a.selectedEpisodeId !== _0x2b59f1.id;
      renderAdapter.capturePageState?.();
      _0x41e73a.clipAdjustmentOpen = false;
      _0x41e73a.clipAdjustmentInstruction = "";
      _0x41e73a.clipAdjustmentLanguage = "";
      _0x41e73a.clipAdjustmentLanguageOpen = false;
      _0x41e73a.clipPromptHistoryOpen = false;
      _0x41e73a.selectedEpisodeId = _0x2b59f1.id;
      const _0x16c7b8 = _0x2b59f1.clips.find(_0x587037 => normalizeText(_0x587037?.id) === normalizeText(_0x4d0942)) || _0x2b59f1.clips[0];
      _0x41e73a.selectedClipId = _0x16c7b8?.id || "";
      _0x41e73a.pendingDeleteClipId = "";
      _0x41e73a.clipSelectionMode = false;
      _0x41e73a.selectedClipGenerationIds = [];
      onClipSelected(_0x16c7b8, {
        episode: _0x2b59f1,
        enteringEpisode: _0x40a981,
        switchingEpisode: _0x5b8970
      });
      if (_0x5b8970) {
        renderAdapter.renderToolbar?.();
        await _0x239b47(token);
        if (token !== _0x1071a8) {
          return false;
        }
        if (_0x41e73a.view !== "episode" || _0x41e73a.selectedEpisodeId !== _0x2b59f1.id) {
          throw new Error("story episode navigation was superseded");
        }
      }
      let _0x3d4a5b = false;
      if (_0x40a981) {
        renderAdapter.renderToolbar?.();
        _0x3d4a5b = _0x3f6c37();
      }
      _0x41e73a.view = "episode";
      const _0x514b88 = await Promise.resolve(renderAdapter.render({
        direction: "forward",
        updateToolbar: !_0x3d4a5b && !_0x5b8970,
        capturePageState: false,
        onTransitionComplete: _0x3d4a5b ? () => _0x23a337(token, "open-episode") : null
      }));
      if (_0x34040c || token !== _0x1071a8) {
        return false;
      }
      if (_0x514b88 !== true) {
        throw new Error("story workspace page transition was interrupted");
      }
      onCommit();
      _0x25c21c(token);
      return true;
    } catch (error_11128a) {
      return _0x2db7d0({
        token: token,
        snapshot: snapshot,
        operation: "open-episode",
        error: error_11128a,
        message: "打开分集失败，请重试。"
      });
    }
  }
  function _0xf3710e(_0x3b671b = {}) {
    if (normalizeText(_0x3b671b.view) === "episode") {
      return _0x387352(_0x3b671b.episodeId, _0x3b671b.clipId);
    }
    if (normalizeText(_0x3b671b.view) === "project") {
      return _0x118634(_0x3b671b);
    }
    return Promise.resolve(false);
  }
  function _0x15a0f0() {
    _0x168d12();
    _0x34040c = true;
    _0x1071a8 += 1;
    _0x14d7a2();
  }
  return {
    navigate: _0xf3710e,
    destroy: _0x15a0f0
  };
}
