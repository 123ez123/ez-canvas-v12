import { resolveRunningHubHailuoH3OmniPayload } from "./runningHubHailuoH3OmniResolver.js";
import { resolveRunningHubHailuoH3AudioDrivenPayload } from "./runningHubHailuoH3AudioDrivenResolver.js";
import { normalizeRunningHubInstanceType } from "../../../src/modules/runningHubInstanceTypes.js";
const VIDEO_MATTING_MAX_SOURCE_VIDEO_BYTES = 31457280;
const VIDEO_MATTING_SOURCE_VIDEO_TOO_LARGE_MESSAGE = "裁剪后视频仍超过 30MB，请继续裁剪或压缩";
const RUNNINGHUB_WORKFLOW_PAYLOAD_RESOLVERS = Object.freeze({
  runninghubVideoV54: resolveRunningHubVideoV54Payload,
  runninghubBerniniVideoReplaceV1: resolveRunningHubBerniniVideoReplaceV1Payload,
  runninghubLtx23FullVideo: resolveRunningHubLtx23FullVideoPayload,
  runninghubWan22Video: resolveRunningHubWan22VideoPayload,
  runninghubVideoMatting: resolveRunningHubVideoMattingPayload,
  runninghubHailuoH3AudioDriven: resolveRunningHubHailuoH3AudioDrivenPayload,
  runninghubHailuoH3Omni: resolveRunningHubHailuoH3OmniPayload
});
const RH_WAN22_RATIO_PAIRS = Object.freeze({
  "9:16": Object.freeze({
    widthRatio: 9,
    heightRatio: 16
  }),
  "16:9": Object.freeze({
    widthRatio: 16,
    heightRatio: 9
  }),
  "1:1": Object.freeze({
    widthRatio: 1,
    heightRatio: 1
  }),
  "4:3": Object.freeze({
    widthRatio: 4,
    heightRatio: 3
  }),
  "3:4": Object.freeze({
    widthRatio: 3,
    heightRatio: 4
  }),
  "3:2": Object.freeze({
    widthRatio: 3,
    heightRatio: 2
  }),
  "2:3": Object.freeze({
    widthRatio: 2,
    heightRatio: 3
  }),
  "21:9": Object.freeze({
    widthRatio: 21,
    heightRatio: 9
  }),
  "9:21": Object.freeze({
    widthRatio: 9,
    heightRatio: 21
  }),
  "5:4": Object.freeze({
    widthRatio: 5,
    heightRatio: 4
  }),
  "4:5": Object.freeze({
    widthRatio: 4,
    heightRatio: 5
  }),
  "2:1": Object.freeze({
    widthRatio: 2,
    heightRatio: 1
  }),
  "1:2": Object.freeze({
    widthRatio: 1,
    heightRatio: 2
  })
});
const RH_WAN22_RESOLUTION_OPTIONS = Object.freeze([832, 1024, 1280, 1440]);
const RH_LTX23_RESOLUTION_OPTIONS = Object.freeze([1024, 1280, 1440, 1600, 1920]);
const RH_LTX23_FPS_OPTIONS = Object.freeze([16, 24, 30]);
const RH_VIDEO_WORKFLOW_DEFAULT_RATIO = "1:1";
export function getRunningHubWorkflowPayloadResolver(_0x3a3a96) {
  const _0x1e3f97 = String(_0x3a3a96 || "").trim();
  return RUNNINGHUB_WORKFLOW_PAYLOAD_RESOLVERS[_0x1e3f97] || null;
}
async function resolveRunningHubVideoV54Payload({
  executionManifest: _0x540128,
  payload: _0x359e49,
  finalPrompt: _0x2d7c5a,
  apiKey: _0x3d1a35,
  ctx: _0x236d2f,
  helpers: _0xa9ce98
}) {
  const mapping = _0x540128.mapping || {};
  const _0x4d449f = [];
  const {
    buildOpenApiVideoWorkflowRequest: buildOpenApiVideoWorkflowRequest,
    getMappedValue: getMappedValue,
    normalizeRhVideoResolution: normalizeRhVideoResolution,
    pushManifestNode: pushManifestNode,
    resolveRunningHubFirstImageInput: resolveRunningHubFirstImageInput,
    resolveRunningHubOptionalVideoInput: resolveRunningHubOptionalVideoInput,
    resolveRunningHubVideoInput: resolveRunningHubVideoInput,
    sourceVideoMissingMessage: sourceVideoMissingMessage,
    sourceVideoUploadFailedMessage: sourceVideoUploadFailedMessage
  } = _0xa9ce98;
  const _0x5db02b = String(_0x2d7c5a || "").trim() || "4K，高质量";
  pushManifestNode(_0x4d449f, mapping.promptNode, _0x5db02b);
  pushManifestNode(_0x4d449f, mapping.characterIntegrationNode, _0x359e49.characterIntegration === true ? "true" : "false");
  const _0x935a9e = String(_0x359e49.controlMode || "").trim();
  const mappedValue = getMappedValue(_0x935a9e, mapping.controlModeNode, "0");
  pushManifestNode(_0x4d449f, mapping.controlModeNode, mappedValue);
  pushManifestNode(_0x4d449f, mapping.resolutionNode, normalizeRhVideoResolution(_0x359e49.rhVideoResolution, mapping.resolutionNode?.defaultValue));
  const _0x549fca = Number(_0x359e49.frameRate ?? _0x359e49.rhVideoFps ?? mapping.fpsNode?.defaultValue);
  const _0x42b10f = Number.isFinite(_0x549fca) ? Math.trunc(_0x549fca) : 24;
  pushManifestNode(_0x4d449f, mapping.fpsNode, _0x42b10f);
  const _0x54056b = Number(_0x359e49.frameCount ?? _0x359e49.rhVideoFrames ?? mapping.sourceVideoNode?.frameCountDefaultValue);
  const _0x21429c = Number.isFinite(_0x54056b) ? Math.max(0, Math.trunc(_0x54056b)) : 0;
  pushManifestNode(_0x4d449f, mapping.sourceVideoNode, _0x21429c, {
    fieldName: mapping.sourceVideoNode?.frameCountFieldName
  });
  const runningHubVideoInput = await resolveRunningHubVideoInput(_0x359e49, _0x3d1a35, {
    missingMessage: sourceVideoMissingMessage,
    uploadFailedMessage: sourceVideoUploadFailedMessage
  });
  pushManifestNode(_0x4d449f, mapping.sourceVideoNode, runningHubVideoInput);
  const runningHubFirstImageInput = await resolveRunningHubFirstImageInput(_0x359e49, _0x3d1a35, _0x236d2f, {
    required: true,
    missingMessage: "请接入参考图",
    uploadFailedMessage: "参考图上传失败"
  });
  if (runningHubFirstImageInput) {
    pushManifestNode(_0x4d449f, mapping.refImageNode, runningHubFirstImageInput);
  }
  const runningHubOptionalVideoInput = await resolveRunningHubOptionalVideoInput(_0x359e49, _0x3d1a35, "maskVideoUrl");
  if (runningHubOptionalVideoInput) {
    pushManifestNode(_0x4d449f, mapping.maskVideoNode, runningHubOptionalVideoInput);
  }
  const runningHubFirstImageInput2 = await resolveRunningHubFirstImageInput(_0x359e49, _0x3d1a35, _0x236d2f, {
    field: "firstFrameUrl",
    uploadFailedMessage: "首帧上传失败"
  });
  if (runningHubFirstImageInput2) {
    pushManifestNode(_0x4d449f, mapping.firstFrameNode, runningHubFirstImageInput2);
    pushManifestNode(_0x4d449f, mapping.firstFrameEnabledNode, mapping.firstFrameEnabledNode?.value ?? "1");
  }
  const _0x47ee08 = String(_0x359e49.specialMode || _0x359e49.rhSpecialMode || "");
  const _0x1fa95a = _0x47ee08 === "cameraMove";
  const _0x280c2c = !_0x1fa95a && _0x359e49.subtractSubject === true;
  if (_0x280c2c) {
    pushManifestNode(_0x4d449f, mapping.subtractSubjectNode, mapping.subtractSubjectNode?.value ?? "true");
  }
  const _0x360134 = !_0x1fa95a && (runningHubOptionalVideoInput || _0x280c2c);
  if (_0x360134) {
    const _0x48abc4 = Number(_0x359e49.maskExpansion);
    const _0x4adc65 = Number.isFinite(_0x48abc4) ? _0x48abc4 : mapping.maskExpansionNode?.defaultValue ?? 25;
    pushManifestNode(_0x4d449f, mapping.maskExpansionNode, _0x4adc65);
    pushManifestNode(_0x4d449f, mapping.maskRectNode, _0x359e49.maskRect === true ? mapping.maskRectNode?.trueValue ?? "1" : mapping.maskRectNode?.falseValue ?? "0");
    pushManifestNode(_0x4d449f, mapping.maskParamsEnabledNode, mapping.maskParamsEnabledNode?.value ?? "1");
  }
  if (_0x47ee08 === "longVideoOverlay" || _0x47ee08 === "cameraMove") {
    pushManifestNode(_0x4d449f, mapping.specialModeNode, getMappedValue(_0x47ee08, mapping.specialModeNode, ""));
  }
  if (_0x47ee08 === "longVideoOverlay") {
    pushManifestNode(_0x4d449f, mapping.longVideoOverlayNode, mapping.longVideoOverlayNode?.value ?? "1");
  }
  const _0xf7aa47 = Number(_0x359e49.breastJiggle ?? _0x359e49.rhBreastJiggle ?? 0);
  const _0x4d38ca = Number.isFinite(_0xf7aa47) ? Math.max(0, Math.min(1, Math.round(_0xf7aa47 * 20) / 20)) : 0;
  if (_0x4d38ca > 0) {
    pushManifestNode(_0x4d449f, mapping.breastJiggleNode, Number(_0x4d38ca.toFixed(2)));
    pushManifestNode(_0x4d449f, mapping.breastJiggleEnabledNode, mapping.breastJiggleEnabledNode?.value ?? "true");
  }
  return buildOpenApiVideoWorkflowRequest({
    executionManifest: _0x540128,
    payload: _0x359e49,
    apiKey: _0x3d1a35,
    nodeInfoList: _0x4d449f
  });
}
function normalizeBerniniInputMode(_0x4b900f) {
  const _0x297d26 = String(_0x4b900f || "").trim();
  if (["none", "image", "video", "videoImage", "videoVideo"].includes(_0x297d26)) {
    return _0x297d26;
  } else {
    return "none";
  }
}
function resolveBerniniFunctionForMode(_0x448103, _0x46d2c9 = "") {
  const _0x276c11 = {
    none: ["t2v"],
    image: ["i2v", "r2v"],
    video: ["v2v", "mv2v"],
    videoImage: ["vi2v", "rv2v", "vrc2v"],
    videoVideo: ["ads2v"]
  };
  const berniniInputMode = normalizeBerniniInputMode(_0x448103);
  const none = _0x276c11[berniniInputMode] || _0x276c11.none;
  const _0x448070 = String(_0x46d2c9 || "").trim();
  if (none.includes(_0x448070)) {
    return _0x448070;
  } else {
    return none[0];
  }
}
function resolveBerniniModeValue(_0x45883a, _0x4abfec = "") {
  const _0x3d9783 = {
    t2v: "0",
    i2v: "1",
    v2v: "2",
    r2v: "3",
    vi2v: "4",
    rv2v: "5",
    ads2v: "6",
    vrc2v: "7",
    mv2v: "8"
  };
  return _0x3d9783[resolveBerniniFunctionForMode(_0x45883a, _0x4abfec)] || "0";
}
function normalizeBerniniResolutionBase(_0x52f3a1) {
  const _0x5d5c6e = Number(_0x52f3a1);
  if ([832, 1024, 1280, 1440].includes(_0x5d5c6e)) {
    return _0x5d5c6e;
  } else {
    return 1024;
  }
}
function parseBerniniAspectRatio(_0x3b736d) {
  const _0x3311fe = String(_0x3b736d || "16:9").trim();
  const _0x5e91f6 = _0x3311fe.toLowerCase();
  if (_0x3311fe === "自适应" || _0x5e91f6 === "auto" || _0x5e91f6 === "adaptive") {
    return {
      widthRatio: 16,
      heightRatio: 9
    };
  }
  const [_0x3eb686, _0x222387] = _0x3311fe.split(":");
  const _0x3590ad = Number(_0x3eb686);
  const _0x3a8dbc = Number(_0x222387);
  if (_0x3590ad > 0 && _0x3a8dbc > 0) {
    return {
      widthRatio: _0x3590ad,
      heightRatio: _0x3a8dbc
    };
  }
  return {
    widthRatio: 16,
    heightRatio: 9
  };
}
function resolveBerniniAspectRatioValue(_0x418462 = {}) {
  const rhBerniniAspectRatio = _0x418462.rhBerniniAspectRatio ?? _0x418462.generationParams?.rhBerniniAspectRatio ?? _0x418462.resolvedRatioLabel ?? _0x418462.aspectRatio;
  const _0x5535e8 = String(rhBerniniAspectRatio || "").trim();
  const _0x2dfdf8 = _0x5535e8.toLowerCase();
  if (_0x5535e8 === "自适应" || _0x2dfdf8 === "auto" || _0x2dfdf8 === "adaptive") {
    return _0x418462.resolvedRatioLabel || _0x418462.aspectRatio || "16:9";
  }
  return rhBerniniAspectRatio;
}
function roundBerniniDimensionToEight(_0x59c0a3) {
  return Math.max(8, Math.round(Number(_0x59c0a3 || 0) / 8) * 8);
}
function resolveBerniniDimensions({
  resolutionBase: _0x32576d,
  aspectRatio: _0x48320e
} = {}) {
  const berniniResolutionBase = normalizeBerniniResolutionBase(_0x32576d);
  const {
    widthRatio: widthRatio,
    heightRatio: heightRatio
  } = parseBerniniAspectRatio(_0x48320e);
  if (widthRatio >= heightRatio) {
    return {
      width: berniniResolutionBase,
      height: roundBerniniDimensionToEight(berniniResolutionBase * heightRatio / widthRatio)
    };
  }
  return {
    width: roundBerniniDimensionToEight(berniniResolutionBase * widthRatio / heightRatio),
    height: berniniResolutionBase
  };
}
async function resolveRunningHubBerniniVideoReplaceV1Payload({
  executionManifest: _0x24f768,
  payload: _0xcfbedc,
  finalPrompt: _0x342f4c,
  apiKey: _0x604d7b,
  ctx: _0xa77c2a,
  helpers: _0x48b25e
}) {
  const mapping = _0x24f768.mapping || {};
  const _0x40d381 = [];
  const {
    buildOpenApiVideoWorkflowRequest: buildOpenApiVideoWorkflowRequest,
    pushManifestNode: pushManifestNode,
    resolveRunningHubFirstImageInput: resolveRunningHubFirstImageInput,
    resolveRunningHubOptionalVideoInput: resolveRunningHubOptionalVideoInput,
    resolveRunningHubVideoInput: resolveRunningHubVideoInput
  } = _0x48b25e;
  let _0x3eadde = "";
  if (String(_0xcfbedc.videoUrl || "").trim() || _0xcfbedc.videoFile) {
    _0x3eadde = await resolveRunningHubVideoInput(_0xcfbedc, _0x604d7b, {
      missingMessage: "请接入源视频",
      uploadFailedMessage: "源视频上传失败"
    });
  }
  const runningHubFirstImageInput = await resolveRunningHubFirstImageInput(_0xcfbedc, _0x604d7b, _0xa77c2a, {
    required: false,
    missingMessage: "请接入参考图像"
  });
  const runningHubOptionalVideoInput = await resolveRunningHubOptionalVideoInput(_0xcfbedc, _0x604d7b, "referenceVideoUrl");
  const _0x19518c = _0x3eadde ? runningHubOptionalVideoInput ? "videoVideo" : runningHubFirstImageInput ? "videoImage" : "video" : runningHubFirstImageInput ? "image" : "none";
  if (runningHubOptionalVideoInput && !_0x3eadde) {
    throw new Error("参考视频需要同时接入源视频");
  }
  const berniniModeValue = resolveBerniniModeValue(_0x19518c, _0xcfbedc.rhBerniniFunction ?? _0xcfbedc.generationParams?.rhBerniniFunction);
  const berniniDimensions = resolveBerniniDimensions({
    resolutionBase: _0xcfbedc.rhVideoResolution ?? _0xcfbedc.generationParams?.rhVideoResolution ?? _0xcfbedc.rhBerniniResolutionBase ?? _0xcfbedc.generationParams?.rhBerniniResolutionBase,
    aspectRatio: resolveBerniniAspectRatioValue(_0xcfbedc)
  });
  if (_0x3eadde) {
    pushManifestNode(_0x40d381, mapping.sourceVideoNode, _0x3eadde);
  }
  if (runningHubFirstImageInput && _0x19518c !== "videoVideo") {
    pushManifestNode(_0x40d381, mapping.refImageNode, runningHubFirstImageInput);
  }
  pushManifestNode(_0x40d381, mapping.modeNode, berniniModeValue);
  const _0x12e950 = Number(_0xcfbedc.rhVideoFps ?? mapping.fpsNode?.value);
  const _0x4686cd = Number.isFinite(_0x12e950) ? Math.trunc(_0x12e950) : 24;
  pushManifestNode(_0x40d381, mapping.fpsNode, String(_0x4686cd));
  const _0x44e0a4 = Number(_0xcfbedc.rhVideoFrames ?? mapping.framesNode?.value);
  const _0x24f964 = Number.isFinite(_0x44e0a4) ? Math.max(0, Math.trunc(_0x44e0a4)) : 0;
  pushManifestNode(_0x40d381, mapping.framesNode, String(_0x24f964));
  pushManifestNode(_0x40d381, mapping.widthNode, berniniDimensions.width);
  pushManifestNode(_0x40d381, mapping.heightNode, berniniDimensions.height);
  pushManifestNode(_0x40d381, mapping.promptNode, _0x342f4c || "");
  if (_0x19518c === "videoVideo") {
    pushManifestNode(_0x40d381, mapping.referenceVideoNode, runningHubOptionalVideoInput);
  }
  return buildOpenApiVideoWorkflowRequest({
    executionManifest: _0x24f768,
    payload: _0xcfbedc,
    apiKey: _0x604d7b,
    nodeInfoList: _0x40d381
  });
}
function getLtx23PayloadPathValue(_0x5002fb = {}, _0x49d48a = "") {
  const _0xc5e936 = String(_0x49d48a || "").trim();
  if (!_0xc5e936) {
    return undefined;
  }
  return _0xc5e936.split(".").reduce((_0x58fe09, _0x3a3c85) => {
    if (_0x58fe09 === undefined || _0x58fe09 === null) {
      return undefined;
    }
    return _0x58fe09[_0x3a3c85];
  }, _0x5002fb);
}
function hasLtx23InputValue(_0x5b3149) {
  if (_0x5b3149 === undefined || _0x5b3149 === null) {
    return false;
  }
  if (typeof _0x5b3149 === "string") {
    return _0x5b3149.trim() !== "";
  }
  if (Array.isArray(_0x5b3149)) {
    return _0x5b3149.some(_0x176c2e => hasLtx23InputValue(_0x176c2e));
  }
  return true;
}
function resolveLtx23FirstPresentField(_0x315917 = {}, _0x50026c = []) {
  for (const _0x559b60 of _0x50026c) {
    const ltx23PayloadPathValue = getLtx23PayloadPathValue(_0x315917, _0x559b60);
    if (hasLtx23InputValue(ltx23PayloadPathValue)) {
      return ltx23PayloadPathValue;
    }
  }
  return undefined;
}
async function uploadLtx23OptionalImage({
  payload: _0x4b3633,
  apiKey: _0x1cefb5,
  ctx: _0x58612c,
  fields: _0x6d1d2e,
  rawValue: _0x584715
}) {
  const _0x26210a = _0x584715 !== undefined ? _0x584715 : resolveLtx23FirstPresentField(_0x4b3633, _0x6d1d2e);
  if (!hasLtx23InputValue(_0x26210a)) {
    return "";
  }
  const processInputImages = _0x58612c?.processInputImages;
  if (typeof processInputImages !== "function") {
    throw new Error("缺少 RunningHUB 图片上传能力");
  }
  const _0x3c299e = (Array.isArray(_0x26210a) ? _0x26210a : [_0x26210a]).filter(_0x146686 => hasLtx23InputValue(_0x146686));
  const _0x2089b1 = await processInputImages(_0x3c299e, _0x1cefb5, {
    applyInputQualityProfile: true,
    provider: "runninghub",
    strictUpload: true
  });
  const _0x1d7c9d = String(_0x2089b1?.[0] || "").trim();
  if (!_0x1d7c9d) {
    throw new Error("图片参考上传失败：未返回有效图片地址，请重试或重新选择图片");
  }
  return _0x1d7c9d;
}
async function uploadLtx23OptionalAudio({
  payload: _0x12354f,
  apiKey: _0x1aae75,
  helpers: _0x4b9ab7,
  rawValue: _0x306987
}) {
  const ltx23PayloadPathValue = getLtx23PayloadPathValue(_0x12354f, "audioFile");
  if (!hasLtx23InputValue(_0x306987) && !hasLtx23InputValue(ltx23PayloadPathValue)) {
    return "";
  }
  const resolveRunningHubAudioInput = _0x4b9ab7?.resolveRunningHubAudioInput;
  if (typeof resolveRunningHubAudioInput !== "function") {
    throw new Error("缺少 RunningHUB 音频上传能力");
  }
  const _0x47e6fc = hasLtx23InputValue(_0x306987) ? {
    ..._0x12354f,
    audioUrl: _0x306987
  } : _0x12354f;
  const runningHubAudioInput = await resolveRunningHubAudioInput(_0x47e6fc, _0x1aae75, {
    required: true,
    missingMessage: "音频参考上传失败"
  });
  return String(runningHubAudioInput || "").trim();
}
function resolveLtx23AspectRatio(_0x28d576 = {}) {
  const _0x1f3fc0 = String(_0x28d576.rhLtx23AspectRatio ?? _0x28d576.generationParams?.rhLtx23AspectRatio ?? _0x28d576.resolvedRatioLabel ?? _0x28d576.generationParams?.resolvedRatioLabel ?? _0x28d576.aspectRatio ?? _0x28d576.generationParams?.aspectRatio ?? RH_VIDEO_WORKFLOW_DEFAULT_RATIO).trim();
  const _0x3bd89d = _0x1f3fc0.toLowerCase();
  const _0x201197 = _0x1f3fc0 === "自适应" || _0x3bd89d === "auto" || _0x3bd89d === "adaptive" ? String(_0x28d576.resolvedRatioLabel || _0x28d576.generationParams?.resolvedRatioLabel || _0x28d576.aspectRatio || _0x28d576.generationParams?.aspectRatio || RH_VIDEO_WORKFLOW_DEFAULT_RATIO).trim() : _0x1f3fc0;
  if (RH_WAN22_RATIO_PAIRS[_0x201197]) {
    return _0x201197;
  } else {
    return RH_VIDEO_WORKFLOW_DEFAULT_RATIO;
  }
}
function resolveLtx23Resolution(_0x10080 = {}) {
  const _0x30680b = Number(_0x10080.rhVideoResolution ?? _0x10080.generationParams?.rhVideoResolution ?? 1280);
  if (RH_LTX23_RESOLUTION_OPTIONS.includes(_0x30680b)) {
    return _0x30680b;
  } else {
    return 1280;
  }
}
function resolveLtx23Dimensions(_0x1ed09e = {}) {
  const {
    widthRatio: widthRatio,
    heightRatio: heightRatio
  } = RH_WAN22_RATIO_PAIRS[resolveLtx23AspectRatio(_0x1ed09e)] || RH_WAN22_RATIO_PAIRS[RH_VIDEO_WORKFLOW_DEFAULT_RATIO];
  const ltx23Resolution = resolveLtx23Resolution(_0x1ed09e);
  if (widthRatio === heightRatio) {
    return {
      width: ltx23Resolution,
      height: ltx23Resolution
    };
  }
  if (widthRatio > heightRatio) {
    return {
      width: ltx23Resolution,
      height: ceilWan22DimensionToSixteen(ltx23Resolution * heightRatio / widthRatio)
    };
  }
  return {
    width: ceilWan22DimensionToSixteen(ltx23Resolution * widthRatio / heightRatio),
    height: ltx23Resolution
  };
}
function resolveLtx23Seconds(_0x1a3a92 = {}, _0x15c401 = {}) {
  const _0x351e2f = Number(_0x1a3a92.rhVideoSeconds ?? _0x1a3a92.generationParams?.rhVideoSeconds ?? _0x15c401.secondsNode?.defaultValue ?? 8);
  if (Number.isFinite(_0x351e2f)) {
    return Math.max(1, Math.trunc(_0x351e2f));
  } else {
    return 8;
  }
}
function resolveLtx23Fps(_0x4d2f64 = {}, _0x4aada9 = {}) {
  const _0x127627 = Number(_0x4d2f64.rhVideoFps ?? _0x4d2f64.generationParams?.rhVideoFps ?? _0x4aada9.fpsNode?.defaultValue ?? 24);
  if (RH_LTX23_FPS_OPTIONS.includes(_0x127627)) {
    return _0x127627;
  } else {
    return 24;
  }
}
async function resolveRunningHubLtx23FullVideoPayload({
  executionManifest: _0x4ef3cd,
  payload: _0x3be8a9,
  finalPrompt: _0x1d47f3,
  apiKey: _0xec2522,
  ctx: _0x37e3af,
  helpers: _0xa7a827
}) {
  const mapping = _0x4ef3cd.mapping || {};
  const _0x4d28c2 = [];
  const {
    buildOpenApiVideoWorkflowRequest: buildOpenApiVideoWorkflowRequest,
    pushManifestNode: pushManifestNode
  } = _0xa7a827;
  const _0x1ef83c = ["refImageUrl", "refImage", "imageUrl", "inputUrls.0"];
  const _0x188203 = ["audioUrl", "audio", "inputAudios.0"];
  const ltx23FirstPresentField = resolveLtx23FirstPresentField(_0x3be8a9, _0x1ef83c);
  const ltx23FirstPresentField2 = resolveLtx23FirstPresentField(_0x3be8a9, _0x188203);
  const _0x559991 = await uploadLtx23OptionalImage({
    payload: _0x3be8a9,
    apiKey: _0xec2522,
    ctx: _0x37e3af,
    fields: _0x1ef83c,
    rawValue: ltx23FirstPresentField
  });
  const _0x238bea = await uploadLtx23OptionalAudio({
    payload: _0x3be8a9,
    apiKey: _0xec2522,
    helpers: _0xa7a827,
    rawValue: ltx23FirstPresentField2
  });
  if (_0x559991) {
    pushManifestNode(_0x4d28c2, mapping.imageNode, _0x559991);
  }
  if (_0x238bea) {
    pushManifestNode(_0x4d28c2, mapping.audioNode, _0x238bea);
  }
  const ltx23Dimensions = resolveLtx23Dimensions(_0x3be8a9);
  pushManifestNode(_0x4d28c2, mapping.textToVideoNode, _0x559991 ? "false" : "true");
  pushManifestNode(_0x4d28c2, mapping.customAudioNode, _0x238bea ? "true" : "false");
  pushManifestNode(_0x4d28c2, mapping.secondsNode, resolveLtx23Seconds(_0x3be8a9, mapping));
  pushManifestNode(_0x4d28c2, mapping.widthNode, ltx23Dimensions.width);
  pushManifestNode(_0x4d28c2, mapping.heightNode, ltx23Dimensions.height);
  pushManifestNode(_0x4d28c2, mapping.fpsNode, resolveLtx23Fps(_0x3be8a9, mapping));
  pushManifestNode(_0x4d28c2, mapping.promptNode, _0x1d47f3 || "");
  return buildOpenApiVideoWorkflowRequest({
    executionManifest: _0x4ef3cd,
    payload: _0x3be8a9,
    apiKey: _0xec2522,
    nodeInfoList: _0x4d28c2
  });
}
function getWan22PayloadPathValue(_0x2c2a5b = {}, _0x929baf = "") {
  const _0x39bbef = String(_0x929baf || "").trim();
  if (!_0x39bbef) {
    return undefined;
  }
  return _0x39bbef.split(".").reduce((_0x3e89d0, _0x1d8d6a) => {
    if (_0x3e89d0 === undefined || _0x3e89d0 === null) {
      return undefined;
    }
    return _0x3e89d0[_0x1d8d6a];
  }, _0x2c2a5b);
}
function hasWan22InputValue(_0x56bbb7) {
  if (_0x56bbb7 === undefined || _0x56bbb7 === null) {
    return false;
  }
  if (typeof _0x56bbb7 === "string") {
    return _0x56bbb7.trim() !== "";
  }
  if (Array.isArray(_0x56bbb7)) {
    return _0x56bbb7.some(_0x3d4395 => hasWan22InputValue(_0x3d4395));
  }
  return true;
}
function resolveWan22FirstPresentField(_0x18d84f = {}, _0x4c36b3 = []) {
  for (const _0x3f47d8 of _0x4c36b3) {
    const wan22PayloadPathValue = getWan22PayloadPathValue(_0x18d84f, _0x3f47d8);
    if (hasWan22InputValue(wan22PayloadPathValue)) {
      return wan22PayloadPathValue;
    }
  }
  return undefined;
}
async function uploadWan22OptionalImage({
  payload: _0x1e5d16,
  apiKey: _0x132582,
  ctx: _0x576d8f,
  fields: _0x86770a,
  rawValue: _0x2aa975,
  label: _0x547c27
}) {
  const _0xdcff78 = _0x2aa975 !== undefined ? _0x2aa975 : resolveWan22FirstPresentField(_0x1e5d16, _0x86770a);
  if (!hasWan22InputValue(_0xdcff78)) {
    return "";
  }
  const processInputImages = _0x576d8f?.processInputImages;
  if (typeof processInputImages !== "function") {
    throw new Error("缺少 RunningHUB 图片上传能力");
  }
  const _0x1b0344 = (Array.isArray(_0xdcff78) ? _0xdcff78 : [_0xdcff78]).filter(_0x1251cb => hasWan22InputValue(_0x1251cb));
  const _0x1326ca = await processInputImages(_0x1b0344, _0x132582, {
    applyInputQualityProfile: true,
    provider: "runninghub",
    strictUpload: true
  });
  const _0x277c45 = String(_0x1326ca?.[0] || "").trim();
  if (!_0x277c45) {
    throw new Error(_0x547c27 + "上传失败：未返回有效图片地址，请重试或重新选择图片");
  }
  return _0x277c45;
}
function resolveWan22AspectRatio(_0x2627f7 = {}) {
  const _0x8cfc7b = String(_0x2627f7.rhWan22AspectRatio ?? _0x2627f7.generationParams?.rhWan22AspectRatio ?? _0x2627f7.resolvedRatioLabel ?? _0x2627f7.generationParams?.resolvedRatioLabel ?? _0x2627f7.aspectRatio ?? _0x2627f7.generationParams?.aspectRatio ?? RH_VIDEO_WORKFLOW_DEFAULT_RATIO).trim();
  const _0x5b683f = _0x8cfc7b.toLowerCase();
  const _0x258c3f = _0x8cfc7b === "自适应" || _0x5b683f === "auto" || _0x5b683f === "adaptive" ? String(_0x2627f7.resolvedRatioLabel || _0x2627f7.generationParams?.resolvedRatioLabel || _0x2627f7.aspectRatio || _0x2627f7.generationParams?.aspectRatio || RH_VIDEO_WORKFLOW_DEFAULT_RATIO).trim() : _0x8cfc7b;
  if (RH_WAN22_RATIO_PAIRS[_0x258c3f]) {
    return _0x258c3f;
  } else {
    return RH_VIDEO_WORKFLOW_DEFAULT_RATIO;
  }
}
function resolveWan22Resolution(_0xcb8abd = {}) {
  const _0x4f8e3e = Number(_0xcb8abd.rhVideoResolution ?? _0xcb8abd.generationParams?.rhVideoResolution ?? 832);
  if (RH_WAN22_RESOLUTION_OPTIONS.includes(_0x4f8e3e)) {
    return _0x4f8e3e;
  } else {
    return 832;
  }
}
function ceilWan22DimensionToSixteen(_0x2df6de) {
  return Math.max(16, Math.ceil(Number(_0x2df6de || 0) / 16) * 16);
}
function resolveWan22Dimensions(_0x3883be = {}) {
  const {
    widthRatio: widthRatio,
    heightRatio: heightRatio
  } = RH_WAN22_RATIO_PAIRS[resolveWan22AspectRatio(_0x3883be)] || RH_WAN22_RATIO_PAIRS[RH_VIDEO_WORKFLOW_DEFAULT_RATIO];
  const wan22Resolution = resolveWan22Resolution(_0x3883be);
  if (widthRatio === heightRatio) {
    return {
      width: wan22Resolution,
      height: wan22Resolution
    };
  }
  if (widthRatio > heightRatio) {
    return {
      width: wan22Resolution,
      height: ceilWan22DimensionToSixteen(wan22Resolution * heightRatio / widthRatio)
    };
  }
  return {
    width: ceilWan22DimensionToSixteen(wan22Resolution * widthRatio / heightRatio),
    height: wan22Resolution
  };
}
function resolveWan22FrameCount(_0x517cf8 = {}, _0x17e8ce = {}) {
  const _0x4ecfef = Number(_0x517cf8.rhVideoFrames ?? _0x517cf8.generationParams?.rhVideoFrames ?? _0x17e8ce.framesNode?.defaultValue ?? 81);
  if (Number.isFinite(_0x4ecfef)) {
    return Math.max(1, Math.trunc(_0x4ecfef));
  } else {
    return 81;
  }
}
async function resolveRunningHubWan22VideoPayload({
  executionManifest: _0x2a2347,
  payload: _0x2e1dd1,
  finalPrompt: _0x48a13d,
  apiKey: _0x38d0ac,
  ctx: _0x481e14,
  helpers: _0x4e5172
}) {
  const mapping = _0x2a2347.mapping || {};
  const _0x522c12 = [];
  const {
    buildOpenApiVideoWorkflowRequest: buildOpenApiVideoWorkflowRequest,
    pushManifestNode: pushManifestNode
  } = _0x4e5172;
  const _0x5eca09 = ["firstFrameUrl", "firstFrame", "inputUrls.0"];
  const _0x2b4da0 = ["lastFrameUrl", "lastFrame", "inputUrls.1"];
  const wan22FirstPresentField = resolveWan22FirstPresentField(_0x2e1dd1, _0x5eca09);
  const wan22FirstPresentField2 = resolveWan22FirstPresentField(_0x2e1dd1, _0x2b4da0);
  if (hasWan22InputValue(wan22FirstPresentField2) && !hasWan22InputValue(wan22FirstPresentField)) {
    throw new Error("尾帧需要同时接入首帧");
  }
  const _0x4f3307 = await uploadWan22OptionalImage({
    payload: _0x2e1dd1,
    apiKey: _0x38d0ac,
    ctx: _0x481e14,
    fields: _0x5eca09,
    rawValue: wan22FirstPresentField,
    label: "首帧"
  });
  const _0x4a8cf4 = await uploadWan22OptionalImage({
    payload: _0x2e1dd1,
    apiKey: _0x38d0ac,
    ctx: _0x481e14,
    fields: _0x2b4da0,
    rawValue: wan22FirstPresentField2,
    label: "尾帧"
  });
  if (_0x4f3307) {
    pushManifestNode(_0x522c12, mapping.firstFrameNode, _0x4f3307);
  }
  if (_0x4a8cf4) {
    pushManifestNode(_0x522c12, mapping.lastFrameNode, _0x4a8cf4);
  }
  const wan22Dimensions = resolveWan22Dimensions(_0x2e1dd1);
  pushManifestNode(_0x522c12, mapping.modeNode, _0x4f3307 ? _0x4a8cf4 ? "2" : "1" : "0");
  pushManifestNode(_0x522c12, mapping.widthNode, wan22Dimensions.width);
  pushManifestNode(_0x522c12, mapping.heightNode, wan22Dimensions.height);
  pushManifestNode(_0x522c12, mapping.framesNode, resolveWan22FrameCount(_0x2e1dd1, mapping));
  pushManifestNode(_0x522c12, mapping.promptNode, _0x48a13d || "");
  return buildOpenApiVideoWorkflowRequest({
    executionManifest: _0x2a2347,
    payload: _0x2e1dd1,
    apiKey: _0x38d0ac,
    nodeInfoList: _0x522c12
  });
}
async function resolveRunningHubVideoMattingPayload({
  executionManifest: _0x14d54f,
  payload: _0x2987bd,
  apiKey: _0x447e8d,
  ctx: _0x30543f,
  helpers: _0x553983
}) {
  const mapping = _0x14d54f.mapping || {};
  const _0x561113 = [];
  const {
    buildTaskCreateVideoWorkflowRequest: buildTaskCreateVideoWorkflowRequest,
    getRunningHubWorkflowBaseUrl: getRunningHubWorkflowBaseUrl,
    normalizeRhVideoFps: normalizeRhVideoFps,
    normalizeRhVideoResolution: normalizeRhVideoResolution,
    normalizeVideoMattingMaskModeIndex: normalizeVideoMattingMaskModeIndex,
    pushManifestNode: pushManifestNode
  } = _0x553983;
  const _0x1cc223 = String(_0x2987bd.maskImageDataUrl || "").trim();
  const _0x132119 = String(_0x2987bd.videoUrl || "").trim();
  const runningHubWorkflowBaseUrl = getRunningHubWorkflowBaseUrl(_0x2987bd);
  if (!_0x132119) {
    throw new Error("请接入源视频");
  }
  const processInputVideos = _0x30543f.processInputVideos;
  if (typeof processInputVideos !== "function") {
    throw new Error("缺少 RunningHUB 视频上传能力");
  }
  const _0x402fb7 = await processInputVideos([_0x132119], _0x447e8d, {
    strictUpload: true,
    maxBytes: VIDEO_MATTING_MAX_SOURCE_VIDEO_BYTES,
    maxBytesMessage: VIDEO_MATTING_SOURCE_VIDEO_TOO_LARGE_MESSAGE,
    apiUrl: runningHubWorkflowBaseUrl
  });
  const _0x2f50ab = String(_0x402fb7?.[0] || "").trim();
  if (!_0x2f50ab) {
    throw new Error("源视频上传失败：未返回有效视频地址，请重试或重新选择视频");
  }
  if (_0x1cc223) {
    const processInputImages = _0x30543f.processInputImages;
    if (typeof processInputImages !== "function") {
      throw new Error("缺少 RunningHUB 图片上传能力");
    }
    const _0x51e42d = await processInputImages([_0x1cc223], _0x447e8d, {
      compress: false,
      provider: "runninghub",
      strictUpload: true,
      apiUrl: runningHubWorkflowBaseUrl
    });
    const _0xe704c9 = String(_0x51e42d?.[0] || "").trim();
    if (!_0xe704c9) {
      throw new Error("擦除遮罩上传失败：未返回有效遮罩地址，请重新绘制遮罩后重试");
    }
    const _0x13f759 = Number(_0x2987bd.sourceFrameCount ?? _0x2987bd.frameCount);
    const _0x8aa777 = Number.isFinite(_0x13f759) ? Math.max(1, Math.trunc(_0x13f759)) : 1;
    pushManifestNode(_0x561113, mapping.maskVideoNode, _0x2f50ab);
    pushManifestNode(_0x561113, mapping.maskFrameCapNode, String(_0x8aa777));
    pushManifestNode(_0x561113, mapping.maskFpsNode, String(normalizeRhVideoFps(_0x2987bd.rhVideoFps ?? _0x2987bd.frameRate)));
    pushManifestNode(_0x561113, mapping.maskResolutionNode, String(normalizeRhVideoResolution(_0x2987bd.rhVideoResolution, 1024)));
    pushManifestNode(_0x561113, mapping.maskImageNode, _0xe704c9);
    const runningHubInstanceType = normalizeRunningHubInstanceType(_0x2987bd.rhInstanceType);
    return {
      url: "/api/v2/video/matting/run",
      headers: {
        "Content-Type": "application/json"
      },
      body: {
        apiKey: _0x447e8d,
        apiUrl: runningHubWorkflowBaseUrl,
        appId: mapping.maskAppId,
        nodeInfoList: _0x561113,
        instanceType: runningHubInstanceType,
        usePersonalQueue: "false"
      },
      adapterTrace: {
        source: "manifest",
        executionId: _0x14d54f.id,
        modelId: _0x2987bd.model
      },
      isAsync: true,
      taskIdPath: "taskId",
      useOpenapiQuery: true,
      pollUrlBuilder: () => runningHubWorkflowBaseUrl + "/openapi/v2/query",
      resultExtractor: response_6a6222 => response_6a6222.status === "COMPLETED" && Array.isArray(response_6a6222.results) ? response_6a6222.results.map(_0x59c4c7 => _0x59c4c7.videoUrl || _0x59c4c7.url).filter(Boolean) : []
    };
  }
  pushManifestNode(_0x561113, mapping.noMaskVideoNode, _0x2f50ab);
  const frameRate = _0x2987bd.frameRate || _0x2987bd.rhVideoFps;
  if (frameRate) {
    pushManifestNode(_0x561113, mapping.noMaskFpsNode, String(frameRate));
  }
  if (_0x2987bd.rhVideoResolution !== undefined && _0x2987bd.rhVideoResolution !== null) {
    pushManifestNode(_0x561113, mapping.noMaskResolutionNode, String(normalizeRhVideoResolution(_0x2987bd.rhVideoResolution)));
  }
  const pos_points = _0x2987bd.pos_points ?? _0x2987bd.positive ?? "";
  const neg_points = _0x2987bd.neg_points ?? _0x2987bd.negative ?? "";
  pushManifestNode(_0x561113, mapping.positiveNode, Array.isArray(pos_points) ? JSON.stringify(pos_points) : String(pos_points || ""));
  pushManifestNode(_0x561113, mapping.negativeNode, Array.isArray(neg_points) ? JSON.stringify(neg_points) : String(neg_points || ""));
  const frameRate2 = _0x2987bd.frameRate || _0x2987bd.rhVideoFps || _0x2987bd.fps;
  const _0x259be1 = Number.isFinite(_0x2987bd.timeSec) && Number.isFinite(Number(frameRate2)) ? Math.max(0, Math.round(Number(_0x2987bd.timeSec) * Number(frameRate2))) : _0x2987bd.frame_index !== undefined && _0x2987bd.frame_index !== null ? _0x2987bd.frame_index : 0;
  pushManifestNode(_0x561113, mapping.frameIndexNode, String(_0x259be1));
  pushManifestNode(_0x561113, mapping.maskModeNode, normalizeVideoMattingMaskModeIndex(_0x2987bd.rhMaskMode));
  return buildTaskCreateVideoWorkflowRequest({
    executionManifest: _0x14d54f,
    payload: _0x2987bd,
    apiKey: _0x447e8d,
    nodeInfoList: _0x561113
  });
}
