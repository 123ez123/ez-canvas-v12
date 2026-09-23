import { attachMediaElementPlaybackSource } from "../../services/desktopMediaBlobSource.js";
import { buildStoryBackgroundTaskId } from "./storyBackgroundTasks.js";
import { isStoryAssetVoiceLoading, setStoryAssetVoiceGenerating } from "./storyAssetGenerationState.js";
import { createStoryCharacterVoiceEditorDraft, buildStoryCharacterVoicePayload, createStoryCharacterVoicePreviewGuard, generateStoryCharacterVoice, getStoryCharacterVoiceWorkflow, normalizeStoryCharacterVoiceHistory, normalizeStoryCharacterVoiceReference, replaceStoryCharacterVoiceReference, restoreStoryCharacterVoiceHistoryReference } from "./storyCharacterVoice.js";
import { createStoryProjectTaskToken, isStoryProjectTaskTokenCurrent, isStoryProjectTaskTokenLive, sanitizeStoryTaskResumePayload } from "./storyProjectTaskToken.js";
const PREVIEW_EVENT_NAMES = Object.freeze(["play", "pause", "timeupdate", "loadedmetadata", "durationchange", "ended"]);
function normalizeText(_0x2bc0d8) {
  return String(_0x2bc0d8 || "").trim();
}
function findCharacterAsset(_0x2e2612, _0x4fd1db) {
  return (Array.isArray(_0x2e2612?.data?.assets) ? _0x2e2612.data.assets : []).find(_0x4f879d => normalizeText(_0x4f879d?.id) === normalizeText(_0x4fd1db)) || null;
}
export function syncStoryCharacterVoicePlayerPreviewUi(_0xe6aa03, {
  audioEl = null,
  assetId = ""
} = {}) {
  const _0x34fabc = Number(audioEl?.duration);
  const _0x22b636 = Number(audioEl?.currentTime);
  const _0x2eee55 = Number.isFinite(_0x34fabc) && _0x34fabc > 0 ? Math.max(0, Math.min(1, _0x22b636 / _0x34fabc)) : 0;
  const _0x2c4321 = Boolean(audioEl && audioEl.paused === false && audioEl.ended !== true);
  _0xe6aa03?.querySelectorAll?.("[data-story-character-voice-player]")?.forEach?.(element_34db70 => {
    const _0x3086db = element_34db70.dataset.storyCharacterVoicePlayer === assetId;
    const element_5820ed = element_34db70.querySelector("[data-story-action='play-character-voice']");
    const element_23e7c0 = element_34db70.querySelector("[data-story-character-voice-waveform]");
    element_34db70.classList.toggle("is-active", _0x3086db);
    element_34db70.classList.toggle("is-playing", _0x3086db && _0x2c4321);
    if (element_5820ed) {
      element_5820ed.setAttribute("aria-label", _0x3086db && _0x2c4321 ? "暂停声音参考" : "播放声音参考");
    }
    if (element_23e7c0) {
      element_23e7c0.hidden = !_0x3086db;
      const _0x51e3c7 = element_23e7c0.querySelectorAll("i");
      _0x51e3c7.forEach((element_2157e2, _0x1212c8) => {
        element_2157e2.classList.toggle("is-played", _0x3086db && _0x2eee55 >= (_0x1212c8 + 1) / _0x51e3c7.length);
      });
    }
  });
}
export function createStoryCharacterVoiceWorkspaceController({
  state: _0x400a90,
  root: _0x1d63e2,
  documentObject = globalThis.document,
  windowObject = globalThis.window,
  projectTasks = {},
  findAsset = _0x58f1ee => findCharacterAsset(_0x400a90, _0x58f1ee),
  render = () => {},
  schedulePersistence = () => {},
  showToast = () => {},
  showTaskApiKeyError = () => false,
  showTaskResultToast = () => false,
  showNavigableTaskResultToast = () => false,
  isEditorSurfaceActive = () => false
} = {}) {
  let _0x4473a1 = null;
  let _0x312fef = "";
  let _0x333268 = "";
  let _0x24ee22 = null;
  let _0x502cf0 = false;
  const storyCharacterVoicePreviewGuard = createStoryCharacterVoicePreviewGuard();
  const createToken = projectTasks.createToken || (() => createStoryProjectTaskToken(_0x400a90));
  const isCurrent = projectTasks.isCurrent || (_0x99e7c6 => isStoryProjectTaskTokenCurrent(_0x400a90, _0x99e7c6) && !_0x502cf0);
  const isLive = projectTasks.isLive || (_0x3e6e07 => isStoryProjectTaskTokenLive(_0x400a90, _0x3e6e07) && !_0x502cf0);
  const start = projectTasks.start || (() => null);
  const update = projectTasks.update || (() => null);
  const finish = projectTasks.finish || (() => null);
  function _0xe25350() {
    syncStoryCharacterVoicePlayerPreviewUi(_0x1d63e2, {
      audioEl: _0x4473a1,
      assetId: _0x333268
    });
  }
  function _0x177982(element_501778) {
    PREVIEW_EVENT_NAMES.forEach(_0x1d2085 => {
      element_501778.addEventListener(_0x1d2085, _0xe25350);
    });
  }
  function _0x32450a() {
    storyCharacterVoicePreviewGuard.invalidate();
    if (_0x4473a1) {
      try {
        _0x4473a1.pause?.();
        _0x4473a1.currentTime = 0;
      } catch {}
    }
    _0x333268 = "";
    _0xe25350();
  }
  async function _0xcac470(_0x5c6683, _0x3511de = null) {
    const asset = findAsset(_0x5c6683);
    const storyCharacterVoiceReference = normalizeStoryCharacterVoiceReference(_0x3511de || asset?.voiceReference);
    const text = normalizeText(storyCharacterVoiceReference?.audioUrl || storyCharacterVoiceReference?.localPath);
    if (!text) {
      showToast("当前角色还没有声音参考。", "warn");
      return;
    }
    let _0x5e531a = null;
    let _0x3c4722 = null;
    let _0x1a6cbf = false;
    try {
      _0x1d63e2?.querySelectorAll?.("[data-story-character-voice-audio]")?.forEach?.(_0x235a97 => {
        _0x235a97.pause?.();
      });
      const _0x19a7d1 = _0x4473a1 && _0x312fef === text && _0x333268 === _0x5c6683;
      if (_0x19a7d1 && _0x4473a1.paused === false) {
        _0x4473a1.pause?.();
        _0xe25350();
        return;
      }
      if (!_0x19a7d1) {
        _0x32450a();
      }
      if (!_0x4473a1 || _0x312fef !== text) {
        _0x4473a1 = documentObject.createElement("audio");
        _0x4473a1.preload = "auto";
        _0x312fef = text;
        _0x177982(_0x4473a1);
        _0x1a6cbf = true;
      }
      _0x5e531a = _0x4473a1;
      _0x3c4722 = storyCharacterVoicePreviewGuard.begin({
        assetId: _0x5c6683,
        source: text,
        audioEl: _0x5e531a
      });
      if (_0x1a6cbf) {
        await attachMediaElementPlaybackSource(_0x5e531a, text, {
          preload: "auto",
          shouldAssign: () => storyCharacterVoicePreviewGuard.isCurrent(_0x3c4722)
        });
      }
      if (!storyCharacterVoicePreviewGuard.isCurrent(_0x3c4722)) {
        return;
      }
      if (_0x5e531a.ended) {
        _0x5e531a.currentTime = 0;
      }
      _0x333268 = _0x5c6683;
      _0xe25350();
      const _0x591bd5 = _0x5e531a.play?.();
      if (_0x591bd5 && typeof _0x591bd5.then === "function") {
        await _0x591bd5;
      }
      if (!storyCharacterVoicePreviewGuard.isCurrent(_0x3c4722)) {
        _0x5e531a.pause?.();
        return;
      }
      _0xe25350();
    } catch {
      if (_0x3c4722 && !storyCharacterVoicePreviewGuard.isCurrent(_0x3c4722)) {
        _0x5e531a?.pause?.();
        return;
      }
      storyCharacterVoicePreviewGuard.invalidate();
      _0x4473a1 = null;
      _0x312fef = "";
      _0x333268 = "";
      _0xe25350();
      showToast("声音参考播放失败。", "warn");
    }
  }
  async function _0x2f4683(_0x477cc5, _0x3f83c9) {
    const asset = findAsset(_0x477cc5);
    const storyCharacterVoiceHistory = normalizeStoryCharacterVoiceHistory(asset?.voiceReferenceHistory);
    const _0x181c24 = storyCharacterVoiceHistory[Math.trunc(Number(_0x3f83c9))];
    if (!_0x181c24) {
      showToast("历史音频不可用。", "warn");
      return;
    }
    await _0xcac470(_0x477cc5, _0x181c24);
  }
  function _0xc79034(_0x1ff167, _0x16bb30) {
    const asset = findAsset(_0x1ff167);
    if (!asset) {
      return;
    }
    const _0x4e011e = restoreStoryCharacterVoiceHistoryReference(asset, _0x16bb30);
    if (!_0x4e011e) {
      showToast("历史音频不可用。", "warn");
      return;
    }
    _0x32450a();
    schedulePersistence({
      immediate: true
    });
    render();
    showToast("已恢复历史声音参考。", "success");
  }
  function _0x448b51() {
    if (!_0x24ee22) {
      return;
    }
    windowObject.clearTimeout(_0x24ee22);
    _0x24ee22 = null;
  }
  function _0x1efad1(_0x56de17) {
    const asset = findAsset(_0x56de17);
    if (!asset || asset.kind !== "character") {
      showToast("当前角色不可用。", "warn");
      return;
    }
    _0x400a90.characterVoiceEditor = createStoryCharacterVoiceEditorDraft({
      asset: asset,
      data: _0x400a90.data
    });
    _0x400a90.characterVoicePanelMotion = "to-voice";
    render();
    schedulePersistence();
    _0x448b51();
    _0x24ee22 = windowObject.setTimeout(() => {
      if (_0x400a90.characterVoicePanelMotion === "to-voice") {
        _0x400a90.characterVoicePanelMotion = "";
        if (isEditorSurfaceActive()) {
          render();
        }
      }
      _0x24ee22 = null;
    }, 560);
  }
  function _0x431785() {
    if (!_0x400a90.characterVoiceEditor) {
      return;
    }
    _0x400a90.pendingCharacterVoiceAssetId = "";
    _0x400a90.characterVoicePanelMotion = "to-asset";
    render();
    _0x448b51();
    _0x24ee22 = windowObject.setTimeout(() => {
      if (_0x400a90.characterVoicePanelMotion === "to-asset") {
        _0x400a90.characterVoiceEditor = null;
        _0x400a90.characterVoicePanelMotion = "";
        schedulePersistence();
        if (isEditorSurfaceActive()) {
          render();
        }
      }
      _0x24ee22 = null;
    }, 560);
  }
  function _0x50b86b() {
    _0x448b51();
    _0x400a90.characterVoiceEditor = null;
    _0x400a90.characterVoicePanelMotion = "";
    _0x400a90.pendingCharacterVoiceAssetId = "";
  }
  async function _0x3b41d6({
    asset: _0x489f91,
    editor: _0x49fb49,
    installId = "",
    projectToken = createToken(),
    batch = null
  } = {}) {
    const storyCharacterVoiceWorkflow = getStoryCharacterVoiceWorkflow(_0x49fb49?.nodeData?.model);
    const storyBackgroundTaskId = buildStoryBackgroundTaskId("asset-voice", {
      assetId: _0x489f91?.id
    });
    start(projectToken, {
      id: storyBackgroundTaskId,
      type: "asset-voice",
      scope: {
        assetId: _0x489f91?.id
      },
      label: "生成" + (normalizeText(_0x489f91?.name) || "角色") + "声音",
      message: "正在等待声音生成结果",
      modelId: storyCharacterVoiceWorkflow?.key,
      provider: storyCharacterVoiceWorkflow?.provider,
      executionId: storyCharacterVoiceWorkflow?.executionId,
      batch: batch
    });
    try {
      const storyCharacterVoice = await generateStoryCharacterVoice({
        asset: _0x489f91,
        editor: _0x49fb49,
        installId: installId,
        onTaskMeta: ({
          taskId: _0x4e38b4,
          payload: _0x3ff85b,
          workflow: _0x2b0baa
        } = {}) => {
          const text = normalizeText(_0x4e38b4);
          if (!text || !isLive(projectToken)) {
            return;
          }
          const _0x177530 = Boolean(_0x2b0baa?.adapterType === "workflow" || ["runninghub", "runninghubwf"].includes(normalizeText(_0x3ff85b?.provider)));
          update(projectToken, storyBackgroundTaskId, {
            status: "running",
            message: "声音任务已提交，正在等待结果",
            resumable: _0x177530,
            remoteTaskId: text,
            resumePayload: sanitizeStoryTaskResumePayload(_0x3ff85b)
          });
        }
      });
      if (isLive(projectToken)) {
        finish(projectToken, storyBackgroundTaskId, {
          status: "succeeded",
          message: "角色声音生成完成"
        });
      }
      return storyCharacterVoice;
    } catch (error_4bf6ac) {
      if (isLive(projectToken)) {
        finish(projectToken, storyBackgroundTaskId, {
          status: "failed",
          message: "角色声音生成失败",
          error: error_4bf6ac?.message || "声音参考生成失败。"
        });
      }
      throw error_4bf6ac;
    }
  }
  async function _0x3d89f() {
    const characterVoiceEditor = _0x400a90.characterVoiceEditor;
    const asset = findAsset(characterVoiceEditor?.assetId);
    if (!characterVoiceEditor || !asset || isStoryAssetVoiceLoading(_0x400a90, asset.id)) {
      return;
    }
    const storyCharacterVoiceWorkflow = getStoryCharacterVoiceWorkflow(characterVoiceEditor.nodeData?.model);
    if (!storyCharacterVoiceWorkflow) {
      characterVoiceEditor.error = "当前没有可用的音频模型。";
      render();
      return;
    }
    if (storyCharacterVoiceWorkflow.vip === true) {
      const isModelAllowedBySubscription = windowObject?.isModelAllowedBySubscription;
      const _0x10dbe5 = typeof isModelAllowedBySubscription === "function" ? isModelAllowedBySubscription(storyCharacterVoiceWorkflow.key, storyCharacterVoiceWorkflow.provider) : true;
      if (!_0x10dbe5) {
        windowObject?.openSubscriptionDialog?.({
          modelId: storyCharacterVoiceWorkflow.key,
          provider: storyCharacterVoiceWorkflow.provider
        });
        return;
      }
    }
    const token = createToken();
    setStoryAssetVoiceGenerating(_0x400a90, asset.id, true);
    characterVoiceEditor.isGenerating = true;
    characterVoiceEditor.error = "";
    render();
    try {
      const _0x4a9aa8 = storyCharacterVoiceWorkflow.vip === true && typeof windowObject?.ensureSubscriptionInstallId === "function" ? await windowObject.ensureSubscriptionInstallId() : windowObject?.__aicInstallId || "";
      if (!isLive(token)) {
        return false;
      }
      const _0x3da4bd = await _0x3b41d6({
        asset: asset,
        editor: characterVoiceEditor,
        installId: _0x4a9aa8,
        projectToken: token
      });
      if (!isLive(token)) {
        return false;
      }
      if (!_0x3da4bd) {
        throw new Error("音频模型没有返回可用的声音结果。");
      }
      if (isCurrent(token)) {
        _0x32450a();
      }
      replaceStoryCharacterVoiceReference(asset, _0x3da4bd);
      characterVoiceEditor.error = "";
      schedulePersistence({
        immediate: true
      });
      showNavigableTaskResultToast("角色声音参考已生成。", "success", token, {
        step: 2,
        assetId: asset.id
      });
      return true;
    } catch (error_48e63c) {
      if (!isLive(token)) {
        return false;
      }
      characterVoiceEditor.error = error_48e63c?.message || "声音参考生成失败。";
      const _0x12574f = showTaskApiKeyError(error_48e63c, {
        provider: storyCharacterVoiceWorkflow.provider,
        modelId: storyCharacterVoiceWorkflow.key
      });
      if (!_0x12574f) {
        showTaskResultToast(characterVoiceEditor.error, "error", error_48e63c);
      }
      return false;
    } finally {
      if (isCurrent(token)) {
        setStoryAssetVoiceGenerating(_0x400a90, asset.id, false);
        characterVoiceEditor.isGenerating = false;
        render();
      }
    }
  }
  function _0x2d7504() {
    if (_0x502cf0) {
      return;
    }
    _0x502cf0 = true;
    _0x448b51();
    _0x32450a();
    _0x4473a1 = null;
    _0x312fef = "";
  }
  return Object.freeze({
    closeEditor: _0x431785,
    destroy: _0x2d7504,
    previewSelected: () => {
      const characterVoiceEditor = _0x400a90.characterVoiceEditor;
      const asset = findAsset(characterVoiceEditor?.assetId);
      if (!characterVoiceEditor || !asset) {
        throw new Error("请先选择角色声音");
      }
      return buildStoryCharacterVoicePayload({
        asset: asset,
        editor: characterVoiceEditor
      });
    },
    generateSelected: _0x3d89f,
    openEditor: _0x1efad1,
    playHistory: _0x2f4683,
    playPreview: _0xcac470,
    requestGeneration: _0x3b41d6,
    resetEditor: _0x50b86b,
    restoreHistory: _0xc79034,
    stopPreview: _0x32450a,
    syncPlayerUi: _0xe25350
  });
}
