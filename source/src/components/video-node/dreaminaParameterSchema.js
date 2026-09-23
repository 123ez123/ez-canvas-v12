import { DREAMINA_VIDEO_ALLOWED_RATIOS, ensureDreaminaStyleVideoModelForTask, getDreaminaStyleVideoInputLimits, isDreaminaVideoRouteModeEnabled, normalizeDreaminaStyleVideoDuration, normalizeDreaminaStyleVideoResolution, normalizeDreaminaVideoAspectRatio, normalizeDreaminaVideoRouteMode, resolveDreaminaStyleVideoCounterpartModel, resolveDreaminaStyleVideoProvider, resolveDreaminaVideoTaskType, isDreaminaStyleVideoTaskModelSupported } from "../../modules/dreaminaVideoModelHelper.js";
import { buildGenerationModelSelectionDisplayPatch } from "../shared/generationDisplayPolicy.js";
import { getPlainGenerationParams } from "./runningHubVideoUiSchema.js";
export const DREAMINA_VIDEO_PARAM_FIELD_IDS = new Set(["dreaminaRouteMode", "aspectRatio", "resolution", "duration"]);
const DREAMINA_ROUTE_MODEL_MEMORY_FIELD = "dreaminaModelByRouteMode";
function hasOwnParam(_0x328024, _0x536e3d) {
  return Object.prototype.hasOwnProperty.call(_0x328024 || {}, _0x536e3d);
}
export function getDreaminaEffectiveNodeData(_0x3e4f28 = {}) {
  const _0x2f317e = _0x3e4f28 && typeof _0x3e4f28 === "object" ? _0x3e4f28 : {};
  const plainGenerationParams = getPlainGenerationParams(_0x2f317e.generationParams);
  const _0x4c6c97 = {
    ..._0x2f317e
  };
  DREAMINA_VIDEO_PARAM_FIELD_IDS.forEach(_0x3a8e63 => {
    if (hasOwnParam(plainGenerationParams, _0x3a8e63)) {
      _0x4c6c97[_0x3a8e63] = plainGenerationParams[_0x3a8e63];
    }
  });
  const dreaminaVideoRouteMode = normalizeDreaminaVideoRouteMode(_0x4c6c97.dreaminaRouteMode, _0x4c6c97.mode);
  if (dreaminaVideoRouteMode) {
    _0x4c6c97.dreaminaRouteMode = dreaminaVideoRouteMode;
  }
  if (hasOwnParam(plainGenerationParams, "resolution")) {
    _0x4c6c97.videoSize = plainGenerationParams.resolution;
  }
  const _0x1bff15 = {
    ...plainGenerationParams
  };
  if (!hasOwnParam(_0x1bff15, "dreaminaRouteMode") && dreaminaVideoRouteMode) {
    _0x1bff15.dreaminaRouteMode = dreaminaVideoRouteMode;
  }
  if (!hasOwnParam(_0x1bff15, "aspectRatio")) {
    _0x1bff15.aspectRatio = _0x4c6c97.aspectRatio || "自适应";
  }
  if (!hasOwnParam(_0x1bff15, "resolution")) {
    const resolution = _0x4c6c97.resolution || _0x4c6c97.videoSize;
    if (resolution) {
      _0x1bff15.resolution = resolution;
    }
  }
  if (!hasOwnParam(_0x1bff15, "duration") && _0x4c6c97.duration !== undefined) {
    _0x1bff15.duration = _0x4c6c97.duration;
  }
  _0x4c6c97.generationParams = _0x1bff15;
  return _0x4c6c97;
}
export function buildDreaminaParamPatch(_0x1b1754 = {}, _0x23e1e5 = {}) {
  const plainGenerationParams = getPlainGenerationParams(_0x1b1754?.generationParams);
  Object.entries(_0x23e1e5 || {}).forEach(([_0x1feb6a, _0x4e5455]) => {
    if (!DREAMINA_VIDEO_PARAM_FIELD_IDS.has(_0x1feb6a)) {
      return;
    }
    plainGenerationParams[_0x1feb6a] = _0x4e5455;
  });
  const _0x45c1ec = {
    generationParams: plainGenerationParams
  };
  const _0x3cfd35 = String(_0x1b1754?.model || "").trim();
  if (_0x3cfd35) {
    _0x45c1ec.generationParamsByModel = {
      ...getPlainGenerationParams(_0x1b1754?.generationParamsByModel),
      [_0x3cfd35]: plainGenerationParams
    };
  }
  return _0x45c1ec;
}
function buildDreaminaModelParamSnapshot(_0x2b9edf = {}) {
  const dreaminaEffectiveNodeData = getDreaminaEffectiveNodeData(_0x2b9edf);
  const plainGenerationParams = getPlainGenerationParams(dreaminaEffectiveNodeData?.generationParams);
  const _0x5c706a = {
    ...plainGenerationParams
  };
  DREAMINA_VIDEO_PARAM_FIELD_IDS.forEach(_0x5c7174 => {
    if (_0x5c706a[_0x5c7174] !== undefined) {
      return;
    }
    if (dreaminaEffectiveNodeData?.[_0x5c7174] !== undefined) {
      _0x5c706a[_0x5c7174] = dreaminaEffectiveNodeData[_0x5c7174];
    }
  });
  if (_0x5c706a.resolution === undefined && dreaminaEffectiveNodeData?.videoSize !== undefined) {
    _0x5c706a.resolution = dreaminaEffectiveNodeData.videoSize;
  }
  if (_0x5c706a[DREAMINA_ROUTE_MODEL_MEMORY_FIELD] === undefined && dreaminaEffectiveNodeData?.[DREAMINA_ROUTE_MODEL_MEMORY_FIELD] !== undefined) {
    _0x5c706a[DREAMINA_ROUTE_MODEL_MEMORY_FIELD] = getPlainGenerationParams(dreaminaEffectiveNodeData[DREAMINA_ROUTE_MODEL_MEMORY_FIELD]);
  }
  if (_0x5c706a.dreaminaRouteMode !== undefined) {
    _0x5c706a.dreaminaRouteMode = normalizeDreaminaVideoRouteMode(_0x5c706a.dreaminaRouteMode, dreaminaEffectiveNodeData?.mode);
  }
  return _0x5c706a;
}
function getDreaminaRouteModelMemory(_0x22ef78 = {}) {
  const plainGenerationParams = getPlainGenerationParams(_0x22ef78?.generationParams);
  const plainGenerationParams2 = getPlainGenerationParams(_0x22ef78?.generationParamsByModel);
  const _0x1cd8fa = {};
  Object.values(plainGenerationParams2).forEach(_0x11ed74 => {
    Object.assign(_0x1cd8fa, getPlainGenerationParams(_0x11ed74?.[DREAMINA_ROUTE_MODEL_MEMORY_FIELD]));
  });
  return {
    ..._0x1cd8fa,
    ...getPlainGenerationParams(plainGenerationParams[DREAMINA_ROUTE_MODEL_MEMORY_FIELD]),
    ...getPlainGenerationParams(_0x22ef78?.[DREAMINA_ROUTE_MODEL_MEMORY_FIELD])
  };
}
function getDreaminaRouteModelMemoryKey(_0x160fdc, _0x100207) {
  const _0x26afa1 = String(_0x160fdc || "dreamina").trim().toLowerCase();
  const dreaminaVideoRouteMode = normalizeDreaminaVideoRouteMode(_0x100207);
  return _0x26afa1 + ":" + dreaminaVideoRouteMode;
}
function rememberDreaminaRouteModel(_0x9209f2, _0x44572f, _0x399932, _0x1fef18) {
  const _0x57b2e0 = _0x9209f2 && typeof _0x9209f2 === "object" ? _0x9209f2 : {};
  const _0xa72281 = String(_0x1fef18 || "").trim();
  if (!_0xa72281) {
    return _0x57b2e0;
  }
  _0x57b2e0[getDreaminaRouteModelMemoryKey(_0x44572f, _0x399932)] = _0xa72281;
  return _0x57b2e0;
}
function getRememberedDreaminaRouteModel(_0xd41725, _0x2005cb, _0x7bfb9d) {
  const _0x558e5c = _0xd41725?.[getDreaminaRouteModelMemoryKey(_0x2005cb, _0x7bfb9d)];
  return String(_0x558e5c || "").trim();
}
function ensureSupportedRouteModel(_0x5cf271, _0x24bb1e, _0x502c80) {
  const _0xd4be00 = String(_0x24bb1e || "").trim();
  if (!_0xd4be00) {
    return "";
  }
  if (!isDreaminaStyleVideoTaskModelSupported(_0x5cf271, _0xd4be00, _0x502c80)) {
    return "";
  }
  return ensureDreaminaStyleVideoModelForTask(_0x5cf271, _0xd4be00, _0x502c80);
}
function getSavedDreaminaProviderRouteModel(_0x37d167 = {}, {
  provider: _0x5708a1,
  routeMode: _0x105daf,
  taskType: _0x3006a4,
  fallbackModel: _0x58159c
} = {}) {
  const plainGenerationParams = getPlainGenerationParams(_0x37d167?.generationParamsByModel);
  const _0x2a7ba5 = [];
  Object.entries(plainGenerationParams).forEach(([_0x5765f1, _0x59b69d]) => {
    const _0x141020 = String(_0x5765f1 || "").trim();
    if (!_0x141020) {
      return;
    }
    const dreaminaStyleVideoProvider = resolveDreaminaStyleVideoProvider(_0x141020, _0x5708a1);
    if (dreaminaStyleVideoProvider !== _0x5708a1) {
      return;
    }
    const supportedRouteModel = ensureSupportedRouteModel(_0x3006a4, _0x141020, _0x5708a1);
    if (!supportedRouteModel) {
      return;
    }
    const dreaminaVideoRouteMode = normalizeDreaminaVideoRouteMode(_0x59b69d?.dreaminaRouteMode, _0x37d167?.mode);
    if (dreaminaVideoRouteMode !== _0x105daf) {
      return;
    }
    _0x2a7ba5.push(supportedRouteModel);
  });
  if (!_0x2a7ba5.length) {
    return "";
  }
  const supportedRouteModel = ensureSupportedRouteModel(_0x3006a4, _0x58159c, _0x5708a1);
  const _0x4422ba = _0x2a7ba5.slice().reverse().find(_0x42c155 => _0x42c155 !== supportedRouteModel);
  return _0x4422ba || _0x2a7ba5[_0x2a7ba5.length - 1] || "";
}
export function resolveDreaminaRememberedRouteModel(_0x168f42 = {}, {
  provider: _0x4b491a,
  routeMode: _0x375f3e,
  taskType: _0x4084dd,
  fallbackModel: _0x797a12
} = {}) {
  const dreaminaEffectiveNodeData = getDreaminaEffectiveNodeData(_0x168f42);
  const dreaminaStyleVideoProvider = resolveDreaminaStyleVideoProvider(_0x797a12, _0x4b491a || dreaminaEffectiveNodeData?.provider);
  const dreaminaVideoRouteMode = normalizeDreaminaVideoRouteMode(_0x375f3e || dreaminaEffectiveNodeData?.dreaminaRouteMode, dreaminaEffectiveNodeData?.mode);
  const dreaminaVideoTaskType = String(_0x4084dd || "").trim() || resolveDreaminaVideoTaskType({
    routeMode: dreaminaVideoRouteMode
  });
  const rememberedDreaminaRouteModel = getRememberedDreaminaRouteModel(getDreaminaRouteModelMemory(dreaminaEffectiveNodeData), dreaminaStyleVideoProvider, dreaminaVideoRouteMode);
  const supportedRouteModel = ensureSupportedRouteModel(dreaminaVideoTaskType, rememberedDreaminaRouteModel, dreaminaStyleVideoProvider);
  if (supportedRouteModel) {
    return supportedRouteModel;
  }
  const _0x43f9f0 = String(dreaminaEffectiveNodeData?.model || "").trim();
  const dreaminaStyleVideoProvider2 = resolveDreaminaStyleVideoProvider(_0x43f9f0, dreaminaEffectiveNodeData?.provider);
  const _0x21d1ed = dreaminaStyleVideoProvider2 === dreaminaStyleVideoProvider ? ensureSupportedRouteModel(dreaminaVideoTaskType, _0x43f9f0, dreaminaStyleVideoProvider) : "";
  if (_0x21d1ed) {
    return _0x21d1ed;
  }
  const savedDreaminaProviderRouteModel = getSavedDreaminaProviderRouteModel(dreaminaEffectiveNodeData, {
    provider: dreaminaStyleVideoProvider,
    routeMode: dreaminaVideoRouteMode,
    taskType: dreaminaVideoTaskType,
    fallbackModel: _0x797a12
  });
  if (savedDreaminaProviderRouteModel) {
    return savedDreaminaProviderRouteModel;
  }
  const dreaminaStyleVideoCounterpartModel = resolveDreaminaStyleVideoCounterpartModel(_0x43f9f0, dreaminaStyleVideoProvider, {
    taskType: dreaminaVideoTaskType
  });
  const supportedRouteModel2 = ensureSupportedRouteModel(dreaminaVideoTaskType, dreaminaStyleVideoCounterpartModel, dreaminaStyleVideoProvider);
  if (supportedRouteModel2) {
    return supportedRouteModel2;
  }
  return ensureDreaminaStyleVideoModelForTask(dreaminaVideoTaskType, _0x797a12, dreaminaStyleVideoProvider);
}
export function buildDreaminaModelSelectionParamPatch(_0x14f1ae = {}, {
  model: _0x28f2d7,
  provider: _0xf2b91a,
  taskType: _0x12aeca,
  fallbackValues = {},
  restoreTargetParams = true,
  rememberCurrentModel = true
} = {}) {
  const dreaminaEffectiveNodeData = getDreaminaEffectiveNodeData(_0x14f1ae);
  const _0x7ed7d7 = String(_0x28f2d7 || "").trim();
  if (!_0x7ed7d7) {
    return {};
  }
  const dreaminaStyleVideoProvider = resolveDreaminaStyleVideoProvider(_0x7ed7d7, _0xf2b91a || dreaminaEffectiveNodeData?.provider);
  const plainGenerationParams = getPlainGenerationParams(dreaminaEffectiveNodeData?.generationParamsByModel);
  const _0x3ffd70 = String(dreaminaEffectiveNodeData?.model || "").trim();
  const dreaminaStyleVideoProvider2 = resolveDreaminaStyleVideoProvider(_0x3ffd70, dreaminaEffectiveNodeData?.provider);
  const dreaminaVideoRouteMode = normalizeDreaminaVideoRouteMode(dreaminaEffectiveNodeData?.dreaminaRouteMode, dreaminaEffectiveNodeData?.mode);
  const dreaminaRouteModelMemory = getDreaminaRouteModelMemory(dreaminaEffectiveNodeData);
  const plainGenerationParams2 = getPlainGenerationParams(plainGenerationParams[_0x7ed7d7]);
  Object.assign(dreaminaRouteModelMemory, getPlainGenerationParams(plainGenerationParams2[DREAMINA_ROUTE_MODEL_MEMORY_FIELD]));
  if (_0x3ffd70 && rememberCurrentModel) {
    rememberDreaminaRouteModel(dreaminaRouteModelMemory, dreaminaStyleVideoProvider2, dreaminaVideoRouteMode, _0x3ffd70);
    plainGenerationParams[_0x3ffd70] = {
      ...buildDreaminaModelParamSnapshot(dreaminaEffectiveNodeData),
      [DREAMINA_ROUTE_MODEL_MEMORY_FIELD]: dreaminaRouteModelMemory
    };
  }
  const _0x5c7dee = {
    ...buildDreaminaModelParamSnapshot(dreaminaEffectiveNodeData),
    ...getPlainGenerationParams(fallbackValues)
  };
  const _0x5144c2 = restoreTargetParams ? plainGenerationParams2 : {};
  const dreaminaVideoRouteMode2 = normalizeDreaminaVideoRouteMode(_0x5c7dee.dreaminaRouteMode, dreaminaEffectiveNodeData?.mode);
  const _0x1e15ab = String(_0x12aeca || "").trim();
  const dreaminaVideoTaskType = _0x1e15ab || resolveDreaminaVideoTaskType({
    routeMode: dreaminaVideoRouteMode2
  });
  const _0xefed9 = {
    ..._0x5c7dee,
    ..._0x5144c2,
    dreaminaRouteMode: dreaminaVideoRouteMode2
  };
  const dreaminaVideoAspectRatio = normalizeDreaminaVideoAspectRatio(_0xefed9.aspectRatio, {
    preserveAdaptive: true
  });
  const dreaminaStyleVideoResolution = normalizeDreaminaStyleVideoResolution(dreaminaVideoTaskType, _0x7ed7d7, _0xefed9.resolution, dreaminaStyleVideoProvider);
  const dreaminaStyleVideoDuration = normalizeDreaminaStyleVideoDuration(dreaminaVideoTaskType, _0x7ed7d7, _0xefed9.duration, dreaminaStyleVideoProvider);
  const _0x1bf1e3 = {
    ..._0x5144c2,
    dreaminaRouteMode: dreaminaVideoRouteMode2,
    aspectRatio: dreaminaVideoAspectRatio,
    duration: dreaminaStyleVideoDuration,
    [DREAMINA_ROUTE_MODEL_MEMORY_FIELD]: dreaminaRouteModelMemory
  };
  if (dreaminaStyleVideoResolution) {
    _0x1bf1e3.resolution = dreaminaStyleVideoResolution;
  }
  rememberDreaminaRouteModel(dreaminaRouteModelMemory, dreaminaStyleVideoProvider, dreaminaVideoRouteMode2, _0x7ed7d7);
  plainGenerationParams[_0x7ed7d7] = _0x1bf1e3;
  const generationModelSelectionDisplayPatch = buildGenerationModelSelectionDisplayPatch({
    nodeData: dreaminaEffectiveNodeData,
    fallbackNodeData: dreaminaEffectiveNodeData,
    modelId: _0x7ed7d7,
    generationParams: _0x1bf1e3
  });
  return {
    ...generationModelSelectionDisplayPatch,
    dreaminaRouteMode: dreaminaVideoRouteMode2,
    [DREAMINA_ROUTE_MODEL_MEMORY_FIELD]: dreaminaRouteModelMemory,
    generationParams: _0x1bf1e3,
    generationParamsByModel: plainGenerationParams
  };
}
export function buildDreaminaStorePatchFromNormalization(_0x18c4ba = {}, _0x38a3eb = {}) {
  const dreaminaEffectiveNodeData = getDreaminaEffectiveNodeData(_0x18c4ba);
  const _0x5d4d4b = {};
  const _0x34155a = {};
  Object.entries(_0x38a3eb || {}).forEach(([_0x58693c, _0x533426]) => {
    if (DREAMINA_VIDEO_PARAM_FIELD_IDS.has(_0x58693c)) {
      _0x34155a[_0x58693c] = _0x533426;
    } else {
      _0x5d4d4b[_0x58693c] = _0x533426;
    }
  });
  const _0x204b8a = Object.keys(_0x34155a).length ? buildDreaminaParamPatch({
    ...dreaminaEffectiveNodeData,
    ..._0x5d4d4b
  }, _0x34155a) : {};
  return {
    ..._0x5d4d4b,
    ..._0x204b8a
  };
}
export function buildDreaminaRouteModeUpdate({
  nextRouteMode: _0x3778dd,
  baseNodeData = {},
  incoming = [],
  nodes = {}
} = {}) {
  const dreaminaVideoRouteMode = normalizeDreaminaVideoRouteMode(_0x3778dd);
  const dreaminaEffectiveNodeData = getDreaminaEffectiveNodeData(baseNodeData);
  if (!dreaminaVideoRouteMode) {
    return {
      nodeData: dreaminaEffectiveNodeData,
      patch: {},
      edgeIdsToRemove: []
    };
  }
  if (!isDreaminaVideoRouteModeEnabled(dreaminaVideoRouteMode)) {
    return {
      disabled: true,
      nodeData: dreaminaEffectiveNodeData,
      patch: {},
      edgeIdsToRemove: []
    };
  }
  const _0x2e5436 = _0x2f9380 => {
    const _0x381b52 = Number(_0x2f9380?.createdAt);
    if (Number.isFinite(_0x381b52) && _0x381b52 > 0) {
      return _0x381b52;
    }
    const _0x166d6a = String(_0x2f9380?.id || "");
    const _0x23e98f = _0x166d6a.match(/(\d{10,})/g);
    if (_0x23e98f && _0x23e98f.length) {
      return Number(_0x23e98f[_0x23e98f.length - 1]) || 0;
    } else {
      return 0;
    }
  };
  const _0x5a3e27 = [];
  const _0x4967a2 = [];
  const _0x46aeda = [];
  const _0xb9ad4d = [];
  for (const _0x41f7ef of incoming || []) {
    const _0x4bb663 = nodes?.[_0x41f7ef.sourceId];
    const _0x59b401 = String(_0x4bb663?.type || "").toLowerCase();
    if (_0x59b401.includes("image")) {
      _0x5a3e27.push(_0x41f7ef);
    } else if (_0x59b401.includes("video")) {
      _0x4967a2.push(_0x41f7ef);
    } else if (_0x59b401.includes("audio")) {
      _0x46aeda.push(_0x41f7ef);
    } else if (dreaminaVideoRouteMode === "frames2video") {
      _0xb9ad4d.push(_0x41f7ef.id);
    }
  }
  if (dreaminaVideoRouteMode === "frames2video") {
    _0x4967a2.forEach(_0x419000 => _0xb9ad4d.push(_0x419000.id));
    _0x46aeda.forEach(_0x13214b => _0xb9ad4d.push(_0x13214b.id));
    _0x5a3e27.sort((_0x19ca56, _0x89580a) => _0x2e5436(_0x19ca56) - _0x2e5436(_0x89580a));
    while (_0x5a3e27.length > 2) {
      const _0x593561 = _0x5a3e27.shift();
      if (_0x593561?.id) {
        _0xb9ad4d.push(_0x593561.id);
      }
    }
  } else if (dreaminaVideoRouteMode === "multimodal2video") {
    const dreaminaStyleVideoInputLimits = getDreaminaStyleVideoInputLimits(dreaminaEffectiveNodeData?.model, dreaminaEffectiveNodeData?.provider);
    _0x5a3e27.sort((_0x5ee7f8, _0x5517b5) => _0x2e5436(_0x5ee7f8) - _0x2e5436(_0x5517b5));
    _0x4967a2.sort((_0x15b413, _0x5b3507) => _0x2e5436(_0x15b413) - _0x2e5436(_0x5b3507));
    _0x46aeda.sort((_0x3a6029, _0x4f196c) => _0x2e5436(_0x3a6029) - _0x2e5436(_0x4f196c));
    while (_0x5a3e27.length > dreaminaStyleVideoInputLimits.image) {
      const _0x20b4b1 = _0x5a3e27.shift();
      if (_0x20b4b1?.id) {
        _0xb9ad4d.push(_0x20b4b1.id);
      }
    }
    while (_0x4967a2.length > dreaminaStyleVideoInputLimits.video) {
      const _0x1b55fc = _0x4967a2.shift();
      if (_0x1b55fc?.id) {
        _0xb9ad4d.push(_0x1b55fc.id);
      }
    }
    while (_0x46aeda.length > dreaminaStyleVideoInputLimits.audio) {
      const _0x57a68b = _0x46aeda.shift();
      if (_0x57a68b?.id) {
        _0xb9ad4d.push(_0x57a68b.id);
      }
    }
  }
  const _0xed3565 = {
    imageCount: _0x5a3e27.length,
    videoCount: _0x4967a2.length,
    audioCount: _0x46aeda.length
  };
  const dreaminaVideoTaskType = resolveDreaminaVideoTaskType({
    routeMode: dreaminaVideoRouteMode,
    imageCount: _0xed3565.imageCount,
    videoCount: _0xed3565.videoCount,
    audioCount: _0xed3565.audioCount
  });
  const dreaminaStyleVideoProvider = resolveDreaminaStyleVideoProvider(dreaminaEffectiveNodeData?.model, dreaminaEffectiveNodeData?.provider);
  const _0x53eec2 = {
    provider: dreaminaStyleVideoProvider
  };
  const plainGenerationParams = getPlainGenerationParams(dreaminaEffectiveNodeData?.generationParamsByModel);
  const dreaminaRouteModelMemory = getDreaminaRouteModelMemory(dreaminaEffectiveNodeData);
  const dreaminaVideoRouteMode2 = normalizeDreaminaVideoRouteMode(dreaminaEffectiveNodeData?.dreaminaRouteMode, dreaminaEffectiveNodeData?.mode);
  const _0x5874a5 = String(dreaminaEffectiveNodeData?.model || "").trim();
  if (_0x5874a5) {
    rememberDreaminaRouteModel(dreaminaRouteModelMemory, dreaminaStyleVideoProvider, dreaminaVideoRouteMode2, _0x5874a5);
    plainGenerationParams[_0x5874a5] = {
      ...buildDreaminaModelParamSnapshot(dreaminaEffectiveNodeData),
      [DREAMINA_ROUTE_MODEL_MEMORY_FIELD]: dreaminaRouteModelMemory
    };
  }
  const rememberedDreaminaRouteModel = getRememberedDreaminaRouteModel(dreaminaRouteModelMemory, dreaminaStyleVideoProvider, dreaminaVideoRouteMode);
  const _0x363888 = rememberedDreaminaRouteModel && isDreaminaStyleVideoTaskModelSupported(dreaminaVideoTaskType, rememberedDreaminaRouteModel, dreaminaStyleVideoProvider) ? ensureDreaminaStyleVideoModelForTask(dreaminaVideoTaskType, rememberedDreaminaRouteModel, dreaminaStyleVideoProvider) : "";
  const dreaminaStyleVideoModelForTask = _0x363888 || ensureDreaminaStyleVideoModelForTask(dreaminaVideoTaskType, dreaminaEffectiveNodeData?.model, dreaminaStyleVideoProvider);
  if (dreaminaStyleVideoModelForTask) {
    _0x53eec2.model = dreaminaStyleVideoModelForTask;
  }
  const dreaminaStyleVideoResolution = normalizeDreaminaStyleVideoResolution(dreaminaVideoTaskType, dreaminaStyleVideoModelForTask, dreaminaEffectiveNodeData?.resolution || dreaminaEffectiveNodeData?.videoSize, dreaminaStyleVideoProvider);
  const dreaminaStyleVideoDuration = normalizeDreaminaStyleVideoDuration(dreaminaVideoTaskType, dreaminaStyleVideoModelForTask, dreaminaEffectiveNodeData?.duration, dreaminaStyleVideoProvider);
  const _0x4d45fb = {
    dreaminaRouteMode: dreaminaVideoRouteMode,
    duration: dreaminaStyleVideoDuration
  };
  if (dreaminaStyleVideoResolution) {
    _0x4d45fb.resolution = dreaminaStyleVideoResolution;
  }
  const dreaminaModelSelectionParamPatch = buildDreaminaModelSelectionParamPatch({
    ...dreaminaEffectiveNodeData,
    ..._0x53eec2,
    generationParamsByModel: plainGenerationParams,
    [DREAMINA_ROUTE_MODEL_MEMORY_FIELD]: dreaminaRouteModelMemory
  }, {
    model: dreaminaStyleVideoModelForTask,
    provider: dreaminaStyleVideoProvider,
    taskType: dreaminaVideoTaskType,
    fallbackValues: _0x4d45fb,
    rememberCurrentModel: false
  });
  const _0x52f1e3 = {
    ..._0x53eec2,
    ...dreaminaModelSelectionParamPatch
  };
  return {
    disabled: false,
    edgeIdsToRemove: _0xb9ad4d,
    nodeData: getDreaminaEffectiveNodeData({
      ...dreaminaEffectiveNodeData,
      ..._0x52f1e3
    }),
    patch: _0x52f1e3
  };
}
export function buildDreaminaParamSchemaFields({
  routeMode: _0x5af8e3,
  currentRatio: _0x38668f,
  currentResolution: _0x39d820,
  currentDuration: _0x1f9add,
  durationRange: _0x222021,
  resolutionOptions: _0x137b8b
} = {}) {
  const dreaminaVideoRouteMode = normalizeDreaminaVideoRouteMode(_0x5af8e3);
  const _0x2771bc = ["自适应", "1:1", "9:16", "16:9", "3:4", "4:3", "3:2", "2:3", "5:4", "4:5", "21:9"].map(_0x2220d1 => ({
    value: _0x2220d1,
    label: _0x2220d1,
    disabled: _0x2220d1 !== "自适应" && !DREAMINA_VIDEO_ALLOWED_RATIOS.includes(_0x2220d1)
  }));
  const _0x43fce2 = Array.isArray(_0x137b8b) ? _0x137b8b.filter(Boolean) : [];
  const _0x316880 = _0x43fce2.length ? _0x43fce2 : _0x39d820 ? [_0x39d820] : ["720p"];
  const _0x49fff2 = Array.isArray(_0x222021?.values) ? _0x222021.values.map(Number).filter(Number.isFinite) : [];
  const _0x37c0f5 = _0x222021?.optionLabels && typeof _0x222021.optionLabels === "object" && !Array.isArray(_0x222021.optionLabels) ? _0x222021.optionLabels : {};
  return {
    mode: {
      id: "dreaminaRouteMode",
      type: "segmented",
      label: "模式",
      defaultValue: dreaminaVideoRouteMode || "multimodal2video",
      variant: "pillMenu",
      options: [{
        value: "multimodal2video",
        label: "全能参考",
        selectedLabel: "全能参考"
      }, {
        value: "frames2video",
        label: "首尾帧",
        selectedLabel: "首尾帧"
      }]
    },
    resolution: {
      id: "resolution",
      type: "segmented",
      label: "分辨率",
      defaultValue: _0x39d820 || _0x316880[0] || "720p",
      options: _0x316880.map(_0x585430 => ({
        value: _0x585430,
        label: String(_0x585430).toLowerCase() === "4k" ? "4K" : _0x585430,
        disabled: _0x316880.length === 1
      }))
    },
    aspectRatio: {
      id: "aspectRatio",
      type: "segmented",
      label: "比例",
      defaultValue: _0x38668f || "自适应",
      options: _0x2771bc
    },
    duration: {
      id: "duration",
      type: "slider",
      label: "视频时长",
      defaultValue: Number(_0x1f9add) || Number(_0x222021?.min) || 5,
      min: Number(_0x222021?.min) || 4,
      max: Number(_0x222021?.max) || 15,
      step: Number(_0x222021?.step) || 1,
      variant: "durationPill",
      ...(_0x49fff2.length > 0 ? {
        options: _0x49fff2.map(_0x2c71e4 => {
          const _0xadaac1 = _0x37c0f5[String(_0x2c71e4)];
          const _0x1d431d = _0xadaac1 || _0x2c71e4 + "s";
          return {
            value: _0x2c71e4,
            label: _0x1d431d,
            displayLabel: _0x1d431d
          };
        })
      } : {})
    }
  };
}
