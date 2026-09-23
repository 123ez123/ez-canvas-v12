import { getExecutionManifest, sanitizeModelUiSchemaParams } from "../../src/manifests/index.js";
import { buildBodyFromMapping } from "./modelApiMappingEngine.js";
import { uploadModelApiMediaInputs } from "../mediaInputUploadRouter.js";
import { processInputAudiosPreserveOrder } from "../audioUploadApi.js";
import { processInputImagesPreserveOrder } from "../imageUploadApi.js";
import { buildRunningHubModelApiUrl, getRunningHubProviderProfileId, resolveRunningHubModelApiProfileId, resolveRunningHubModelApiBaseUrl } from "../../src/modules/runningHubProviderProfiles.js";
import { validateRunningHubAudioParameters } from "./runningHubAudioValidation.js";
function throwIfAborted(_0x37906d) {
  if (_0x37906d?.aborted) {
    throw new DOMException("生成已中断", "AbortError");
  }
}
function normalizeRefs(_0x1b5739, _0x1f3dda, _0x54cc24) {
  const _0x23555d = (_0x1f3dda.inputSlots?.fixedSlots || []).filter(_0x49ec0e => _0x49ec0e.kind === _0x54cc24);
  const _0x53525f = _0x1b5739[_0x54cc24 + "Refs"] || _0x1b5739["input" + _0x54cc24[0].toUpperCase() + _0x54cc24.slice(1) + "Urls"] || [];
  const set = new Set();
  return _0x53525f.map(_0x4f4bd9 => {
    const _0xda8b47 = typeof _0x4f4bd9 === "string" ? {
      url: _0x4f4bd9
    } : {
      ..._0x4f4bd9
    };
    let _0x1a9846 = String(_0xda8b47.refSlot || "").trim();
    if (_0x1a9846 && !_0x23555d.some(_0x7821b => _0x7821b.id === _0x1a9846)) {
      throw new Error("参考素材槽位无效，请重新连接");
    }
    if (!_0x1a9846) {
      _0x1a9846 = _0x23555d.find(_0x41dea1 => !set.has(_0x41dea1.id))?.id || "";
    }
    set.add(_0x1a9846);
    return {
      ..._0xda8b47,
      refSlot: _0x1a9846,
      url: String(_0xda8b47.url || "").trim()
    };
  });
}
const TRANSFORMS = Object.freeze({
  audioSlot: (_0x51cf58, {
    context: _0x22d991,
    spec: _0x155bf4
  }) => _0x22d991.audioBySlot[_0x155bf4.slot],
  first: _0x1effc1 => _0x1effc1?.[0],
  lines: _0x1972aa => String(_0x1972aa || "").split(/\r?\n/).map(_0x50ebf4 => _0x50ebf4.trim()).filter(Boolean),
  secondsToMilliseconds: _0xf3f552 => Math.round(Number(_0xf3f552) * 1000),
  parenthesisFilter: _0x347b7a => _0x347b7a ? 100 : 0
});
export async function buildRunningHubCatalogRequest(_0x9bd97a, _0x1aa316, _0x4b0c39, _0x2f4066 = {}) {
  const {
    modelManifest: modelManifest,
    executionManifest: executionManifest
  } = _0x4b0c39;
  const audioModelApi = executionManifest.extensions?.audioModelApi;
  if (!audioModelApi || modelManifest.provider !== "runninghub" || executionManifest.adapterType !== "modelApi") {
    throw new Error("RunningHub 音频执行配置缺失");
  }
  throwIfAborted(_0x9bd97a.signal);
  const runningHubModelApiProfileId = resolveRunningHubModelApiProfileId(modelManifest.modelId, getRunningHubProviderProfileId(_0x9bd97a));
  const _0x3b516c = _0x2f4066.getProviderConfig?.(runningHubModelApiProfileId) || {};
  const _0x5805a5 = String(_0x3b516c.modelApiKey || _0x9bd97a.apiKey || _0x3b516c.apiKey || "").trim();
  if (!_0x5805a5) {
    throw new Error("RunningHub API Key 未配置，请在设置中配置");
  }
  const refs = normalizeRefs(_0x9bd97a, modelManifest, "audio");
  const refs2 = normalizeRefs(_0x9bd97a, modelManifest, "image");
  const generationParams = _0x9bd97a.generationParams || {};
  validateRunningHubAudioParameters(modelManifest, audioModelApi, _0x1aa316, generationParams, refs, refs2);
  const _0x301596 = sanitizeModelUiSchemaParams(modelManifest.modelId, generationParams, {
    includeDefaults: true
  });
  const _0x61b34f = {
    getProviderConfig: _0x2f4066.getProviderConfig,
    processInputAudios: _0x2f4066.processInputAudios || processInputAudiosPreserveOrder,
    processInputImages: _0x2f4066.processInputImages || processInputImagesPreserveOrder
  };
  const _0x1bcecc = {
    apiKey: _0x5805a5,
    providerProfileId: runningHubModelApiProfileId,
    apiUrl: resolveRunningHubModelApiBaseUrl(runningHubModelApiProfileId),
    strictUpload: true,
    uploadOptions: {
      signal: _0x9bd97a.signal
    }
  };
  const _0x3860bf = refs.length ? await uploadModelApiMediaInputs("audio", refs.map(_0x3879a0 => _0x3879a0.url), _0x61b34f, _0x1bcecc) : [];
  throwIfAborted(_0x9bd97a.signal);
  const _0x5c8a7f = refs2.length ? await uploadModelApiMediaInputs("image", refs2.map(_0x257323 => _0x257323.url), _0x61b34f, _0x1bcecc) : [];
  throwIfAborted(_0x9bd97a.signal);
  if (_0x3860bf.length !== refs.length || _0x3860bf.some(_0x4a909a => !_0x4a909a) || _0x5c8a7f.length !== refs2.length) {
    throw new Error("参考素材上传不完整");
  }
  const _0x3716fc = Object.fromEntries(refs.map((_0x104aa3, _0x4881a7) => [_0x104aa3.refSlot, _0x3860bf[_0x4881a7]]));
  const bodyFromMapping = await buildBodyFromMapping({
    bodyMapping: executionManifest.bodyMapping,
    context: {
      payload: {
        ..._0x9bd97a,
        generationParams: _0x301596
      },
      finalPrompt: _0x1aa316,
      inputAudios: _0x3860bf,
      inputImages: _0x5c8a7f,
      audioBySlot: _0x3716fc
    },
    transforms: TRANSFORMS
  });
  const voiceOverride = audioModelApi.rules?.voiceOverride;
  if (voiceOverride && (!voiceOverride.mode || generationParams[voiceOverride.mode] === "custom") && String(_0x301596[voiceOverride.custom] || "").trim()) {
    bodyFromMapping[voiceOverride.target] = String(_0x301596[voiceOverride.custom]).trim();
  }
  if (audioModelApi.rules?.controlMode === "murekaBgm" && !_0x1aa316) {
    delete bodyFromMapping.prompt;
  }
  const _0x42c4eb = [];
  for (const _0x4e1681 of audioModelApi.preparations || []) {
    if (_0x4e1681.toggle && _0x301596[_0x4e1681.toggle] !== true) {
      continue;
    }
    if (bodyFromMapping[_0x4e1681.targetField]) {
      continue;
    }
    const _0x3280b9 = _0x3716fc[_0x4e1681.slot];
    if (!_0x3280b9) {
      continue;
    }
    const executionManifest2 = getExecutionManifest(_0x4e1681.executionId);
    if (!executionManifest2?.extensions?.audioPreparation || executionManifest2.provider !== "runninghub") {
      throw new Error("RunningHub 音频前处理配置缺失");
    }
    _0x42c4eb.push({
      ..._0x4e1681,
      apiUrl: buildRunningHubModelApiUrl(runningHubModelApiProfileId, executionManifest2.endpoint),
      body: {
        [_0x4e1681.inputField]: _0x3280b9,
        ...(_0x4e1681.purpose ? {
          purpose: _0x4e1681.purpose
        } : {})
      }
    });
  }
  const _0x1fa610 = String(_0x9bd97a.installId || "").trim();
  return {
    url: "/api/v2/proxy/image",
    headers: {
      "Content-Type": "application/json",
      ...(_0x1fa610 ? {
        "X-AIC-Install-Id": _0x1fa610
      } : {})
    },
    body: {
      apiUrl: buildRunningHubModelApiUrl(runningHubModelApiProfileId, executionManifest.endpoint),
      apiKey: _0x5805a5,
      ...bodyFromMapping
    },
    responseMapping: executionManifest.responseMapping,
    isProxy: true,
    adapterTrace: {
      source: "manifest",
      modelId: modelManifest.modelId,
      executionId: executionManifest.id
    },
    meta: {
      provider: "runninghub",
      adapterType: "modelApi",
      model: modelManifest.modelId,
      executionId: executionManifest.id,
      providerProfileId: runningHubModelApiProfileId,
      rhProviderProfileId: runningHubModelApiProfileId,
      apiUrl: resolveRunningHubModelApiBaseUrl(runningHubModelApiProfileId),
      isRunningHubAudioModelApi: true,
      audioWorkflowKey: modelManifest.modelId,
      audioWorkflowLabel: modelManifest.displayName,
      nodeId: String(_0x9bd97a.nodeId || ""),
      installId: _0x1fa610,
      prompt: _0x1aa316,
      preparations: _0x42c4eb
    }
  };
}
function extractPreparationValue(_0xdae1fc, _0x5c519) {
  const _0x1525de = Array.isArray(_0xdae1fc?.results) ? _0xdae1fc.results : [];
  const _0x5aeb08 = _0x1525de.filter(_0x57a1b4 => _0x57a1b4?.outputType === "text" && typeof _0x57a1b4.text === "string").map(_0x1553a7 => _0x1553a7.text.trim()).filter(Boolean);
  if (_0x5c519 === "id") {
    if (_0x5aeb08.length !== 1 || !/^[A-Za-z0-9_-]{1,64}$/.test(_0x5aeb08[0])) {
      throw new Error("Mureka 前处理未返回有效素材 ID");
    }
    return {
      id: _0x5aeb08[0]
    };
  }
  for (const _0x48e802 of _0x5aeb08) {
    let _0x29d036;
    try {
      _0x29d036 = JSON.parse(_0x48e802);
    } catch {
      continue;
    }
    if (_0x29d036 && typeof _0x29d036 === "object" && typeof _0x29d036.coverFeatureId === "string" && _0x29d036.coverFeatureId.trim()) {
      return _0x29d036;
    }
  }
  throw new Error("翻唱前处理未返回 coverFeatureId；请核对厂商返回格式，或关闭先提取原曲特征使用直接翻唱");
}
export async function prepareRunningHubCatalogRequest(_0x2e07db, {
  submitAndPoll: _0x234874,
  signal: _0x5f32bf
} = {}) {
  const preparations = _0x2e07db.meta?.preparations || [];
  if (!preparations.length) {
    return _0x2e07db;
  }
  const _0x279032 = {
    ..._0x2e07db.body
  };
  for (const _0x397555 of preparations) {
    throwIfAborted(_0x5f32bf);
    const _0x2194df = await _0x234874({
      ..._0x2e07db,
      body: {
        apiUrl: _0x397555.apiUrl,
        apiKey: _0x279032.apiKey,
        ..._0x397555.body
      },
      meta: {
        ..._0x2e07db.meta,
        preparations: []
      }
    });
    throwIfAborted(_0x5f32bf);
    const preparationValue = extractPreparationValue(_0x2194df, _0x397555.resultType);
    _0x279032[_0x397555.targetField] = _0x397555.resultType === "id" ? preparationValue.id : preparationValue.coverFeatureId.trim();
    if (_0x397555.resultType === "coverFeatures" && !_0x279032.lyrics) {
      _0x279032.lyrics = String(preparationValue.lyrics || "").trim();
    }
    if (_0x397555.resultType === "coverFeatures" && (_0x279032.lyrics.length < 10 || _0x279032.lyrics.length > 1000)) {
      throw new Error("翻唱前处理后的歌词必须为 10–1000 字符");
    }
  }
  return {
    ..._0x2e07db,
    body: _0x279032,
    meta: {
      ..._0x2e07db.meta,
      preparations: []
    }
  };
}
