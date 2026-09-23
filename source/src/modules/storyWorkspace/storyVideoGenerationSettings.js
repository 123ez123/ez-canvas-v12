import { resolveModelExecution, resolveModelProvider, sanitizeModelUiSchemaParams } from "../../manifests/index.js";
import { getFixedInputSlotConfigFromManifest, shouldHideFixedInputSlots } from "../fixedInputAssetRefs.js";
import { resolveModelProviderProfileId } from "../modelProviderProfileSelection.js";
import { normalizeStoryAspectRatio } from "./storyProjectPlanning.js";
import { normalizeStoryPromptMode, resolveStoryPromptModeDefaultVideoModelId } from "./storyPromptModes.js";
import { isStoryWorkspaceModelVisible, resolveStoryWorkspaceModelId } from "./storyWorkspaceModelCatalog.js";
const STORY_VIDEO_REFERENCE_DEFAULT_MODE_FIELDS = Object.freeze({
  "apimart/wan3.0": "generation_type",
  "apimart/minimax-h3": "apimart_minimax_h3_mode",
  "minimax/hailuo-h3": "minimax_h3_mode",
  "runninghub-model/hailuo-h3": "rh_hailuo_h3_mode",
  "runninghub/2084286867645755393": "rh_hailuo_h3_mode"
});
function normalizeText(_0x1ad9b1) {
  return String(_0x1ad9b1 || "").trim();
}
export function resolveStoryVideoProvider(_0x1a06dc, _0x44c654 = "") {
  return resolveModelProvider(_0x1a06dc, "", {
    allowProviderHint: false,
    allowPrefixInference: false
  }) || resolveModelProvider(_0x1a06dc, _0x44c654);
}
export function resolveStoryPromptModeForVideoModel(_0x58a67b, _0x23322f = "seedance-2.0") {
  const modelExecution = resolveModelExecution(_0x58a67b);
  return normalizeStoryPromptMode(modelExecution?.modelManifest?.extensions?.storyWorkspace?.promptMode || _0x23322f, {
    allowDeveloperModes: true
  });
}
export function syncStoryPromptModeForVideoModel(_0x36bc14 = {}, _0x302ec4 = _0x36bc14?.models?.video, _0x4e6846 = null) {
  const _0x300f06 = rememberStoryEpisodeVideoModelSelection(_0x4e6846, _0x302ec4);
  const project = _0x36bc14?.data?.project;
  if (!project || typeof project !== "object") {
    return _0x300f06;
  }
  const storyPromptMode = normalizeStoryPromptMode(project?.planning?.promptMode, {
    allowDeveloperModes: true
  });
  const storyPromptModeForVideoModel = resolveStoryPromptModeForVideoModel(_0x302ec4, storyPromptMode);
  if (storyPromptModeForVideoModel === storyPromptMode) {
    return _0x300f06;
  }
  project.planning = {
    ...(project.planning || {}),
    promptMode: storyPromptModeForVideoModel
  };
  return true;
}
function getStoryVideoDurationSchemaField(_0x16f6e1) {
  const modelExecution = resolveModelExecution(_0x16f6e1);
  const _0x5d53d0 = Array.isArray(modelExecution?.modelManifest?.uiSchema?.fields) ? modelExecution.modelManifest.uiSchema.fields : [];
  return _0x5d53d0.find(_0x4179ed => normalizeText(_0x4179ed?.id) === "duration") || null;
}
function normalizeDurationSeconds(_0xd70004) {
  const _0x2ff812 = String(_0xd70004 ?? "").match(/\d+(?:\.\d+)?/);
  const _0x550f26 = Number(_0x2ff812?.[0]);
  if (Number.isFinite(_0x550f26) && _0x550f26 > 0) {
    return Number(_0x550f26.toFixed(1));
  } else {
    return 0;
  }
}
export function resolveStoryVideoGenerationDurationSeconds(_0x25a0d2, _0x4a4d24 = {}) {
  const storyVideoDurationSchemaField = getStoryVideoDurationSchemaField(_0x25a0d2);
  if (!storyVideoDurationSchemaField?.id) {
    return 0;
  }
  const storyVideoGenerationParams = normalizeStoryVideoGenerationParams(_0x25a0d2, _0x4a4d24);
  return normalizeDurationSeconds(storyVideoGenerationParams[storyVideoDurationSchemaField.id]);
}
export function applyStoryVideoGenerationDurationSeconds(_0x3e9c4c, _0x184578 = {}, _0x16bff2 = 0) {
  const storyVideoDurationSchemaField = getStoryVideoDurationSchemaField(_0x3e9c4c);
  const storyVideoGenerationParams = normalizeStoryVideoGenerationParams(_0x3e9c4c, _0x184578);
  const durationSeconds = normalizeDurationSeconds(_0x16bff2);
  if (!storyVideoDurationSchemaField?.id || !durationSeconds) {
    return storyVideoGenerationParams;
  }
  const _0x457f05 = Number(resolveStoryVideoClipDurationConstraints(_0x3e9c4c)?.maxSeconds) || 0;
  const _0x1b2f58 = _0x457f05 > 0 ? Math.min(durationSeconds, _0x457f05) : durationSeconds;
  return normalizeStoryVideoGenerationParams(_0x3e9c4c, {
    ...storyVideoGenerationParams,
    [storyVideoDurationSchemaField.id]: _0x1b2f58
  });
}
export function getStoryClipVideoGenerationDurationOverride(_0x326835 = {}) {
  return normalizeDurationSeconds(_0x326835?.videoGenerationDurationSec);
}
export function resolveStoryVideoInitialGenerationDurationSeconds(_0x5abba2, _0x535d9e = 0) {
  const storyVideoDurationSchemaField = getStoryVideoDurationSchemaField(_0x5abba2);
  const durationSeconds = normalizeDurationSeconds(_0x535d9e);
  if (!storyVideoDurationSchemaField?.id || !durationSeconds) {
    return 0;
  }
  const storyVideoClipDurationConstraints = resolveStoryVideoClipDurationConstraints(_0x5abba2);
  const _0x2e73c0 = Array.isArray(storyVideoClipDurationConstraints?.allowedSeconds) ? storyVideoClipDurationConstraints.allowedSeconds : [];
  if (_0x2e73c0.length) {
    return _0x2e73c0.find(_0x5281f9 => _0x5281f9 >= durationSeconds) || _0x2e73c0.at(-1) || 0;
  }
  const _0xd0b463 = Number(storyVideoClipDurationConstraints?.minSeconds) || 0;
  const _0x25624a = Number(storyVideoClipDurationConstraints?.maxSeconds) || 0;
  const _0x561e83 = Number(storyVideoClipDurationConstraints?.stepSeconds) || 0;
  let _0x11bd5b = Math.max(_0xd0b463, durationSeconds);
  if (_0x561e83 > 0) {
    const _0xa1bbb0 = _0xd0b463 || 0;
    _0x11bd5b = _0xa1bbb0 + Math.ceil((_0x11bd5b - _0xa1bbb0 - 1e-9) / _0x561e83) * _0x561e83;
  }
  if (_0x25624a > 0) {
    _0x11bd5b = Math.min(_0x11bd5b, _0x25624a);
  }
  return normalizeDurationSeconds(_0x11bd5b);
}
export function initializeStoryClipVideoGenerationDuration(_0x157e78, _0x40d814) {
  if (!_0x157e78 || typeof _0x157e78 !== "object") {
    return false;
  }
  if (getStoryClipVideoGenerationDurationOverride(_0x157e78)) {
    return false;
  }
  const durationSeconds = normalizeDurationSeconds(_0x157e78.durationSec || _0x157e78.durationSeconds || _0x157e78.duration);
  const storyVideoInitialGenerationDurationSeconds = resolveStoryVideoInitialGenerationDurationSeconds(_0x40d814, durationSeconds);
  if (!storyVideoInitialGenerationDurationSeconds) {
    return false;
  }
  _0x157e78.videoGenerationDurationSec = storyVideoInitialGenerationDurationSeconds;
  return true;
}
export function initializeStoryEpisodeVideoGenerationDurations(_0x3caa5d, _0x3f9b8b) {
  if (!_0x3caa5d || typeof _0x3caa5d !== "object") {
    return 0;
  }
  return (Array.isArray(_0x3caa5d.clips) ? _0x3caa5d.clips : []).reduce((_0x568c20, _0x597d0e) => _0x568c20 + Number(initializeStoryClipVideoGenerationDuration(_0x597d0e, _0x3f9b8b)), 0);
}
export function setStoryClipVideoGenerationDurationOverride(_0x1d7d78, _0x37238e) {
  if (!_0x1d7d78 || typeof _0x1d7d78 !== "object") {
    return false;
  }
  const durationSeconds = normalizeDurationSeconds(_0x37238e);
  const storyClipVideoGenerationDurationOverride = getStoryClipVideoGenerationDurationOverride(_0x1d7d78);
  if (!durationSeconds) {
    delete _0x1d7d78.videoGenerationDurationSec;
  } else {
    _0x1d7d78.videoGenerationDurationSec = durationSeconds;
  }
  return storyClipVideoGenerationDurationOverride !== getStoryClipVideoGenerationDurationOverride(_0x1d7d78);
}
export function resolveStoryClipVideoGenerationParams(_0x21419e, _0x33a234, _0x20b573 = {}) {
  const storyClipVideoGenerationDurationOverride = getStoryClipVideoGenerationDurationOverride(_0x21419e);
  if (storyClipVideoGenerationDurationOverride) {
    return applyStoryVideoGenerationDurationSeconds(_0x33a234, _0x20b573, storyClipVideoGenerationDurationOverride);
  } else {
    return normalizeStoryVideoGenerationParams(_0x33a234, _0x20b573);
  }
}
export function resolveStoryClipVideoGenerationDurationSeconds(_0x55f2da, _0xeb0dd, _0x378650 = {}) {
  return resolveStoryVideoGenerationDurationSeconds(_0xeb0dd, resolveStoryClipVideoGenerationParams(_0x55f2da, _0xeb0dd, _0x378650)) || normalizeDurationSeconds(_0x55f2da?.durationSec || _0x55f2da?.durationSeconds || _0x55f2da?.duration);
}
export function formatStoryClipVideoGenerationDuration(_0x2638a2, _0x60b71d, _0x5dafec = {}) {
  const storyClipVideoGenerationDurationSeconds = resolveStoryClipVideoGenerationDurationSeconds(_0x2638a2, _0x60b71d, _0x5dafec);
  if (storyClipVideoGenerationDurationSeconds) {
    return storyClipVideoGenerationDurationSeconds.toFixed(1) + "s";
  } else {
    return "--";
  }
}
export function reconcileStoryClipVideoGenerationDurationChange({
  clip: _0x52446e,
  previousModelId = "",
  modelId = previousModelId,
  previousGenerationParams = {},
  nextGenerationParams = {},
  generationParamsChanged = false,
  modelChanged = false
} = {}) {
  const storyVideoGenerationParams = normalizeStoryVideoGenerationParams(previousModelId, previousGenerationParams);
  let storyVideoGenerationParams2 = normalizeStoryVideoGenerationParams(modelId, nextGenerationParams);
  if (!_0x52446e || modelChanged) {
    return {
      generationParams: storyVideoGenerationParams2,
      durationChanged: false,
      overrideChanged: false
    };
  }
  const storyVideoGenerationDurationSeconds = resolveStoryVideoGenerationDurationSeconds(previousModelId, storyVideoGenerationParams);
  const storyClipVideoGenerationDurationSeconds = resolveStoryClipVideoGenerationDurationSeconds(_0x52446e, previousModelId, storyVideoGenerationParams);
  const storyVideoGenerationDurationSeconds2 = resolveStoryVideoGenerationDurationSeconds(modelId, storyVideoGenerationParams2);
  const _0x2d9ba3 = Boolean(getStoryClipVideoGenerationDurationOverride(_0x52446e));
  const _0x557ac1 = Boolean(generationParamsChanged) && storyVideoGenerationDurationSeconds2 > 0 && storyVideoGenerationDurationSeconds2 !== storyClipVideoGenerationDurationSeconds;
  const _0x54d8e9 = _0x557ac1 ? setStoryClipVideoGenerationDurationOverride(_0x52446e, storyVideoGenerationDurationSeconds2) : false;
  if (storyVideoGenerationDurationSeconds > 0 && (_0x557ac1 || _0x2d9ba3 || getStoryClipVideoGenerationDurationOverride(_0x52446e))) {
    storyVideoGenerationParams2 = applyStoryVideoGenerationDurationSeconds(modelId, storyVideoGenerationParams2, storyVideoGenerationDurationSeconds);
  }
  return {
    generationParams: storyVideoGenerationParams2,
    durationChanged: _0x557ac1,
    overrideChanged: _0x54d8e9
  };
}
function getStoryVideoAspectRatioSchemaField(_0x476802) {
  const modelExecution = resolveModelExecution(_0x476802);
  const _0x34323f = Array.isArray(modelExecution?.modelManifest?.uiSchema?.fields) ? modelExecution.modelManifest.uiSchema.fields : [];
  return _0x34323f.find(_0x27c7d6 => normalizeText(_0x27c7d6?.id) === "aspectRatio" || normalizeText(_0x27c7d6?.displayRole) === "aspectRatio") || null;
}
function getStoryVideoSchemaOptionValues(_0x229c90) {
  return (Array.isArray(_0x229c90?.options) ? _0x229c90.options : []).map(_0x16d2f7 => normalizeText(_0x16d2f7 && typeof _0x16d2f7 === "object" ? _0x16d2f7.value : _0x16d2f7)).filter(Boolean);
}
export function resolveStoryVideoClipDurationConstraints(_0x1a6980) {
  const storyVideoDurationSchemaField = getStoryVideoDurationSchemaField(_0x1a6980);
  if (!storyVideoDurationSchemaField) {
    return null;
  }
  const _0x462cab = [...new Set((Array.isArray(storyVideoDurationSchemaField.options) ? storyVideoDurationSchemaField.options : []).map(_0x5d9825 => Number(_0x5d9825 && typeof _0x5d9825 === "object" ? _0x5d9825.value : _0x5d9825)).filter(_0x31bed0 => Number.isFinite(_0x31bed0) && _0x31bed0 > 0))].sort((_0x4fe60b, _0x40e44f) => _0x4fe60b - _0x40e44f);
  const _0x27239f = Number(storyVideoDurationSchemaField.min);
  const _0x1cf4b8 = Number(storyVideoDurationSchemaField.max);
  const _0x45e1de = Number(storyVideoDurationSchemaField.step);
  const _0x5bdbf7 = {
    minSeconds: Number.isFinite(_0x27239f) && _0x27239f > 0 ? _0x27239f : _0x462cab[0] || 0,
    maxSeconds: Number.isFinite(_0x1cf4b8) && _0x1cf4b8 > 0 ? _0x1cf4b8 : _0x462cab.at(-1) || 0,
    stepSeconds: Number.isFinite(_0x45e1de) && _0x45e1de > 0 ? _0x45e1de : 0,
    allowedSeconds: _0x462cab
  };
  if (_0x5bdbf7.minSeconds || _0x5bdbf7.maxSeconds || _0x5bdbf7.allowedSeconds.length) {
    return _0x5bdbf7;
  } else {
    return null;
  }
}
export function getStoryVideoFixedInputVisibilityKey(_0x3e2116, _0x452e33 = "", _0x57e286 = {}) {
  const modelExecution = resolveModelExecution(_0x3e2116, {
    providerHint: _0x452e33
  });
  const fixedInputSlotConfigFromManifest = getFixedInputSlotConfigFromManifest({
    model: _0x3e2116,
    provider: _0x452e33,
    generationParams: _0x57e286
  }, {
    manifest: modelExecution?.modelManifest || null
  });
  if (shouldHideFixedInputSlots(fixedInputSlotConfigFromManifest)) {
    return "";
  }
  return normalizeText(fixedInputSlotConfigFromManifest?.visibilityLayoutKey);
}
export function applyStoryVideoInitialModeDefault(_0x26f556, _0x3cc7b6 = {}) {
  const storyVideoInitialGenerationDefaults = getStoryVideoInitialGenerationDefaults(_0x26f556);
  if (!Object.keys(storyVideoInitialGenerationDefaults).length) {
    return _0x3cc7b6;
  }
  return {
    ...(_0x3cc7b6 && typeof _0x3cc7b6 === "object" ? _0x3cc7b6 : {}),
    ...storyVideoInitialGenerationDefaults
  };
}
function getStoryVideoInitialGenerationDefaults(_0x589629) {
  const _0x315027 = STORY_VIDEO_REFERENCE_DEFAULT_MODE_FIELDS[_0x589629];
  const modelExecution = resolveModelExecution(_0x589629);
  const defaultGenerationParams = modelExecution?.modelManifest?.extensions?.storyWorkspace?.defaultGenerationParams;
  return {
    ...(_0x315027 ? {
      [_0x315027]: "reference"
    } : {}),
    ...(defaultGenerationParams && typeof defaultGenerationParams === "object" && !Array.isArray(defaultGenerationParams) ? defaultGenerationParams : {})
  };
}
export function normalizeStoryVideoGenerationParams(_0x4b4101, _0x586648 = {}) {
  const _0x4f4c1e = _0x586648 && typeof _0x586648 === "object" ? _0x586648 : {};
  const storyVideoInitialGenerationDefaults = getStoryVideoInitialGenerationDefaults(_0x4b4101);
  const _0x9f0c75 = Object.keys(storyVideoInitialGenerationDefaults).some(_0x1bad62 => !Object.hasOwn(_0x4f4c1e, _0x1bad62)) ? {
    ...storyVideoInitialGenerationDefaults,
    ..._0x4f4c1e
  } : _0x4f4c1e;
  return sanitizeModelUiSchemaParams(_0x4b4101, _0x9f0c75, {
    includeDefaults: true
  });
}
export function applyStoryAspectRatioToVideoGenerationParams(_0x5cdbd2, _0x3eab50 = {}, _0x732cdc = "16:9") {
  const storyVideoAspectRatioSchemaField = getStoryVideoAspectRatioSchemaField(_0x5cdbd2);
  const storyVideoGenerationParams = normalizeStoryVideoGenerationParams(_0x5cdbd2, _0x3eab50);
  if (!storyVideoAspectRatioSchemaField?.id) {
    return storyVideoGenerationParams;
  }
  const storyAspectRatio = normalizeStoryAspectRatio(_0x732cdc);
  const storyVideoSchemaOptionValues = getStoryVideoSchemaOptionValues(storyVideoAspectRatioSchemaField);
  if (storyVideoSchemaOptionValues.length && !storyVideoSchemaOptionValues.includes(storyAspectRatio)) {
    return storyVideoGenerationParams;
  }
  return normalizeStoryVideoGenerationParams(_0x5cdbd2, {
    ...storyVideoGenerationParams,
    [storyVideoAspectRatioSchemaField.id]: storyAspectRatio
  });
}
export function seedStoryAspectRatioInVideoGenerationParams(_0x2a29c1, _0x2f386f = {}, _0x358dae = "16:9") {
  const storyVideoAspectRatioSchemaField = getStoryVideoAspectRatioSchemaField(_0x2a29c1);
  const storyVideoGenerationParams = normalizeStoryVideoGenerationParams(_0x2a29c1, _0x2f386f);
  if (!storyVideoAspectRatioSchemaField?.id) {
    return storyVideoGenerationParams;
  }
  const text = normalizeText(_0x2f386f?.[storyVideoAspectRatioSchemaField.id]);
  const storyVideoSchemaOptionValues = getStoryVideoSchemaOptionValues(storyVideoAspectRatioSchemaField);
  if (text && (!storyVideoSchemaOptionValues.length || storyVideoSchemaOptionValues.includes(text))) {
    return storyVideoGenerationParams;
  }
  return applyStoryAspectRatioToVideoGenerationParams(_0x2a29c1, storyVideoGenerationParams, _0x358dae);
}
export function recoverUnavailableStoryVideoModelState(_0x99f216 = {}, {
  clip = null
} = {}) {
  const text = normalizeText(_0x99f216.models?.video);
  const text2 = normalizeText(_0x99f216.videoProvider);
  const modelExecution2 = resolveModelExecution(text) || resolveModelExecution(text, {
    providerHint: text2
  });
  if (modelExecution2?.modelManifest?.kind === "video" && modelExecution2?.executionManifest?.kind === "video" && isStoryWorkspaceModelVisible("video", modelExecution2.modelManifest)) {
    const text3 = normalizeText(modelExecution2.modelManifest.provider);
    if (text3 && text3 !== text2) {
      _0x99f216.videoProvider = text3;
      return true;
    }
    return false;
  }
  const storyWorkspaceModelId = resolveStoryWorkspaceModelId("video");
  const modelExecution = resolveModelExecution(storyWorkspaceModelId);
  if (!storyWorkspaceModelId || modelExecution?.modelManifest?.kind !== "video" || modelExecution?.executionManifest?.kind !== "video") {
    return false;
  }
  const _0xe97d1d = _0x99f216.videoGenerationParamsByModel && typeof _0x99f216.videoGenerationParamsByModel === "object" ? _0x99f216.videoGenerationParamsByModel : {};
  const _0x270a0e = _0xe97d1d[storyWorkspaceModelId] && typeof _0xe97d1d[storyWorkspaceModelId] === "object" ? _0xe97d1d[storyWorkspaceModelId] : {};
  const storyVideoGenerationParams = normalizeStoryVideoGenerationParams(storyWorkspaceModelId, seedStoryAspectRatioInVideoGenerationParams(storyWorkspaceModelId, _0x270a0e, _0x99f216.data?.project?.aspectRatio), {
    clip: clip
  });
  _0x99f216.models = {
    ...(_0x99f216.models || {}),
    video: storyWorkspaceModelId
  };
  _0x99f216.videoProvider = normalizeText(modelExecution.modelManifest.provider);
  _0x99f216.videoProviderProfileId = resolveModelProviderProfileId({
    model: storyWorkspaceModelId,
    providerProfileId: "",
    providerProfileIdByModel: _0x99f216.videoProviderProfileIdByModel
  });
  _0x99f216.videoGenerationParams = storyVideoGenerationParams;
  _0x99f216.videoGenerationParamsByModel = {
    ..._0xe97d1d,
    [storyWorkspaceModelId]: {
      ...storyVideoGenerationParams
    }
  };
  return true;
}
export function applyStoryPromptModeVideoModelDefault(_0x36e63b = {}, _0x1e48b4 = "seedance-2.0") {
  const storyPromptModeDefaultVideoModelId = resolveStoryPromptModeDefaultVideoModelId(_0x1e48b4);
  return applyStoryVideoModelDefault(_0x36e63b, storyPromptModeDefaultVideoModelId);
}
export function applyStoryVideoModelDefault(_0x29f47d = {}, _0x205de4 = "") {
  if (!normalizeText(_0x205de4)) {
    return false;
  }
  const storyWorkspaceModelId = resolveStoryWorkspaceModelId("video", _0x205de4);
  if (!storyWorkspaceModelId || storyWorkspaceModelId !== _0x205de4) {
    return false;
  }
  const modelExecution = resolveModelExecution(storyWorkspaceModelId);
  if (modelExecution?.modelManifest?.kind !== "video" || modelExecution?.executionManifest?.kind !== "video") {
    return false;
  }
  const _0x27cc89 = _0x29f47d.videoGenerationParamsByModel && typeof _0x29f47d.videoGenerationParamsByModel === "object" ? _0x29f47d.videoGenerationParamsByModel : {};
  const _0x7b2c86 = _0x27cc89[storyWorkspaceModelId] && typeof _0x27cc89[storyWorkspaceModelId] === "object" ? _0x27cc89[storyWorkspaceModelId] : {};
  const storyAspectRatioToVideoGenerationParams = applyStoryAspectRatioToVideoGenerationParams(storyWorkspaceModelId, normalizeStoryVideoGenerationParams(storyWorkspaceModelId, _0x7b2c86), _0x29f47d.data?.project?.aspectRatio);
  _0x29f47d.models = {
    ...(_0x29f47d.models || {}),
    video: storyWorkspaceModelId
  };
  _0x29f47d.videoProvider = resolveStoryVideoProvider(storyWorkspaceModelId);
  _0x29f47d.videoProviderProfileId = resolveModelProviderProfileId({
    model: storyWorkspaceModelId,
    providerProfileId: "",
    providerProfileIdByModel: _0x29f47d.videoProviderProfileIdByModel
  });
  _0x29f47d.videoGenerationParams = storyAspectRatioToVideoGenerationParams;
  _0x29f47d.videoGenerationParamsByModel = {
    ..._0x27cc89,
    [storyWorkspaceModelId]: {
      ...storyAspectRatioToVideoGenerationParams
    }
  };
  return true;
}
export function applyStoryEpisodeVideoModelDefault(_0x57798e = {}, _0x6274de = {}) {
  const text = normalizeText(_0x6274de?.videoModelId) || resolveStoryPromptModeDefaultVideoModelId(_0x6274de?.promptMode);
  return applyStoryVideoModelDefault(_0x57798e, text);
}
export function rememberStoryEpisodeVideoModelSelection(_0x10c70e = {}, _0x52ae1b = "") {
  if (!_0x10c70e || typeof _0x10c70e !== "object" || Array.isArray(_0x10c70e)) {
    return false;
  }
  const text = normalizeText(_0x52ae1b);
  if (!text || resolveStoryWorkspaceModelId("video", text) !== text || normalizeText(_0x10c70e.videoModelId) === text) {
    return false;
  }
  _0x10c70e.videoModelId = text;
  return true;
}
export function resolveStoryClipVideoGenerationSettings(_0xfeaea0, _0x56ca05 = {}, {
  fallbackModelId = "",
  fallbackProvider = ""
} = {}) {
  const modelSettings = _0x56ca05.modelSettings || {};
  const video = modelSettings.models?.video || fallbackModelId;
  const storyWorkspaceModelId = resolveStoryWorkspaceModelId("video", video);
  const storyVideoProvider = resolveStoryVideoProvider(storyWorkspaceModelId, modelSettings.videoProvider || fallbackProvider);
  const _0x1f654c = modelSettings.videoGenerationParamsByModel?.[storyWorkspaceModelId];
  const videoGenerationParams = modelSettings.videoGenerationParams;
  const _0x51211f = videoGenerationParams && typeof videoGenerationParams === "object" && Object.keys(videoGenerationParams).length ? videoGenerationParams : _0x1f654c || {};
  const storyClipVideoGenerationParams = resolveStoryClipVideoGenerationParams(_0xfeaea0, storyWorkspaceModelId, seedStoryAspectRatioInVideoGenerationParams(storyWorkspaceModelId, _0x51211f, _0x56ca05.data?.project?.aspectRatio));
  const modelProviderProfileId = resolveModelProviderProfileId({
    model: storyWorkspaceModelId,
    providerProfileId: modelSettings.videoProviderProfileId,
    providerProfileIdByModel: modelSettings.videoProviderProfileIdByModel
  });
  return {
    modelId: storyWorkspaceModelId,
    provider: storyVideoProvider,
    providerProfileId: modelProviderProfileId,
    generationParams: storyClipVideoGenerationParams
  };
}
