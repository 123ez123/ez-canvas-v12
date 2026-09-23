import { getImageGenerationResultError, getSuccessfulImageGenerationItems, normalizeImageGenerationResult } from "../../components/aigenImage/imageGenerationResultRenderer.js";
import { resolveModelExecution } from "../../manifests/index.js";
import { resumeAsyncImageTask, resumeDreaminaImageTask, resumeRunningHubImageTask } from "../../../api/aiImageApi.js";
import { buildStoryBackgroundTaskId, getStoryBackgroundTasks } from "./storyBackgroundTasks.js";
import { ensureStoryAssetBaseAppearance, getStoryAssetAppearanceReferenceUrls, getStoryAssetAppearances, shouldGenerateStoryAssetBaseAppearanceFirst } from "./storyAssetAppearances.js";
import { buildStoryAssetGenerationPayload, isStoryAssetAppearanceLoading, setStoryAssetAppearanceGenerating, setStoryAssetVoiceGenerating } from "./storyAssetGenerationState.js";
import { createStoryAssetImageLocalization } from "./storyAssetImageOutputLocalization.js";
import { applyStoryCharacterAssetPromptPreset, applyStorySceneAssetPromptPreset } from "./storyAssetPromptPresets.js";
import { replaceStoryCharacterVoiceReference, resumeStoryCharacterVoice } from "./storyCharacterVoice.js";
import { sanitizeStoryTaskResumePayload } from "./storyProjectTaskToken.js";
function normalizeText(_0x4ef5a7) {
  return String(_0x4ef5a7 ?? "").trim();
}
export function createStoryAssetGenerationController({
  state: _0x3dd7fe,
  activeRecoveries: _0x39530e,
  activeExecutions: _0x472562,
  isWorkspaceDestroyed = () => false,
  hasImageGenerator = () => false,
  generateImage: _0x28be91,
  createProjectToken: _0x3cf4e7,
  createProjectTokenForData: _0x332595,
  isProjectTaskLive: _0x11ad47,
  isProjectTaskCurrent: _0x4e4bca,
  registerProjectData = () => {},
  waitForRecoveryManifest: _0x25d5aa,
  startBackgroundTask: _0x14bf72,
  updateBackgroundTask: _0x4d68c2,
  finishBackgroundTask: _0xfd2bd8,
  schedulePersistence = () => {},
  render = () => {},
  findAsset: _0x500484,
  getSelectedAppearance: _0x442f0d,
  showToast = () => {},
  showTaskApiKeyError = () => false,
  showTaskResultToast = () => {},
  notifyTaskResult = () => {},
  showNavigableTaskResultToast = () => {}
} = {}) {
  if (!_0x3dd7fe || !_0x39530e || !_0x472562) {
    throw new TypeError("Story asset generation requires state and recovery owners.");
  }
  if (typeof _0x28be91 !== "function" || typeof _0x3cf4e7 !== "function" || typeof _0x332595 !== "function" || typeof _0x11ad47 !== "function" || typeof _0x4e4bca !== "function" || typeof _0x25d5aa !== "function" || typeof _0x14bf72 !== "function" || typeof _0x4d68c2 !== "function" || typeof _0xfd2bd8 !== "function" || typeof _0x500484 !== "function" || typeof _0x442f0d !== "function") {
    throw new TypeError("Story asset generation requires task and asset adapters.");
  }
  const _0x1ebdd7 = (_0x23caf5, payload, _0x498a22 = {}) => {
    const text = normalizeText(_0x498a22.modelId) || _0x3dd7fe.models.image;
    const text2 = normalizeText(_0x498a22.provider) || _0x3dd7fe.imageProvider;
    const _0x53ae39 = _0x498a22.generationParams && typeof _0x498a22.generationParams === "object" ? _0x498a22.generationParams : _0x3dd7fe.imageGenerationParams;
    const text3 = normalizeText(_0x498a22.promptPresetId) || _0x3dd7fe.assetPromptPresetId;
    const text4 = normalizeText(_0x498a22.scenePromptPresetId) || _0x3dd7fe.sceneAssetPromptPresetId;
    const _0xedfea0 = _0x23caf5.kind === "character" ? applyStoryCharacterAssetPromptPreset(text3, payload.prompt) : _0x23caf5.kind === "scene" ? applyStorySceneAssetPromptPreset(text4, payload.prompt) : payload.prompt;
    const _0x379fc2 = Boolean(normalizeText(payload.referenceImageUrl));
    const storyAssetGenerationPayload = buildStoryAssetGenerationPayload({
      asset: {
        ...payload,
        prompt: _0xedfea0
      },
      modelId: text,
      provider: text2,
      generationParams: _0x53ae39,
      referenceImageUrls: getStoryAssetAppearanceReferenceUrls(_0x23caf5, payload),
      mapReferenceImageToImage2: _0x379fc2
    });
    return {
      payload: storyAssetGenerationPayload,
      execution: resolveModelExecution(storyAssetGenerationPayload.model, {
        providerHint: storyAssetGenerationPayload.provider
      })
    };
  };
  const _0x1be361 = (_0xc4e9df, _0x50d256, _0x3753cb) => {
    const imageGenerationResult = normalizeImageGenerationResult(_0x3753cb);
    const successfulImageGenerationItems = getSuccessfulImageGenerationItems(imageGenerationResult);
    const _0x5ea0d2 = successfulImageGenerationItems[0];
    const text = normalizeText(_0x5ea0d2?.imageUrl || _0x5ea0d2?.url || _0x5ea0d2?.sourceUrl || _0x5ea0d2?.thumbUrl);
    if (!text) {
      throw new Error(getImageGenerationResultError(imageGenerationResult) || "图像生成结果缺少可用图片");
    }
    _0x50d256.imageUrl = text;
    _0x50d256.generatedImage = {
      ..._0x5ea0d2
    };
    _0x50d256.generatedImages = successfulImageGenerationItems.map(_0x3a3aa7 => ({
      ..._0x3a3aa7
    }));
    _0x50d256.activeIndex = 0;
    _0x50d256.error = "";
    ensureStoryAssetBaseAppearance(_0xc4e9df);
    return _0x5ea0d2;
  };
  const _0x5a682a = (_0xbf7a52 = {}) => {
    const modelManifest = _0xbf7a52.execution?.modelManifest;
    const executionManifest = _0xbf7a52.execution?.executionManifest;
    return Boolean(executionManifest?.adapterType === "workflow" || modelManifest?.async === true || executionManifest?.extensions?.taskPolling);
  };
  const _0x4cfda6 = async (_0x4b6c3d, _0x574ed1, _0x5e6044 = {}) => {
    const _0xc0e662 = _0x1ebdd7(_0x4b6c3d, _0x574ed1, _0x5e6044);
    const projectToken = _0x5e6044.projectToken || _0x3cf4e7();
    const storyAssetImageLocalization = createStoryAssetImageLocalization({
      asset: _0x4b6c3d,
      appearance: _0x574ed1,
      projectToken: projectToken,
      isLive: _0x11ad47,
      applyResult: _0x1be361,
      onLocalized: () => schedulePersistence({
        immediate: true
      })
    });
    const storyBackgroundTaskId = buildStoryBackgroundTaskId("asset-image", {
      assetId: _0x4b6c3d?.id,
      appearanceId: _0x574ed1?.id
    });
    _0x14bf72(projectToken, {
      id: storyBackgroundTaskId,
      type: "asset-image",
      scope: {
        assetId: _0x4b6c3d?.id,
        appearanceId: _0x574ed1?.id
      },
      label: "生成" + (normalizeText(_0x4b6c3d?.name) || "素材") + "形象",
      message: "正在等待图片生成结果",
      modelId: _0xc0e662.payload?.model,
      provider: _0xc0e662.payload?.provider,
      providerProfileId: _0xc0e662.payload?.providerProfileId || _0xc0e662.payload?.rhProviderProfileId,
      executionId: _0xc0e662.execution?.executionManifest?.id,
      resumePayload: sanitizeStoryTaskResumePayload(_0xc0e662.payload),
      batch: _0x5e6044.batch
    });
    try {
      const _0x3c486e = _0x187858 => {
        const text = normalizeText(_0x187858);
        if (!text || !_0x11ad47(projectToken)) {
          return;
        }
        _0x4d68c2(projectToken, storyBackgroundTaskId, {
          status: "running",
          message: "图片任务已提交，正在等待结果",
          resumable: _0x5a682a(_0xc0e662),
          remoteTaskId: text,
          resumePayload: sanitizeStoryTaskResumePayload(_0xc0e662.payload)
        });
      };
      const _0x1fdacf = await _0x28be91(_0xc0e662.payload, {
        ...storyAssetImageLocalization.options,
        onTaskId: _0x3c486e,
        onTaskMeta: ({
          taskId: _0x2ffec8
        } = {}) => _0x3c486e(_0x2ffec8)
      });
      if (!_0x11ad47(projectToken)) {
        return false;
      }
      _0x1be361(_0x4b6c3d, _0x574ed1, _0x1fdacf);
      storyAssetImageLocalization.commitRemote();
      _0xfd2bd8(projectToken, storyBackgroundTaskId, {
        status: "succeeded",
        message: "素材图片生成完成"
      });
      return true;
    } catch (error_4a774c) {
      if (_0x11ad47(projectToken)) {
        _0xfd2bd8(projectToken, storyBackgroundTaskId, {
          status: "failed",
          message: "素材图片生成失败",
          error: error_4a774c?.getUserMessage?.() || error_4a774c?.message || "图像生成失败。"
        });
      }
      error_4a774c.storyAssetGenerationContext = _0xc0e662;
      throw error_4a774c;
    }
  };
  const _0xc716df = async (_0x44636f, _0x261cd1 = _0x3cf4e7()) => {
    const _0x568f47 = _0x261cd1.projectId + ":" + _0x44636f.id;
    if (_0x39530e.has(_0x568f47) || _0x472562.has(_0x568f47) || isWorkspaceDestroyed()) {
      return false;
    }
    _0x39530e.add(_0x568f47);
    _0x472562.add(_0x568f47);
    registerProjectData(_0x261cd1);
    if (_0x4e4bca(_0x261cd1)) {
      setStoryAssetAppearanceGenerating(_0x3dd7fe, _0x44636f.scope?.assetId, _0x44636f.scope?.appearanceId, true);
      if (_0x3dd7fe.view === "project" && _0x3dd7fe.step === 2) {
        render();
      }
    }
    try {
      const _0x4a283f = await _0x25d5aa({
        modelId: _0x44636f.modelId,
        provider: _0x44636f.provider
      });
      if (!_0x4a283f || !_0x11ad47(_0x261cd1)) {
        return false;
      }
      const _0x5cad83 = _0x261cd1.data?.assets?.find(_0x6fb4b8 => normalizeText(_0x6fb4b8?.id) === normalizeText(_0x44636f.scope?.assetId));
      const _0x5cf4f2 = getStoryAssetAppearances(_0x5cad83).find(_0x41a7b3 => normalizeText(_0x41a7b3?.id) === normalizeText(_0x44636f.scope?.appearanceId));
      if (!_0x5cad83 || !_0x5cf4f2) {
        throw new Error("素材图片任务对应的角色或形象已不存在。");
      }
      const storyAssetImageLocalization = createStoryAssetImageLocalization({
        asset: _0x5cad83,
        appearance: _0x5cf4f2,
        projectToken: _0x261cd1,
        isLive: _0x11ad47,
        applyResult: _0x1be361,
        onLocalized: () => schedulePersistence({
          immediate: true
        })
      });
      const _0x17b96c = {
        ...(_0x44636f.resumePayload && typeof _0x44636f.resumePayload === "object" ? _0x44636f.resumePayload : {}),
        model: _0x44636f.modelId,
        provider: _0x44636f.provider
      };
      const modelExecution = resolveModelExecution(_0x44636f.modelId, {
        providerHint: _0x44636f.provider
      });
      let _0x14bfd0 = null;
      if (_0x44636f.provider === "dreamina") {
        _0x14bfd0 = await resumeDreaminaImageTask(_0x44636f.remoteTaskId, _0x17b96c, storyAssetImageLocalization.options);
      } else if (modelExecution?.executionManifest?.adapterType === "workflow" || ["runninghub", "runninghubwf"].includes(_0x44636f.provider)) {
        _0x14bfd0 = await resumeRunningHubImageTask(_0x44636f.remoteTaskId, _0x17b96c, storyAssetImageLocalization.options);
      } else {
        _0x14bfd0 = await resumeAsyncImageTask(_0x44636f.remoteTaskId, _0x17b96c, storyAssetImageLocalization.options);
      }
      if (!_0x11ad47(_0x261cd1)) {
        return false;
      }
      _0x1be361(_0x5cad83, _0x5cf4f2, _0x14bfd0);
      storyAssetImageLocalization.commitRemote();
      _0xfd2bd8(_0x261cd1, _0x44636f.id, {
        status: "succeeded",
        message: "素材图片任务已恢复并生成完成"
      });
      schedulePersistence({
        immediate: true
      });
      if (_0x4e4bca(_0x261cd1) && _0x3dd7fe.view === "project" && _0x3dd7fe.step === 2) {
        render();
      }
      showNavigableTaskResultToast("素材图片任务已恢复并生成完成。", "success", _0x261cd1, {
        step: 2,
        assetId: _0x44636f.scope?.assetId
      });
      return true;
    } catch (error_268f36) {
      if (!_0x11ad47(_0x261cd1)) {
        return false;
      }
      _0xfd2bd8(_0x261cd1, _0x44636f.id, {
        status: "failed",
        message: "素材图片任务恢复失败",
        error: error_268f36?.message || "素材图片任务恢复失败。"
      });
      showTaskResultToast(error_268f36?.message || "素材图片任务恢复失败。", "error", error_268f36);
      return false;
    } finally {
      _0x39530e.delete(_0x568f47);
      _0x472562.delete(_0x568f47);
      if (_0x4e4bca(_0x261cd1)) {
        setStoryAssetAppearanceGenerating(_0x3dd7fe, _0x44636f.scope?.assetId, _0x44636f.scope?.appearanceId, false);
        if (_0x3dd7fe.view === "project" && _0x3dd7fe.step === 2) {
          render();
        }
      }
    }
  };
  const _0x5b6167 = async (_0x22fd8a, _0x5f3f07 = _0x3cf4e7()) => {
    const _0x30381e = _0x5f3f07.projectId + ":" + _0x22fd8a.id;
    if (_0x39530e.has(_0x30381e) || _0x472562.has(_0x30381e) || isWorkspaceDestroyed()) {
      return false;
    }
    _0x39530e.add(_0x30381e);
    _0x472562.add(_0x30381e);
    registerProjectData(_0x5f3f07);
    if (_0x4e4bca(_0x5f3f07)) {
      setStoryAssetVoiceGenerating(_0x3dd7fe, _0x22fd8a.scope?.assetId, true);
      if (_0x3dd7fe.view === "project" && _0x3dd7fe.step === 2) {
        render();
      }
    }
    try {
      const _0x47b37c = await _0x25d5aa({
        modelId: _0x22fd8a.modelId,
        provider: _0x22fd8a.provider
      });
      if (!_0x47b37c || !_0x11ad47(_0x5f3f07)) {
        return false;
      }
      const _0x45b560 = _0x5f3f07.data?.assets?.find(_0x959ecb => normalizeText(_0x959ecb?.id) === normalizeText(_0x22fd8a.scope?.assetId));
      if (!_0x45b560) {
        throw new Error("角色声音任务对应的角色已不存在。");
      }
      const _0x2b2874 = await resumeStoryCharacterVoice({
        asset: _0x45b560,
        taskId: _0x22fd8a.remoteTaskId,
        payload: _0x22fd8a.resumePayload || {}
      });
      if (!_0x2b2874 || !_0x11ad47(_0x5f3f07)) {
        return false;
      }
      replaceStoryCharacterVoiceReference(_0x45b560, _0x2b2874);
      _0xfd2bd8(_0x5f3f07, _0x22fd8a.id, {
        status: "succeeded",
        message: "角色声音任务已恢复并生成完成"
      });
      schedulePersistence({
        immediate: true
      });
      if (_0x4e4bca(_0x5f3f07) && _0x3dd7fe.view === "project" && _0x3dd7fe.step === 2) {
        render();
      }
      showNavigableTaskResultToast("角色声音任务已恢复并生成完成。", "success", _0x5f3f07, {
        step: 2,
        assetId: _0x22fd8a.scope?.assetId
      });
      return true;
    } catch (error_22b7f9) {
      if (!_0x11ad47(_0x5f3f07)) {
        return false;
      }
      _0xfd2bd8(_0x5f3f07, _0x22fd8a.id, {
        status: "failed",
        message: "角色声音任务恢复失败",
        error: error_22b7f9?.message || "角色声音任务恢复失败。"
      });
      showTaskResultToast(error_22b7f9?.message || "角色声音任务恢复失败。", "error", error_22b7f9);
      return false;
    } finally {
      _0x39530e.delete(_0x30381e);
      _0x472562.delete(_0x30381e);
      if (_0x4e4bca(_0x5f3f07)) {
        setStoryAssetVoiceGenerating(_0x3dd7fe, _0x22fd8a.scope?.assetId, false);
        if (normalizeText(_0x3dd7fe.characterVoiceEditor?.assetId) === normalizeText(_0x22fd8a.scope?.assetId)) {
          _0x3dd7fe.characterVoiceEditor.isGenerating = false;
        }
        if (_0x3dd7fe.view === "project" && _0x3dd7fe.step === 2) {
          render();
        }
      }
    }
  };
  const _0x44e6b5 = (_0x2ba814 = _0x3dd7fe.data) => {
    const _0x506af1 = _0x332595(_0x2ba814);
    const _0x4158f0 = getStoryBackgroundTasks(_0x2ba814).filter(response_195aaf => ["asset-image", "asset-voice"].includes(response_195aaf.type) && response_195aaf.resumable && response_195aaf.remoteTaskId && ["queued", "submitting", "pending", "running", "recovering"].includes(response_195aaf.status));
    _0x4158f0.forEach(_0x7c26ec => {
      if (_0x7c26ec.type === "asset-voice") {
        _0x5b6167(_0x7c26ec, _0x506af1);
      } else {
        _0xc716df(_0x7c26ec, _0x506af1);
      }
    });
    return _0x4158f0.length;
  };
  const _0x4de423 = (_0x31b51d, {
    showFallbackToast = true
  } = {}) => {
    const storyAssetGenerationContext = _0x31b51d?.storyAssetGenerationContext || {};
    const _0x41d6be = showTaskApiKeyError(_0x31b51d, {
      providerId: storyAssetGenerationContext.payload?.provider || _0x3dd7fe.imageProvider,
      model: storyAssetGenerationContext.payload?.model || _0x3dd7fe.models.image,
      adapterType: storyAssetGenerationContext.execution?.executionManifest?.adapterType || ""
    });
    if (!_0x41d6be && showFallbackToast) {
      showTaskResultToast(_0x31b51d?.getUserMessage?.() || _0x31b51d?.message || "图像生成失败，请稍后重试。", "error", _0x31b51d);
    } else if (!_0x41d6be) {
      notifyTaskResult(null, _0x31b51d?.getUserMessage?.() || _0x31b51d?.message || "图像生成失败，请稍后重试。", "error", {
        details: _0x31b51d
      });
    }
    return _0x41d6be;
  };
  const _0x45a684 = async () => {
    const _0x33fd87 = _0x500484(_0x3dd7fe.selectedAssetId);
    const _0x1d87de = _0x33fd87 ? _0x442f0d(_0x3dd7fe, _0x33fd87) : null;
    if (!_0x33fd87 || !_0x1d87de || _0x33fd87.isLibraryAsset || isStoryAssetAppearanceLoading(_0x3dd7fe, _0x33fd87.id, _0x1d87de.id)) {
      return;
    }
    if (!normalizeText(_0x1d87de.prompt)) {
      showToast("请先填写提示词。", "warn");
      return;
    }
    if (shouldGenerateStoryAssetBaseAppearanceFirst(_0x33fd87, _0x1d87de)) {
      showToast("请先生成基础形象，再生成其他形象。", "warn");
      return;
    }
    if (!hasImageGenerator()) {
      showToast("图像生成服务尚未初始化。", "error");
      return;
    }
    const _0x36e664 = _0x3cf4e7();
    setStoryAssetAppearanceGenerating(_0x3dd7fe, _0x33fd87.id, _0x1d87de.id, true);
    _0x1d87de.error = "";
    render();
    try {
      await _0x4cfda6(_0x33fd87, _0x1d87de, {
        projectToken: _0x36e664
      });
      if (!_0x11ad47(_0x36e664)) {
        return false;
      }
      showNavigableTaskResultToast("当前形象已生成。", "success", _0x36e664, {
        step: 2,
        assetId: _0x33fd87.id
      });
      schedulePersistence({
        immediate: true
      });
      return true;
    } catch (error_886ef7) {
      if (!_0x11ad47(_0x36e664)) {
        return false;
      }
      _0x1d87de.error = error_886ef7?.getUserMessage?.() || error_886ef7?.message || "生成失败";
      _0x4de423(error_886ef7);
      return false;
    } finally {
      if (_0x4e4bca(_0x36e664)) {
        setStoryAssetAppearanceGenerating(_0x3dd7fe, _0x33fd87.id, _0x1d87de.id, false);
        render();
      }
    }
  };
  return Object.freeze({
    previewSelected: () => {
      const _0xec20cf = _0x500484(_0x3dd7fe.selectedAssetId);
      const _0x3ce1fc = _0xec20cf ? _0x442f0d(_0x3dd7fe, _0xec20cf) : null;
      if (!_0xec20cf || !_0x3ce1fc) {
        throw new Error("请先选择素材形象");
      }
      return _0x1ebdd7(_0xec20cf, _0x3ce1fc);
    },
    applyImageResult: _0x1be361,
    canResumeImageTask: _0x5a682a,
    generateSelected: _0x45a684,
    getAppearanceGenerationContext: _0x1ebdd7,
    requestAppearanceImage: _0x4cfda6,
    resumeImageTask: _0xc716df,
    resumePersistedTasks: _0x44e6b5,
    resumeVoiceTask: _0x5b6167,
    showGenerationError: _0x4de423
  });
}
