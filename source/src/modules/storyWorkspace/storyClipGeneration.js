import { generateVideo, resumeAsyncVideoTask, resumeRunningHubVideoTask } from "../../../api/aiVideoApi.js";
import { cancelTask, resumeTask, submitTask } from "../../core/generationTaskRuntime.js";
import { createGenerationResumePlan, createGenerationSubmitPlan } from "../../core/generationExecutionPlan.js";
import { getTaskMessage, resolveGenerationUiState } from "../../core/generationTaskUiState.js";
import { buildVideoGenerationResultPatch, normalizeVideoGenerationResult } from "../../components/video-node/videoGenerationResultRenderer.js";
import { resolveModelExecution, sanitizeModelUiSchemaParams } from "../../manifests/index.js";
import { getGenerationInputRatioMediaSize } from "../generationRatioSource.js";
import { applyVideoAdaptiveAspectRatio } from "../videoAspectRatioExecution.js";
import { getFixedInputSlotConfigFromManifest } from "../fixedInputAssetRefs.js";
const MEDIA_KINDS = Object.freeze(["image", "video", "audio"]);
const RECOVERABLE_VIDEO_TASK_STATUSES = new Set(["pending", "queued", "recovering", "running", "submitting"]);
function asObject(_0x3a9ba3) {
  if (_0x3a9ba3 && typeof _0x3a9ba3 === "object" && !Array.isArray(_0x3a9ba3)) {
    return _0x3a9ba3;
  } else {
    return {};
  }
}
function normalizeText(_0x181a63) {
  return String(_0x181a63 || "").trim();
}
function resolveStoryClipVideoExecution(_0x2fa6b2, _0x3510fa = "") {
  return resolveModelExecution(_0x2fa6b2) || resolveModelExecution(_0x2fa6b2, {
    providerHint: _0x3510fa
  });
}
function resolveStoryClipTaskTargetId(_0x32f264 = {}, _0x3cd429 = {}) {
  return normalizeText(_0x32f264.targetId) || "story-clip:" + (normalizeText(_0x32f264.projectId) || "project") + ":" + (normalizeText(_0x32f264.episodeId) || "episode") + ":" + (normalizeText(_0x3cd429.id) || "clip");
}
export function getRecoverableStoryClipVideoTask(_0xc3fb4 = {}) {
  const response_3f3b66 = asObject(_0xc3fb4?.generation);
  const _0x375f6a = normalizeText(response_3f3b66.status).toLowerCase();
  const text = normalizeText(response_3f3b66.taskId);
  const text2 = normalizeText(response_3f3b66.modelId || _0xc3fb4?.modelId);
  if (!RECOVERABLE_VIDEO_TASK_STATUSES.has(_0x375f6a) || !text || !text2) {
    return null;
  }
  const text3 = normalizeText(response_3f3b66.providerProfileId || _0xc3fb4?.providerProfileId);
  return {
    status: _0x375f6a,
    taskId: text,
    modelId: text2,
    provider: normalizeText(response_3f3b66.provider || _0xc3fb4?.provider),
    ...(text3 ? {
      providerProfileId: text3
    } : {}),
    executionId: normalizeText(response_3f3b66.executionId),
    startedAt: Number(response_3f3b66.startedAt || 0),
    ...(response_3f3b66.useOpenapiQuery === true ? {
      useOpenapiQuery: true
    } : {})
  };
}
async function resumeVideoGenerationTask(_0x4808c7, payload, _0x20bdfd = {}) {
  const storyClipVideoExecution = resolveStoryClipVideoExecution(payload?.model, payload?.provider);
  const _0x2f411b = storyClipVideoExecution?.modelManifest ? {
    ...payload,
    model: storyClipVideoExecution.modelManifest.modelId,
    provider: storyClipVideoExecution.modelManifest.provider
  } : payload;
  if (storyClipVideoExecution?.executionManifest?.adapterType === "workflow") {
    return resumeRunningHubVideoTask(_0x4808c7, _0x2f411b, _0x20bdfd);
  }
  return resumeAsyncVideoTask(_0x4808c7, _0x2f411b, _0x20bdfd);
}
function isAsyncStoryClipVideoExecution(_0x25e528, _0xf20773) {
  return _0xf20773?.adapterType === "modelApi" && (_0x25e528?.async === true || Boolean(_0xf20773?.extensions?.taskPolling));
}
function normalizeInputItem(_0x4ccdcc, _0x7bdf3b, _0x45ae0a) {
  const _0x17f589 = typeof _0x4ccdcc === "string" ? {
    url: _0x4ccdcc
  } : asObject(_0x4ccdcc);
  const text = normalizeText(_0x17f589.url || _0x17f589.localUrl || _0x17f589.imageUrl || _0x17f589.videoUrl || _0x17f589.audioUrl || _0x17f589.localPath);
  if (!text) {
    throw new Error("片段视频的第 " + (_0x45ae0a + 1) + " 个" + _0x7bdf3b + "输入缺少可用地址");
  }
  return {
    ..._0x17f589,
    kind: _0x7bdf3b,
    url: text,
    slotId: normalizeText(_0x17f589.slotId || _0x17f589.refSlot)
  };
}
function normalizeInputs(_0xddd34e = {}) {
  const _0xc756 = asObject(_0xddd34e);
  return Object.fromEntries(MEDIA_KINDS.map(_0x6a4488 => {
    const _0x2b1953 = _0x6a4488 + "s";
    const _0xee7dc3 = _0xc756[_0x6a4488] ?? _0xc756[_0x2b1953] ?? [];
    const _0x1feea8 = Array.isArray(_0xee7dc3) ? _0xee7dc3 : _0xee7dc3 ? [_0xee7dc3] : [];
    return [_0x6a4488, _0x1feea8.map((_0x1ad029, _0x1b79da) => normalizeInputItem(_0x1ad029, _0x6a4488, _0x1b79da))];
  }));
}
function mergePromptAssetInputRefs(_0x45bf03 = {}, _0x28f244 = []) {
  const inputs = normalizeInputs(_0x45bf03);
  const set = new Set(MEDIA_KINDS.flatMap(_0x89d0b0 => inputs[_0x89d0b0].map(_0x86cdb2 => _0x89d0b0 + ":" + normalizeText(_0x86cdb2.url))));
  (Array.isArray(_0x28f244) ? _0x28f244 : []).forEach((_0x2f37c8, _0x5b6777) => {
    const text = normalizeText(_0x2f37c8?.type || _0x2f37c8?.kind);
    if (!MEDIA_KINDS.includes(text)) {
      return;
    }
    const inputItem = normalizeInputItem(_0x2f37c8, text, _0x5b6777);
    const _0x20e918 = text + ":" + inputItem.url;
    if (set.has(_0x20e918)) {
      return;
    }
    set.add(_0x20e918);
    inputs[text].push({
      ...inputItem,
      slotId: normalizeText(_0x2f37c8?.refSlot || _0x2f37c8?.slotId)
    });
  });
  return inputs;
}
function resolveKindLimit(_0x16918f, _0x33e882) {
  const _0x243dbf = Number(_0x16918f?.maxByKind?.[_0x33e882]);
  if (Number.isFinite(_0x243dbf)) {
    return Math.max(0, Math.trunc(_0x243dbf));
  }
  const _0x2ef087 = (_0x16918f?.fixedSlots || []).filter(_0x53e00c => normalizeText(_0x53e00c?.kind) === _0x33e882).length;
  if (_0x2ef087 > 0) {
    return _0x2ef087;
  } else {
    return Number.POSITIVE_INFINITY;
  }
}
function assignFixedSlots(_0x4f4dbf, _0x5da0f8, _0x47fcc8, _0xf73ce5 = {}) {
  const _0x25db3d = Array.isArray(_0x5da0f8?.fixedSlots) ? [..._0x5da0f8.fixedSlots].sort((_0x45c722, _0x21d50e) => Number(_0x45c722?.displayOrder || 0) - Number(_0x21d50e?.displayOrder || 0)) : [];
  const _0x488662 = _0x25db3d.some(_0x267042 => _0x267042?.showWhen || _0x267042?.hideWhen);
  const _0x40a9a6 = _0x488662 ? getFixedInputSlotConfigFromManifest(_0xf73ce5, {
    manifest: _0x4f4dbf
  }) : null;
  const set = _0x488662 ? new Set(_0x40a9a6?.visibleSlots || []) : new Set(_0x25db3d.map(_0x384fdd => normalizeText(_0x384fdd?.id)).filter(Boolean));
  const _0x1166bc = _0x25db3d.filter(_0x107b4e => set.has(normalizeText(_0x107b4e?.id)));
  const map = new Map(_0x25db3d.map(_0x18e7bb => [normalizeText(_0x18e7bb?.id), _0x18e7bb]).filter(([_0x7441a]) => _0x7441a));
  const map2 = new Map();
  for (const _0x1ba483 of MEDIA_KINDS) {
    for (const _0x23c13c of _0x47fcc8[_0x1ba483]) {
      if (!_0x23c13c.slotId) {
        continue;
      }
      const _0x5a0f23 = map.get(_0x23c13c.slotId);
      if (!_0x5a0f23) {
        throw new Error("视频模型未声明输入槽“" + _0x23c13c.slotId + "”");
      }
      if (normalizeText(_0x5a0f23.kind) !== _0x1ba483) {
        throw new Error("输入槽“" + _0x23c13c.slotId + "”只接受 " + _0x5a0f23.kind + "，不能接收 " + _0x1ba483);
      }
      if (map2.has(_0x23c13c.slotId)) {
        throw new Error("输入槽“" + _0x23c13c.slotId + "”只能接入一个素材");
      }
      map2.set(_0x23c13c.slotId, _0x23c13c);
    }
  }
  for (const _0x241d85 of MEDIA_KINDS) {
    const _0x335822 = _0x1166bc.filter(_0x593246 => normalizeText(_0x593246?.kind) === _0x241d85 && !map2.has(normalizeText(_0x593246?.id)));
    for (const _0x12cf9a of _0x47fcc8[_0x241d85]) {
      if (_0x12cf9a.slotId) {
        continue;
      }
      const _0x5db6ec = _0x335822.shift();
      if (_0x5db6ec) {
        map2.set(normalizeText(_0x5db6ec.id), _0x12cf9a);
      }
    }
  }
  for (const _0x514ce6 of _0x1166bc) {
    const text = normalizeText(_0x514ce6?.id);
    if (_0x514ce6?.required === true && text && !map2.has(text)) {
      throw new Error("视频模型缺少必需输入：" + (normalizeText(_0x514ce6.label) || text));
    }
  }
  for (const _0x2ca6f of _0x5da0f8?.exclusiveGroups || []) {
    const _0x49c6b9 = Array.isArray(_0x2ca6f?.slots) ? _0x2ca6f.slots.map(normalizeText).filter(_0x3eb148 => set.has(_0x3eb148)) : [];
    if (_0x49c6b9.length === 0) {
      continue;
    }
    const _0x410b20 = _0x49c6b9.filter(_0x53837e => map2.has(_0x53837e)).length;
    const _0x5217ff = Number(_0x2ca6f?.min);
    const _0x21f9c8 = Number(_0x2ca6f?.max);
    const text = normalizeText(_0x2ca6f?.label || _0x2ca6f?.id) || "互斥输入组";
    if (Number.isFinite(_0x5217ff) && _0x410b20 < _0x5217ff) {
      throw new Error(text + "至少需要 " + Math.max(0, Math.trunc(_0x5217ff)) + " 个输入");
    }
    if (Number.isFinite(_0x21f9c8) && _0x410b20 > _0x21f9c8) {
      throw new Error(text + "最多允许 " + Math.max(0, Math.trunc(_0x21f9c8)) + " 个输入");
    }
  }
  return map2;
}
export function validateStoryClipVideoInputs(_0x16c9b0, _0x25ff04 = {}, _0x3ee333 = {}) {
  const _0x59bbfa = asObject(_0x16c9b0?.inputSlots);
  const set = new Set((Array.isArray(_0x59bbfa.allowedKinds) ? _0x59bbfa.allowedKinds : []).map(normalizeText).filter(Boolean));
  const inputs = normalizeInputs(_0x25ff04);
  for (const _0x38e56b of MEDIA_KINDS) {
    const _0x643ae3 = inputs[_0x38e56b].length;
    if (_0x643ae3 > 0 && !set.has(_0x38e56b)) {
      throw new Error("视频模型“" + (_0x16c9b0?.displayName || _0x16c9b0?.modelId) + "”不支持" + _0x38e56b + "输入");
    }
    const kindLimit = resolveKindLimit(_0x59bbfa, _0x38e56b);
    if (_0x643ae3 > kindLimit) {
      if (_0x38e56b === "audio") {
        throw new Error("参考音频不能超过 " + kindLimit + " 个，当前为 " + _0x643ae3 + " 个");
      }
      throw new Error("视频模型“" + (_0x16c9b0?.displayName || _0x16c9b0?.modelId) + "”最多支持 " + kindLimit + " 个" + _0x38e56b + "输入，当前为 " + _0x643ae3 + " 个");
    }
    const _0x335d0c = Number(_0x59bbfa?.minByKind?.[_0x38e56b]);
    if (Number.isFinite(_0x335d0c) && _0x643ae3 < _0x335d0c) {
      throw new Error("视频模型“" + (_0x16c9b0?.displayName || _0x16c9b0?.modelId) + "”至少需要 " + Math.max(0, Math.trunc(_0x335d0c)) + " 个" + _0x38e56b + "输入");
    }
  }
  return {
    inputs: inputs,
    assignedSlots: assignFixedSlots(_0x16c9b0, _0x59bbfa, inputs, _0x3ee333)
  };
}
function assignSlotPayloadFields(_0x497985, _0x3e848b) {
  const _0x5ca4ad = {};
  for (const [_0x2ed212, _0x119a1f] of _0x3e848b.entries()) {
    _0x5ca4ad[_0x2ed212] = _0x119a1f.url;
    _0x497985[_0x2ed212] = _0x119a1f.url;
    if (!_0x2ed212.toLowerCase().endsWith("url")) {
      _0x497985[_0x2ed212 + "Url"] = _0x119a1f.url;
    }
  }
  if (Object.keys(_0x5ca4ad).length > 0) {
    _0x497985.inputUrlsBySlot = _0x5ca4ad;
  }
}
export function buildStoryClipVideoPayload({
  modelId: _0x284ea3,
  provider = "",
  prompt = "",
  generationParams = {},
  inputs = {},
  assetInputRefs = [],
  installId = "",
  providerProfileId = ""
} = {}) {
  const storyClipVideoExecution = resolveStoryClipVideoExecution(_0x284ea3, provider);
  if (!storyClipVideoExecution?.modelManifest || !storyClipVideoExecution?.executionManifest) {
    throw new Error("视频模型缺少 manifest 或 execution manifest：" + (normalizeText(_0x284ea3) || "(empty)"));
  }
  const {
    modelManifest: modelManifest,
    executionManifest: executionManifest
  } = storyClipVideoExecution;
  if (modelManifest.kind !== "video" || executionManifest.kind !== "video") {
    throw new Error("模型“" + modelManifest.modelId + "”不是视频生成模型");
  }
  const _0x5a5a17 = sanitizeModelUiSchemaParams(modelManifest.modelId, generationParams);
  const _0x588c88 = validateStoryClipVideoInputs(modelManifest, mergePromptAssetInputRefs(inputs, assetInputRefs), {
    generationParams: _0x5a5a17
  });
  const _0x483ae6 = _0x588c88.inputs.image.map(_0x3567a5 => _0x3567a5.url);
  const _0x5d310b = _0x588c88.inputs.video.map(_0x20ca37 => _0x20ca37.url);
  const _0x3d1e11 = _0x588c88.inputs.audio.map(_0x2ee907 => _0x2ee907.url);
  const _0x1753ac = {
    ..._0x5a5a17,
    prompt: String(prompt || ""),
    model: modelManifest.modelId,
    provider: modelManifest.provider,
    generationParams: {
      ..._0x5a5a17
    },
    images: _0x483ae6,
    videos: _0x5d310b,
    audios: _0x3d1e11,
    inputUrls: _0x483ae6,
    inputImages: _0x483ae6,
    inputVideos: _0x5d310b,
    inputAudios: _0x3d1e11
  };
  if (_0x483ae6[0]) {
    _0x1753ac.image = _0x483ae6[0];
    _0x1753ac.imageUrl = _0x483ae6[0];
    _0x1753ac.refImageUrl = _0x483ae6[0];
  }
  if (_0x5d310b[0]) {
    _0x1753ac.videoUrl = _0x5d310b[0];
  }
  if (_0x3d1e11[0]) {
    _0x1753ac.audioUrl = _0x3d1e11[0];
  }
  if (normalizeText(installId)) {
    _0x1753ac.installId = normalizeText(installId);
  }
  if (normalizeText(providerProfileId)) {
    _0x1753ac.providerProfileId = normalizeText(providerProfileId);
  }
  assignSlotPayloadFields(_0x1753ac, _0x588c88.assignedSlots);
  const generationInputRatioMediaSize = getGenerationInputRatioMediaSize(_0x588c88.inputs, modelManifest);
  applyVideoAdaptiveAspectRatio(_0x1753ac, {
    nodeData: {
      generationParams: _0x5a5a17
    },
    modelManifest: modelManifest,
    provider: modelManifest.provider,
    model: modelManifest.modelId,
    sourceWidth: generationInputRatioMediaSize?.width || 0,
    sourceHeight: generationInputRatioMediaSize?.height || 0
  });
  return {
    payload: _0x1753ac,
    modelManifest: modelManifest,
    executionManifest: executionManifest
  };
}
function getResultKey(_0x16d823) {
  return normalizeText(_0x16d823?.localPath || _0x16d823?.videoUrl || _0x16d823?.displayLocalPath || _0x16d823?.thumbId || _0x16d823?.thumbUrl);
}
function appendVideoResults(_0x3a0a5a = [], _0x1ed503 = []) {
  const _0x5001ac = Array.isArray(_0x3a0a5a) ? _0x3a0a5a.map(_0x413633 => ({
    ..._0x413633
  })) : [];
  const set = new Set(_0x5001ac.map(getResultKey).filter(Boolean));
  for (const _0x1b8890 of _0x1ed503) {
    const resultKey = getResultKey(_0x1b8890);
    if (resultKey && set.has(resultKey)) {
      continue;
    }
    _0x5001ac.push({
      ..._0x1b8890
    });
    if (resultKey) {
      set.add(resultKey);
    }
  }
  return _0x5001ac;
}
function mapRuntimeStatus(_0x4c6382) {
  const generationUiState = resolveGenerationUiState(_0x4c6382);
  if (generationUiState === "error") {
    return "failed";
  }
  if (generationUiState === "submitting" || generationUiState === "recovering") {
    return "running";
  }
  return generationUiState;
}
function isShallowRecordEqual(_0x6622a4 = {}, _0x18a9bb = {}) {
  const _0x359f06 = Object.keys(_0x6622a4);
  const _0x357dd7 = Object.keys(_0x18a9bb);
  return _0x359f06.length === _0x357dd7.length && _0x359f06.every(_0x3d6d38 => Object.is(_0x6622a4[_0x3d6d38], _0x18a9bb[_0x3d6d38]));
}
export function createStoryClipTaskStoreAdapter({
  targetId: _0x51d0e7,
  getClip: _0x364a5d,
  updateClip: _0x53fe53,
  initialTaskNode = {}
} = {}) {
  const text = normalizeText(_0x51d0e7);
  if (!text) {
    throw new Error("story clip task store requires targetId");
  }
  if (typeof _0x364a5d !== "function" || typeof _0x53fe53 !== "function") {
    throw new Error("story clip task store requires getClip() and updateClip()");
  }
  let _0x16dab7 = {
    id: text,
    type: "story-clip-video-task",
    ...initialTaskNode
  };
  const _0xb1f656 = (_0x456b29 = {}) => {
    _0x16dab7 = {
      ..._0x16dab7,
      ..._0x456b29
    };
    const _0x5410aa = asObject(_0x364a5d());
    const _0x36a212 = asObject(_0x5410aa.generation);
    const _0x34e459 = asObject(_0x5410aa.video);
    const _0x30dd7f = Array.isArray(_0x456b29.videos) ? normalizeVideoGenerationResult({
      videos: _0x456b29.videos
    }).items : [];
    const _0x236b5d = _0x30dd7f.length > 0 ? appendVideoResults(_0x34e459.results, _0x30dd7f) : Array.isArray(_0x34e459.results) ? _0x34e459.results : [];
    const _0x39db27 = _0x30dd7f.length > 0 ? Math.max(0, _0x236b5d.length - 1) : Number(_0x34e459.activeIndex || 0);
    const _0x39cb85 = {
      ..._0x36a212,
      status: mapRuntimeStatus(_0x16dab7),
      taskId: normalizeText(_0x16dab7.rhTaskId || _0x16dab7.asyncTaskId || _0x16dab7.taskId),
      provider: normalizeText(_0x16dab7.taskProvider || _0x16dab7.provider),
      providerProfileId: normalizeText(_0x16dab7.providerProfileId),
      modelId: normalizeText(_0x16dab7.taskModelId || _0x16dab7.model),
      executionId: normalizeText(_0x16dab7.taskExecutionId),
      useOpenapiQuery: _0x16dab7.rhTaskUseOpenapiQuery === true,
      startedAt: Number(_0x16dab7.generationStartTime || 0),
      duration: _0x16dab7.generationDuration === null || _0x16dab7.generationDuration === undefined ? null : Number(_0x16dab7.generationDuration),
      error: mapRuntimeStatus(_0x16dab7) === "failed" ? getTaskMessage(_0x16dab7) : ""
    };
    const _0x294a6d = {
      ..._0x34e459,
      results: _0x236b5d,
      activeIndex: _0x39db27
    };
    if (isShallowRecordEqual(_0x36a212, _0x39cb85) && isShallowRecordEqual(_0x34e459, _0x294a6d)) {
      return false;
    }
    _0x53fe53({
      ..._0x5410aa,
      generation: _0x39cb85,
      video: _0x294a6d
    });
    return true;
  };
  return {
    getState: () => ({
      nodes: {
        [text]: _0x16dab7
      }
    }),
    getStateRaw: () => ({
      nodes: {
        [text]: _0x16dab7
      }
    }),
    updateNodeData(_0x25959b, _0x1afeff) {
      if (normalizeText(_0x25959b) !== text) {
        throw new Error("unknown story clip task target: " + _0x25959b);
      }
      _0xb1f656(_0x1afeff);
    },
    addNode(_0x5ab442) {
      if (normalizeText(_0x5ab442?.id) !== text) {
        throw new Error("invalid story clip task node: " + (_0x5ab442?.id || ""));
      }
      _0x16dab7 = {
        ..._0x16dab7,
        ..._0x5ab442
      };
    }
  };
}
export function createStoryClipGenerationController({
  getClip: _0xe05d3d,
  updateClip: _0x4ca72a,
  submitTask = submitTask,
  resumeTask = resumeTask,
  cancelTask = cancelTask,
  runVideoGeneration = generateVideo,
  resumeVideoGeneration = resumeVideoGenerationTask
} = {}) {
  if (typeof _0xe05d3d !== "function" || typeof _0x4ca72a !== "function") {
    throw new Error("story clip generation requires getClip() and updateClip()");
  }
  let _0x49e73f = null;
  async function _0x54a77b(payload = {}) {
    if (_0x49e73f) {
      throw new Error("当前片段已有视频生成任务正在运行");
    }
    const _0x3e5d92 = asObject(_0xe05d3d());
    const storyClipTaskTargetId = resolveStoryClipTaskTargetId(payload, _0x3e5d92);
    const storyClipVideoPayload = buildStoryClipVideoPayload({
      ...payload,
      prompt: payload.prompt ?? _0x3e5d92.prompt
    });
    const storyClipTaskStoreAdapter = createStoryClipTaskStoreAdapter({
      targetId: storyClipTaskTargetId,
      getClip: _0xe05d3d,
      updateClip: _0x4ca72a,
      initialTaskNode: {
        model: storyClipVideoPayload.modelManifest.modelId,
        provider: storyClipVideoPayload.modelManifest.provider,
        taskModelId: storyClipVideoPayload.modelManifest.modelId,
        taskProvider: storyClipVideoPayload.modelManifest.provider,
        taskExecutionId: storyClipVideoPayload.executionManifest.id,
        adapterType: storyClipVideoPayload.executionManifest.adapterType,
        providerProfileId: normalizeText(storyClipVideoPayload.payload.providerProfileId)
      }
    });
    const abortController = new AbortController();
    _0x49e73f = {
      targetId: storyClipTaskTargetId,
      store: storyClipTaskStoreAdapter,
      abortController: abortController,
      modelManifest: storyClipVideoPayload.modelManifest
    };
    const isAsyncStoryClipVideoExecution2 = isAsyncStoryClipVideoExecution(storyClipVideoPayload.modelManifest, storyClipVideoPayload.executionManifest);
    let _0x5cc1e2 = false;
    const generationSubmitPlan = createGenerationSubmitPlan({
      kind: "video",
      sourceNodeId: storyClipTaskTargetId,
      targetNodeId: storyClipTaskTargetId,
      trigger: "story-workspace",
      completionFeedback: false,
      taskType: "story-clip-video-generation",
      provider: storyClipVideoPayload.modelManifest.provider,
      adapterType: storyClipVideoPayload.executionManifest.adapterType,
      modelId: storyClipVideoPayload.modelManifest.modelId,
      executionId: storyClipVideoPayload.executionManifest.id,
      payload: storyClipVideoPayload.payload,
      cancellable: storyClipVideoPayload.modelManifest.cancellable === true,
      resumable: isAsyncStoryClipVideoExecution2 || storyClipVideoPayload.executionManifest.adapterType === "workflow",
      pauseOnAbort: "afterTaskId",
      async: isAsyncStoryClipVideoExecution2,
      submit: (_0x1b4b87, _0x53b419 = {}) => runVideoGeneration(_0x1b4b87, {
        signal: _0x53b419.signal,
        runningHubWorkflowQueueLease: _0x53b419.runningHubWorkflowQueueLease,
        onRunningHubWorkflowQueueChange: _0x53b419.onRunningHubWorkflowQueueChange,
        onTaskId: _0x1c1e07 => {
          _0x53b419.onTaskId?.(_0x1c1e07);
          if (_0x5cc1e2) {
            _0x53b419.updateTaskNode?.({
              rhTaskUseOpenapiQuery: true
            });
          }
        },
        onTaskMeta: ({
          taskId: _0x2e184c,
          useOpenapiQuery: _0x5be382
        } = {}) => {
          _0x5cc1e2 = _0x5be382 === true;
          _0x53b419.onTaskId?.(_0x2e184c);
          _0x53b419.updateTaskNode?.({
            rhTaskUseOpenapiQuery: _0x5cc1e2
          });
        }
      }),
      resultBuilder: (_0x476da7, _0x184c30) => buildVideoGenerationResultPatch(normalizeVideoGenerationResult(_0x476da7), {
        startedAt: _0x184c30.startedAt,
        duration: Date.now() - _0x184c30.startedAt
      }),
      failureBuilder: _0x1ac556 => ({
        jobError: normalizeText(_0x1ac556?.message) || "视频生成失败"
      })
    });
    try {
      const _0x1adfee = await submitTask(generationSubmitPlan, {
        store: storyClipTaskStoreAdapter,
        abortController: abortController
      });
      if (_0x1adfee?.status !== "pending" && _0x49e73f?.targetId === storyClipTaskTargetId) {
        _0x49e73f = null;
      }
      return _0x1adfee;
    } catch (error_1f685f) {
      if (_0x49e73f?.targetId === storyClipTaskTargetId) {
        _0x49e73f = null;
      }
      throw error_1f685f;
    }
  }
  async function _0x5cc38c(_0x40037c = {}) {
    if (_0x49e73f) {
      throw new Error("当前片段已有视频生成任务正在运行");
    }
    const _0x269f8d = asObject(_0xe05d3d());
    const _0x575460 = {
      ...(getRecoverableStoryClipVideoTask(_0x269f8d) || {}),
      ...(_0x40037c.taskId ? {
        taskId: normalizeText(_0x40037c.taskId)
      } : {}),
      ...(_0x40037c.modelId ? {
        modelId: normalizeText(_0x40037c.modelId)
      } : {}),
      ...(_0x40037c.provider ? {
        provider: normalizeText(_0x40037c.provider)
      } : {}),
      ...(_0x40037c.providerProfileId ? {
        providerProfileId: normalizeText(_0x40037c.providerProfileId)
      } : {}),
      ...(_0x40037c.executionId ? {
        executionId: normalizeText(_0x40037c.executionId)
      } : {}),
      ...(_0x40037c.startedAt ? {
        startedAt: Number(_0x40037c.startedAt)
      } : {}),
      ...(_0x40037c.useOpenapiQuery === true ? {
        useOpenapiQuery: true
      } : {})
    };
    if (!_0x575460.taskId) {
      throw new Error("片段视频任务缺少 taskId，无法恢复轮询");
    }
    if (!_0x575460.modelId) {
      throw new Error("片段视频任务缺少 modelId，无法恢复轮询");
    }
    const storyClipVideoExecution = resolveStoryClipVideoExecution(_0x575460.modelId, _0x575460.provider);
    if (!storyClipVideoExecution?.modelManifest || !storyClipVideoExecution?.executionManifest) {
      throw new Error("视频模型缺少 manifest 或 execution manifest：" + _0x575460.modelId);
    }
    const {
      modelManifest: modelManifest,
      executionManifest: executionManifest
    } = storyClipVideoExecution;
    if (modelManifest.kind !== "video" || executionManifest.kind !== "video") {
      throw new Error("模型“" + modelManifest.modelId + "”不是视频生成模型");
    }
    const isAsyncStoryClipVideoExecution2 = isAsyncStoryClipVideoExecution(modelManifest, executionManifest);
    const _0xe3db69 = executionManifest.adapterType === "workflow";
    if (!isAsyncStoryClipVideoExecution2 && !_0xe3db69) {
      throw new Error("视频模型“" + modelManifest.modelId + "”不支持恢复异步任务");
    }
    const storyClipTaskTargetId = resolveStoryClipTaskTargetId(_0x40037c, _0x269f8d);
    const _0x5e3cb5 = Number(_0x575460.startedAt || Date.now());
    const _0x144f19 = {
      model: modelManifest.modelId,
      provider: modelManifest.provider,
      ...(_0x575460.providerProfileId ? {
        providerProfileId: _0x575460.providerProfileId
      } : {})
    };
    const storyClipTaskStoreAdapter = createStoryClipTaskStoreAdapter({
      targetId: storyClipTaskTargetId,
      getClip: _0xe05d3d,
      updateClip: _0x4ca72a,
      initialTaskNode: {
        model: modelManifest.modelId,
        provider: modelManifest.provider,
        taskModelId: modelManifest.modelId,
        taskProvider: modelManifest.provider,
        taskExecutionId: executionManifest.id,
        adapterType: executionManifest.adapterType,
        providerProfileId: _0x575460.providerProfileId,
        generationStartTime: _0x5e3cb5,
        asyncTaskId: _0x575460.taskId,
        asyncTaskStatus: "running",
        asyncTaskStartedAt: _0x5e3cb5,
        asyncTaskProvider: modelManifest.provider,
        asyncTaskKind: "video",
        taskResumable: true,
        rhTaskUseOpenapiQuery: _0x575460.useOpenapiQuery === true
      }
    });
    const abortController = new AbortController();
    _0x49e73f = {
      targetId: storyClipTaskTargetId,
      store: storyClipTaskStoreAdapter,
      abortController: abortController,
      modelManifest: modelManifest
    };
    const generationResumePlan = createGenerationResumePlan({
      kind: "video",
      sourceNodeId: storyClipTaskTargetId,
      targetNodeId: storyClipTaskTargetId,
      trigger: "story-workspace-recovery",
      completionFeedback: false,
      taskType: "story-clip-video-generation",
      provider: modelManifest.provider,
      adapterType: executionManifest.adapterType,
      modelId: modelManifest.modelId,
      executionId: executionManifest.id,
      payload: _0x144f19,
      taskId: _0x575460.taskId,
      startedAt: _0x5e3cb5,
      cancellable: modelManifest.cancellable === true,
      resumable: true,
      pauseOnAbort: true,
      async: isAsyncStoryClipVideoExecution2,
      poll: ({
        taskId: _0x54e066,
        payload: _0x3f0726,
        signal: _0x131959
      }) => resumeVideoGeneration(_0x54e066, _0x3f0726, {
        signal: _0x131959,
        useOpenapiQuery: _0x575460.useOpenapiQuery === true
      }),
      resultBuilder: (_0x5c5590, _0x29e77b) => buildVideoGenerationResultPatch(normalizeVideoGenerationResult(_0x5c5590), {
        startedAt: _0x29e77b.startedAt,
        duration: Date.now() - _0x29e77b.startedAt
      }),
      failureBuilder: _0x5a81b9 => ({
        jobError: normalizeText(_0x5a81b9?.message) || "视频任务恢复失败"
      })
    });
    try {
      const _0x3c54dd = await resumeTask(generationResumePlan, {
        store: storyClipTaskStoreAdapter,
        abortController: abortController,
        startedAt: _0x5e3cb5
      });
      if (_0x3c54dd?.status !== "pending" && _0x49e73f?.targetId === storyClipTaskTargetId) {
        _0x49e73f = null;
      }
      return _0x3c54dd;
    } catch (error_54769a) {
      if (_0x49e73f?.targetId === storyClipTaskTargetId) {
        _0x49e73f = null;
      }
      throw error_54769a;
    }
  }
  async function _0xfa4662() {
    if (!_0x49e73f) {
      return {
        ok: false,
        reason: "missing-target"
      };
    }
    const _0x9f40a3 = _0x49e73f;
    const _0x460c19 = await cancelTask(_0x9f40a3.targetId, {
      store: _0x9f40a3.store,
      cancellable: _0x9f40a3.modelManifest?.cancellable === true,
      abortLocal: true
    });
    if (_0x460c19?.ok && _0x49e73f?.targetId === _0x9f40a3.targetId) {
      _0x49e73f = null;
    }
    return _0x460c19;
  }
  function _0x336d7c() {
    if (!_0x49e73f) {
      return {
        ok: false,
        reason: "missing-target"
      };
    }
    const targetId = _0x49e73f.targetId;
    _0x49e73f.abortController.abort();
    return {
      ok: true,
      status: "pausing",
      targetId: targetId
    };
  }
  return {
    generate: _0x54a77b,
    resume: _0x5cc38c,
    cancel: _0xfa4662,
    pause: _0x336d7c,
    getActiveTargetId: () => _0x49e73f?.targetId || ""
  };
}
