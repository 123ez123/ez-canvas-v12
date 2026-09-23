import { isDreaminaStyleVideoModel, normalizeDreaminaVideoRouteMode } from "./dreaminaVideoModelHelper.js";
import { PERSON_REPLACE_V3_MODEL_ID, PERSON_REPLACE_V21_MODEL_ID, QWEN_IMAGE_EDIT_MODEL_ID, getModelManifest, normalizeProviderId, resolveModelExecution, resolveModelProvider } from "../manifests/index.js";
import { isHappyHorseModelApiVideo, isSeedance2ModelApiVideo } from "./modelApiVideoResolverPolicy.js";
import { t } from "../i18n/index.js";
export const INPUT_KIND_ORDER = Object.freeze(["text", "image", "video", "audio"]);
export const INPUT_KIND_LABELS = Object.freeze({
  text: "文本",
  image: "图片",
  video: "视频",
  audio: "音频"
});
function modelInputPolicyText(_0x583d5f, _0x4dcab3 = {}) {
  return t("modelInputPolicy." + _0x583d5f, _0x4dcab3);
}
export function getInputKindLabel(_0xba8dd6) {
  const inputKind = normalizeInputKind(_0xba8dd6);
  if (!inputKind) {
    return modelInputPolicyText("inputKinds.material");
  }
  return modelInputPolicyText("inputKinds." + inputKind);
}
export const RH_PERSON_REPLACE_V21_MODEL = PERSON_REPLACE_V21_MODEL_ID;
export const RH_QWEN_IMAGE_EDIT_MODEL = QWEN_IMAGE_EDIT_MODEL_ID;
const APIMART_WAN27_MODEL_ID = "apimart/wan2.7";
const APIMART_KLING_V3_OMNI_MODEL_ID = "apimart/kling-v3-omni";
const APIMART_VIDU_Q3_MODEL_ID = "apimart/viduq3";
const RH_PERSON_REPLACE_FIXED_IMAGE_SLOTS = Object.freeze(["replaceTarget", "replacedImage"]);
const INPUT_TARGET_NODE_TYPES = new Set(["ai-image", "ai-video", "ai-audio", "ai-text", "group", "media-clip", "panorama-360", "panorama_360", "panorama360", "storyboard", "storyboard-script", "whiteboard"]);
function normalizeText(_0x3a2bbd) {
  return String(_0x3a2bbd || "").trim();
}
export function isRhPersonReplaceV3Model(_0x2259aa) {
  return getModelManifest(_0x2259aa)?.modelId === PERSON_REPLACE_V3_MODEL_ID;
}
function hasExactPersonReplaceFixedImageSlotCapability(_0x48a065) {
  const fixedImageSlots = _0x48a065?.capabilities?.fixedImageSlots;
  return Array.isArray(fixedImageSlots) && fixedImageSlots.length === RH_PERSON_REPLACE_FIXED_IMAGE_SLOTS.length && fixedImageSlots.every((_0x4b1174, _0x423ec2) => _0x4b1174 === RH_PERSON_REPLACE_FIXED_IMAGE_SLOTS[_0x423ec2]);
}
function hasPersonReplaceFixedImageInputSlots(_0x1b867e) {
  const fixedSlots = _0x1b867e?.inputSlots?.fixedSlots;
  if (!Array.isArray(fixedSlots)) {
    return false;
  }
  return RH_PERSON_REPLACE_FIXED_IMAGE_SLOTS.every(_0x6787e2 => fixedSlots.some(_0x5c2c13 => _0x5c2c13?.id === _0x6787e2 && _0x5c2c13?.kind === "image"));
}
function isDreaminaManifestOrModel(_0x7ac2ce, _0x56aa22 = "") {
  return resolveTargetProvider(_0x7ac2ce, _0x56aa22) === "dreamina";
}
function isHappyHorseVideoModel(_0x262dc2, _0xb5fbf7 = "") {
  return isHappyHorseModelApiVideo(_0x262dc2, _0xb5fbf7);
}
function isSeedance2VideoModel(_0x526b71, _0x1eb19c = "") {
  return isSeedance2ModelApiVideo(_0x526b71, _0x1eb19c);
}
function isApimartWan27VideoModel(_0x5d60e1, _0x23013d = "") {
  const modelExecution = resolveModelExecution(_0x5d60e1, {
    providerHint: _0x23013d
  }) || resolveModelExecution(_0x5d60e1);
  const modelManifest = modelExecution?.modelManifest || getModelManifest(_0x5d60e1);
  const text = normalizeText(modelExecution?.canonicalModelId || modelManifest?.modelId || _0x5d60e1);
  if (text !== APIMART_WAN27_MODEL_ID) {
    return false;
  }
  const providerId = normalizeProviderId(modelManifest?.provider) || resolveTargetProvider(_0x5d60e1, _0x23013d);
  return !providerId || providerId === "apimart";
}
function isApimartKlingV3OmniVideoModel(_0x320c53, _0x569f1d = "") {
  const modelExecution = resolveModelExecution(_0x320c53, {
    providerHint: _0x569f1d
  }) || resolveModelExecution(_0x320c53);
  const modelManifest = modelExecution?.modelManifest || getModelManifest(_0x320c53);
  const text = normalizeText(modelExecution?.canonicalModelId || modelManifest?.modelId || _0x320c53);
  if (text !== APIMART_KLING_V3_OMNI_MODEL_ID) {
    return false;
  }
  const providerId = normalizeProviderId(modelManifest?.provider) || resolveTargetProvider(_0x320c53, _0x569f1d);
  return !providerId || providerId === "apimart";
}
function isApimartViduQ3VideoModel(_0x5c1279, _0x6a48b = "") {
  const modelExecution = resolveModelExecution(_0x5c1279, {
    providerHint: _0x6a48b
  }) || resolveModelExecution(_0x5c1279);
  const modelManifest = modelExecution?.modelManifest || getModelManifest(_0x5c1279);
  const text = normalizeText(modelExecution?.canonicalModelId || modelManifest?.modelId || _0x5c1279);
  if (text !== APIMART_VIDU_Q3_MODEL_ID) {
    return false;
  }
  const providerId = normalizeProviderId(modelManifest?.provider) || resolveTargetProvider(_0x5c1279, _0x6a48b);
  return !providerId || providerId === "apimart";
}
function resolveTargetProvider(_0x3bca4a, _0x4b63a0 = "") {
  const providerId = normalizeProviderId(_0x4b63a0);
  if (providerId) {
    return providerId;
  }
  return resolveModelProvider(_0x3bca4a, "", {
    allowProviderHint: false,
    allowPrefixInference: false
  }) || normalizeProviderId(getModelManifest(_0x3bca4a)?.provider);
}
export function isRhPersonReplaceWorkflowModel(_0x34b651) {
  const modelManifest = getModelManifest(_0x34b651);
  return modelManifest?.kind === "image" && hasExactPersonReplaceFixedImageSlotCapability(modelManifest) && hasPersonReplaceFixedImageInputSlots(modelManifest);
}
export function isRhQwenImageEditModel(_0x4cfab9) {
  return normalizeText(_0x4cfab9) === RH_QWEN_IMAGE_EDIT_MODEL;
}
const VIDEO_PATH_RE = /\.(?:mp4|mov|m4v|webm|mkv|avi|mpeg|mpg|3gp)(?:[?#].*)?$/i;
const AUDIO_PATH_RE = /\.(?:mp3|wav|m4a|aac|flac|ogg|opus|wma)(?:[?#].*)?$/i;
const IMAGE_PATH_RE = /\.(?:png|jpe?g|webp|gif|bmp|tiff?|avif)(?:[?#].*)?$/i;
export function normalizeInputKind(_0x3b81c3) {
  const text = _0x3b81c3 && typeof _0x3b81c3 === "object" ? normalizeText(_0x3b81c3.type) : normalizeText(_0x3b81c3);
  if (!text) {
    return "";
  }
  if (text === "text" || text === "source-text" || text === "ai-text") {
    return "text";
  }
  if (text === "image" || text === "source-image" || text === "ai-image") {
    return "image";
  }
  if (text === "video" || text === "source-video" || text === "ai-video") {
    return "video";
  }
  if (text === "audio" || text === "source-audio" || text === "ai-audio") {
    return "audio";
  }
  if (text.includes("text")) {
    return "text";
  }
  if (text.includes("video")) {
    return "video";
  }
  if (text.includes("audio")) {
    return "audio";
  }
  if (text.includes("image")) {
    return "image";
  }
  return "";
}
function normalizeExplicitMediaKind(_0x595857) {
  const _0x173aa5 = normalizeText(_0x595857).toLowerCase();
  if (!_0x173aa5) {
    return "";
  }
  if (_0x173aa5 === "text" || _0x173aa5 === "source-text" || _0x173aa5 === "ai-text") {
    return "text";
  }
  if (_0x173aa5 === "image" || _0x173aa5 === "source-image" || _0x173aa5 === "ai-image" || _0x173aa5 === "asset-image" || _0x173aa5.startsWith("image/")) {
    return "image";
  }
  if (_0x173aa5 === "video" || _0x173aa5 === "source-video" || _0x173aa5 === "ai-video" || _0x173aa5 === "asset-video" || _0x173aa5.startsWith("video/")) {
    return "video";
  }
  if (_0x173aa5 === "audio" || _0x173aa5 === "source-audio" || _0x173aa5 === "ai-audio" || _0x173aa5 === "asset-audio" || _0x173aa5.startsWith("audio/")) {
    return "audio";
  }
  return "";
}
function hasPathLikeValue(_0x789f8a, _0x4eb8c1, _0x2902ef) {
  if (!_0x789f8a || typeof _0x789f8a !== "object") {
    return false;
  }
  return _0x4eb8c1.some(_0x56d93c => _0x2902ef(normalizeText(_0x789f8a?.[_0x56d93c])));
}
function isVideoPath(_0x17f4e6) {
  return VIDEO_PATH_RE.test(normalizeText(_0x17f4e6));
}
function isAudioPath(_0x517d9f) {
  return AUDIO_PATH_RE.test(normalizeText(_0x517d9f));
}
function isImagePath(_0x3c7080) {
  return IMAGE_PATH_RE.test(normalizeText(_0x3c7080));
}
function hasExplicitKind(_0x5bd3d6, _0x1f2e03) {
  if (!_0x5bd3d6 || typeof _0x5bd3d6 !== "object") {
    return false;
  }
  const _0x5bf79b = ["kind", "mediaKind", "mediaTaskKind", "asyncTaskKind", "assetKind", "assetType", "mediaType", "mimeType"];
  return _0x5bf79b.some(_0x331294 => normalizeExplicitMediaKind(_0x5bd3d6?.[_0x331294]) === _0x1f2e03);
}
function hasVideoEvidence(_0x1e15e9 = {}, _0x36b85d = null) {
  if (!_0x1e15e9 || typeof _0x1e15e9 !== "object") {
    return false;
  }
  if (hasExplicitKind(_0x1e15e9, "video")) {
    return true;
  }
  const _0x39d062 = Array.isArray(_0x1e15e9.videos) ? _0x1e15e9.videos : [];
  if (_0x39d062.some(_0x5e74f3 => getVideoSourceKey(_0x5e74f3) || hasExplicitKind(_0x5e74f3, "video"))) {
    return true;
  }
  if (hasPathLikeValue(_0x1e15e9, ["videoUrl", "videoLocalPath", "originalVideoUrl", "localPath", "originalLocalPath", "displayLocalPath", "src", "url", "resultUrl", "sourceUrl"], isVideoPath)) {
    return true;
  }
  return hasPathLikeValue(_0x36b85d, ["sourceMediaKey", "videoUrl", "localPath"], isVideoPath);
}
function hasAudioEvidence(_0x47a5ee = {}, _0xc16be8 = null) {
  if (!_0x47a5ee || typeof _0x47a5ee !== "object") {
    return false;
  }
  if (hasExplicitKind(_0x47a5ee, "audio")) {
    return true;
  }
  if (Array.isArray(_0x47a5ee.audios) && _0x47a5ee.audios.length > 0) {
    return true;
  }
  if (hasPathLikeValue(_0x47a5ee, ["audioUrl", "audioLocalPath", "localPath", "originalLocalPath", "displayLocalPath", "src", "url", "resultUrl", "sourceUrl"], isAudioPath)) {
    return true;
  }
  return hasPathLikeValue(_0xc16be8, ["sourceMediaKey", "audioUrl", "localPath"], isAudioPath);
}
function hasImageEvidence(_0x9f4ba0 = {}, _0x2ca30b = null) {
  if (!_0x9f4ba0 || typeof _0x9f4ba0 !== "object") {
    return false;
  }
  if (hasExplicitKind(_0x9f4ba0, "image")) {
    return true;
  }
  if (Array.isArray(_0x9f4ba0.images) && _0x9f4ba0.images.length > 0) {
    return true;
  }
  if (_0x9f4ba0.thumbId || _0x9f4ba0.thumbUrl || _0x9f4ba0.imageUrl || _0x9f4ba0.posterLocalPath) {
    return true;
  }
  if (hasPathLikeValue(_0x9f4ba0, ["imageUrl", "localPath", "originalLocalPath", "displayLocalPath", "src", "url", "resultUrl", "sourceUrl"], isImagePath)) {
    return true;
  }
  return hasPathLikeValue(_0x2ca30b, ["sourceMediaKey", "imageUrl", "localPath"], isImagePath);
}
export function resolveEffectiveInputKind(_0x4c5c50, _0x341333 = null) {
  if (!_0x4c5c50 || typeof _0x4c5c50 !== "object") {
    return normalizeInputKind(_0x4c5c50);
  }
  const inputKind = normalizeInputKind(_0x4c5c50);
  if (hasVideoEvidence(_0x4c5c50, _0x341333)) {
    return "video";
  }
  if (hasAudioEvidence(_0x4c5c50, _0x341333)) {
    return "audio";
  }
  if (inputKind) {
    return inputKind;
  }
  if (hasImageEvidence(_0x4c5c50, _0x341333)) {
    return "image";
  }
  return "";
}
function makePolicy(_0x2fc432, _0x5b66c3 = {}) {
  const set = new Set(["text", ...(Array.isArray(_0x2fc432) ? _0x2fc432 : [])].map(_0x46c674 => normalizeInputKind(_0x46c674)).filter(Boolean));
  return {
    allowedKinds: INPUT_KIND_ORDER.filter(_0x295dbb => set.has(_0x295dbb)),
    maxByKind: {
      ..._0x5b66c3
    }
  };
}
function normalizePolicyCompareValue(_0x44ca62) {
  return String(_0x44ca62 ?? "").trim().toLowerCase();
}
function manifestPolicyConditionMatches(_0x147704, _0x2a5a5c = {}) {
  if (Array.isArray(_0x147704)) {
    return _0x147704.some(_0x54d8f7 => manifestPolicyConditionMatches(_0x54d8f7, _0x2a5a5c));
  }
  if (!_0x147704 || typeof _0x147704 !== "object") {
    return false;
  }
  if (Array.isArray(_0x147704.any)) {
    return _0x147704.any.some(_0x30b5a4 => manifestPolicyConditionMatches(_0x30b5a4, _0x2a5a5c));
  }
  if (Array.isArray(_0x147704.all)) {
    return _0x147704.all.every(_0x149cec => manifestPolicyConditionMatches(_0x149cec, _0x2a5a5c));
  }
  const text = normalizeText(_0x147704.field ?? _0x147704.param);
  if (!text) {
    return false;
  }
  const _0x12e9b8 = _0x147704.values !== undefined ? _0x147704.values : _0x147704.value;
  const _0x5435d4 = (Array.isArray(_0x12e9b8) ? _0x12e9b8 : [_0x12e9b8]).map(normalizePolicyCompareValue);
  const _0x5cd3e8 = _0x5435d4.includes(normalizePolicyCompareValue(_0x2a5a5c?.[text]));
  if (_0x147704.not === true) {
    return !_0x5cd3e8;
  } else {
    return _0x5cd3e8;
  }
}
export function getActiveManifestInputPolicyVariant(_0x50aaa8, _0x57ef12 = {}) {
  const _0x110494 = Array.isArray(_0x50aaa8?.policyVariants) ? _0x50aaa8.policyVariants : [];
  if (_0x110494.length === 0) {
    return null;
  }
  const _0x10e812 = _0x57ef12?.generationParams && typeof _0x57ef12.generationParams === "object" && !Array.isArray(_0x57ef12.generationParams) ? _0x57ef12.generationParams : {};
  const _0x222265 = {
    ..._0x57ef12,
    ..._0x10e812
  };
  return _0x110494.find(_0x1fbd54 => manifestPolicyConditionMatches(_0x1fbd54?.when, _0x222265)) || null;
}
function makeManifestInputPolicy(_0x467e19, _0x10c6a8 = {}) {
  if (!_0x467e19 || typeof _0x467e19 !== "object") {
    return null;
  }
  const activeManifestInputPolicyVariant = getActiveManifestInputPolicyVariant(_0x467e19, _0x10c6a8);
  const _0x2fd338 = Array.isArray(activeManifestInputPolicyVariant?.allowedKinds) ? activeManifestInputPolicyVariant.allowedKinds : Array.isArray(_0x467e19.allowedKinds) ? _0x467e19.allowedKinds : [];
  const _0x44b2ea = {
    ...(_0x467e19.maxByKind || {}),
    ...(activeManifestInputPolicyVariant?.maxByKind || {})
  };
  return {
    allowedKinds: INPUT_KIND_ORDER.filter(_0x142d4f => _0x2fd338.includes(_0x142d4f)),
    maxByKind: _0x44b2ea
  };
}
export function manifestInputPolicyReferencesField(_0x287764, _0x1c853e) {
  const text = normalizeText(_0x1c853e);
  if (!text) {
    return false;
  }
  const _0x27b5a3 = _0x33389a => {
    if (Array.isArray(_0x33389a)) {
      return _0x33389a.some(_0x27b5a3);
    }
    if (!_0x33389a || typeof _0x33389a !== "object") {
      return false;
    }
    if (Array.isArray(_0x33389a.any) && _0x33389a.any.some(_0x27b5a3)) {
      return true;
    }
    if (Array.isArray(_0x33389a.all) && _0x33389a.all.some(_0x27b5a3)) {
      return true;
    }
    return normalizeText(_0x33389a.field ?? _0x33389a.param) === text;
  };
  return (Array.isArray(_0x287764?.policyVariants) ? _0x287764.policyVariants : []).some(_0x1f3292 => _0x27b5a3(_0x1f3292?.when));
}
function makeDreaminaStyleVideoPolicy(payload) {
  const _0x1a52c8 = payload?.generationParams && typeof payload.generationParams === "object" ? payload.generationParams : {};
  const dreaminaVideoRouteMode = normalizeDreaminaVideoRouteMode(_0x1a52c8.dreaminaRouteMode ?? payload?.dreaminaRouteMode, payload?.mode);
  if (dreaminaVideoRouteMode === "frames2video") {
    return makePolicy(["text", "image"], {
      image: 2,
      video: 0,
      audio: 0
    });
  }
  if (dreaminaVideoRouteMode === "multiframe2video") {
    return makePolicy(["text", "image"], {
      image: 20,
      video: 0,
      audio: 0
    });
  }
  const modelExecution = resolveModelExecution(payload?.model, {
    providerHint: payload?.provider
  }) || resolveModelExecution(payload?.model);
  const modelManifest = modelExecution?.modelManifest || getModelManifest(payload?.model);
  const _0x1c498a = makeManifestInputPolicy(modelManifest?.inputSlots, payload);
  return makePolicy(_0x1c498a?.allowedKinds || ["text", "image", "video", "audio"], {
    image: _0x1c498a?.maxByKind?.image ?? 9,
    video: _0x1c498a?.maxByKind?.video ?? 3,
    audio: _0x1c498a?.maxByKind?.audio ?? 3
  });
}
function normalizeHappyHorseVideoMode(_0x4b85eb) {
  const _0x1c6d07 = normalizeText(_0x4b85eb).toLowerCase();
  if (_0x1c6d07 === "image" || _0x1c6d07 === "reference" || _0x1c6d07 === "edit") {
    return _0x1c6d07;
  } else {
    return "auto";
  }
}
function getHappyHorseVideoMode(_0x2b1bf5 = {}) {
  const _0x51340f = _0x2b1bf5?.generationParams && typeof _0x2b1bf5.generationParams === "object" ? _0x2b1bf5.generationParams : {};
  return normalizeHappyHorseVideoMode(_0x51340f.happyhorse_mode ?? _0x2b1bf5?.happyhorse_mode);
}
function makeHappyHorseVideoPolicy(_0x36d505) {
  const happyHorseVideoMode = getHappyHorseVideoMode(_0x36d505);
  if (happyHorseVideoMode === "image") {
    return makePolicy(["text", "image"], {
      image: 1,
      video: 0,
      audio: 0
    });
  }
  if (happyHorseVideoMode === "reference") {
    return makePolicy(["text", "image"], {
      image: 9,
      video: 0,
      audio: 0
    });
  }
  if (happyHorseVideoMode === "edit") {
    return makePolicy(["text", "image", "video"], {
      image: 5,
      video: 1,
      audio: 0
    });
  }
  return makePolicy(["text"], {
    image: 0,
    video: 0,
    audio: 0
  });
}
function normalizeSeedance2VideoMode(_0x8c2b46, _0x280cfb = "text2video") {
  const _0x48b743 = normalizeText(_0x8c2b46).toLowerCase();
  if (_0x48b743 === "multimodal2video" || _0x48b743 === "reference") {
    return "multimodal2video";
  }
  if (_0x48b743 === "frames2video" || _0x48b743 === "frames") {
    return "frames2video";
  }
  if (_0x48b743 === "image2video" || _0x48b743 === "image" || _0x48b743 === "frame") {
    return "image2video";
  }
  if (_0x48b743 === "text2video" || _0x48b743 === "text") {
    return "text2video";
  }
  if (_0x280cfb === "multimodal2video") {
    return "multimodal2video";
  } else {
    return "text2video";
  }
}
function getSeedance2VideoMode(payload = {}) {
  const _0x5f12cc = payload?.generationParams && typeof payload.generationParams === "object" ? payload.generationParams : {};
  const _0x1b88f9 = normalizeText(payload?.provider).toLowerCase();
  const _0x1270e0 = normalizeText(payload?.model).toLowerCase();
  const _0x63822b = _0x1b88f9 === "volcengine" || _0x1270e0.startsWith("volcengine/");
  return normalizeSeedance2VideoMode(_0x5f12cc.rh_seedance_2_mode ?? _0x5f12cc.volcengine_seedance_2_mode ?? payload?.rh_seedance_2_mode ?? payload?.volcengine_seedance_2_mode, _0x63822b ? "multimodal2video" : "text2video");
}
function makeSeedance2VideoPolicy(payload) {
  const seedance2VideoMode = getSeedance2VideoMode(payload);
  if (seedance2VideoMode === "multimodal2video") {
    const model = payload?.model;
    const provider = payload?.provider;
    const modelExecution = resolveModelExecution(model, {
      providerHint: provider
    }) || resolveModelExecution(model);
    const modelManifest = modelExecution?.modelManifest || getModelManifest(model);
    const _0x35c6af = makeManifestInputPolicy(modelManifest?.inputSlots, payload);
    return makePolicy(["text", "image", "video", "audio"], {
      image: _0x35c6af?.maxByKind?.image ?? 9,
      video: _0x35c6af?.maxByKind?.video ?? 3,
      audio: _0x35c6af?.maxByKind?.audio ?? 3
    });
  }
  if (seedance2VideoMode === "frames2video") {
    return makePolicy(["text", "image"], {
      image: 2,
      video: 0,
      audio: 0
    });
  }
  if (seedance2VideoMode === "image2video") {
    return makePolicy(["text", "image"], {
      image: 1,
      video: 0,
      audio: 0
    });
  }
  return makePolicy(["text"], {
    image: 0,
    video: 0,
    audio: 0
  });
}
function normalizeWan27VideoMode(_0x2982d6) {
  const _0x5adbfe = normalizeText(_0x2982d6).toLowerCase();
  if (_0x5adbfe === "video" || _0x5adbfe === "reference" || _0x5adbfe === "edit") {
    return _0x5adbfe;
  } else {
    return "image";
  }
}
function getWan27VideoMode(_0x5bf967 = {}) {
  const _0x5b1f21 = _0x5bf967?.generationParams && typeof _0x5bf967.generationParams === "object" ? _0x5bf967.generationParams : {};
  return normalizeWan27VideoMode(_0x5b1f21.wan27_mode ?? _0x5bf967?.wan27_mode);
}
function makeWan27VideoPolicy(_0x493448) {
  const wan27VideoMode = getWan27VideoMode(_0x493448);
  if (wan27VideoMode === "video") {
    return makePolicy(["text", "video"], {
      image: 0,
      video: 1,
      audio: 0
    });
  }
  if (wan27VideoMode === "reference") {
    return makePolicy(["text", "image", "video", "audio"], {
      image: 1,
      video: 1,
      audio: 1
    });
  }
  if (wan27VideoMode === "edit") {
    return makePolicy(["text", "video"], {
      image: 0,
      video: 2,
      audio: 0
    });
  }
  return makePolicy(["text", "image", "audio"], {
    image: 2,
    video: 0,
    audio: 1
  });
}
function normalizeKlingV3OmniVideoMode(_0x906c79) {
  const _0x57f7c2 = normalizeText(_0x906c79).toLowerCase();
  if (_0x57f7c2 === "reference" || _0x57f7c2 === "edit") {
    return _0x57f7c2;
  } else {
    return "image";
  }
}
function getKlingV3OmniVideoMode(_0x3461d1 = {}) {
  const _0x7e3d21 = _0x3461d1?.generationParams && typeof _0x3461d1.generationParams === "object" ? _0x3461d1.generationParams : {};
  return normalizeKlingV3OmniVideoMode(_0x7e3d21.kling_v3_omni_mode ?? _0x3461d1?.kling_v3_omni_mode);
}
function makeKlingV3OmniVideoPolicy(_0x22e95a) {
  const klingV3OmniVideoMode = getKlingV3OmniVideoMode(_0x22e95a);
  if (klingV3OmniVideoMode === "reference") {
    return makePolicy(["text", "image", "video"], {
      image: 1,
      video: 1,
      audio: 0
    });
  }
  if (klingV3OmniVideoMode === "edit") {
    return makePolicy(["text", "video"], {
      image: 0,
      video: 1,
      audio: 0
    });
  }
  return makePolicy(["text", "image"], {
    image: 2,
    video: 0,
    audio: 0
  });
}
function normalizeViduQ3GenerationMode(_0x29c826) {
  const _0x35cce3 = normalizeText(_0x29c826).toLowerCase();
  if (_0x35cce3 === "reference") {
    return "reference";
  } else {
    return "video";
  }
}
function getViduQ3GenerationMode(_0x3b8aa4 = {}) {
  const _0x2b3277 = _0x3b8aa4?.generationParams && typeof _0x3b8aa4.generationParams === "object" ? _0x3b8aa4.generationParams : {};
  return normalizeViduQ3GenerationMode(_0x2b3277.vidu_q3_generation_mode ?? _0x3b8aa4?.vidu_q3_generation_mode);
}
function makeViduQ3VideoPolicy(_0x570017) {
  const viduQ3GenerationMode = getViduQ3GenerationMode(_0x570017);
  return makePolicy(["text", "image"], {
    image: viduQ3GenerationMode === "reference" ? 7 : 2,
    video: 0,
    audio: 0
  });
}
export function getTargetInputPolicy(payload = {}) {
  const text = normalizeText(payload?.type);
  const text2 = normalizeText(payload?.model);
  const _0x295320 = normalizeText(payload?.provider).toLowerCase();
  const text3 = normalizeText(payload?.audioWorkflowKey);
  if (text === "ai-image") {
    const _0x489f23 = makeManifestInputPolicy(getModelManifest(text2)?.inputSlots, payload);
    if (_0x489f23) {
      return _0x489f23;
    }
    const _0x5986fc = isRhPersonReplaceWorkflowModel(text2) ? 2 : isDreaminaManifestOrModel(text2, _0x295320) ? 1 : 9;
    return makePolicy(["text", "image"], {
      image: _0x5986fc,
      video: 0,
      audio: 0
    });
  }
  if (text === "ai-video") {
    if (isDreaminaStyleVideoModel(text2, _0x295320)) {
      return makeDreaminaStyleVideoPolicy(payload);
    }
    if (isHappyHorseVideoModel(text2, _0x295320)) {
      return makeHappyHorseVideoPolicy(payload);
    }
    if (isSeedance2VideoModel(text2, _0x295320)) {
      return makeSeedance2VideoPolicy(payload);
    }
    if (isApimartWan27VideoModel(text2, _0x295320)) {
      return makeWan27VideoPolicy(payload);
    }
    if (isApimartKlingV3OmniVideoModel(text2, _0x295320)) {
      return makeKlingV3OmniVideoPolicy(payload);
    }
    if (isApimartViduQ3VideoModel(text2, _0x295320)) {
      return makeViduQ3VideoPolicy(payload);
    }
    const _0x3a4150 = makeManifestInputPolicy(getModelManifest(text2)?.inputSlots, payload);
    if (_0x3a4150) {
      return _0x3a4150;
    }
    return makePolicy(["text", "image", "video"], {
      audio: 0
    });
  }
  if (text === "ai-audio") {
    const _0x453dd0 = makeManifestInputPolicy(getModelManifest(text3 || text2)?.inputSlots, payload);
    if (_0x453dd0) {
      return _0x453dd0;
    }
    return makePolicy(["text", "audio"], {
      image: 0,
      video: 0,
      audio: text3 === "voice_convert" ? 2 : 1
    });
  }
  if (text === "ai-text") {
    const modelManifest = getModelManifest(text2);
    const _0x15f8c0 = makeManifestInputPolicy(modelManifest?.inputSlots, payload);
    if (_0x15f8c0) {
      return _0x15f8c0;
    }
    const targetProvider = resolveTargetProvider(text2, _0x295320) || normalizeProviderId(modelManifest?.provider);
    if (targetProvider === "apimart") {
      return makePolicy(["text", "image"], {
        video: 0,
        audio: 0
      });
    }
    return makePolicy(["text", "image", "video", "audio"], {});
  }
  if (text === "media-clip") {
    return {
      allowedKinds: ["image", "video", "audio"],
      maxByKind: {
        text: 0
      }
    };
  }
  if (text === "whiteboard") {
    return {
      allowedKinds: ["image"],
      maxByKind: {
        text: 0,
        image: 1,
        video: 0,
        audio: 0
      }
    };
  }
  if (text === "storyboard-script") {
    const text4 = normalizeText(payload.storyboardScript?.model) || text2;
    const _0x1fc807 = makeManifestInputPolicy(getModelManifest(text4)?.inputSlots, payload);
    if (_0x1fc807) {
      return _0x1fc807;
    }
  }
  if (text === "storyboard" || text === "storyboard-script") {
    return makePolicy(["text", "image", "video"], {
      audio: 0
    });
  }
  return makePolicy(["text", "image", "video", "audio"], {});
}
export function canTargetReceiveInputs(_0x1b7410 = {}) {
  return INPUT_TARGET_NODE_TYPES.has(normalizeText(_0x1b7410?.type));
}
export function getVideoSourceKey(asset) {
  if (!asset || typeof asset !== "object") {
    return "";
  }
  return normalizeText(asset.localPath) || normalizeText(asset.displayLocalPath) || normalizeText(asset.originalLocalPath) || normalizeText(asset.videoLocalPath) || normalizeText(asset.videoUrl) || normalizeText(asset.src) || normalizeText(asset.url) || normalizeText(asset.resultUrl) || normalizeText(asset.sourceUrl);
}
function isUnavailableVideoRecord(_0x926838) {
  const videoSourceKey = getVideoSourceKey(_0x926838);
  if (!videoSourceKey) {
    return false;
  }
  return _0x926838?.mediaUnavailable === true && normalizeText(_0x926838?.mediaUnavailableSource) === videoSourceKey;
}
export function hasUsableInputNodeSource(_0x15db99 = {}, _0x18f87e = {}) {
  const edge = _0x18f87e?.edge || _0x18f87e || null;
  const inputKind = normalizeInputKind(_0x18f87e?.kind) || resolveEffectiveInputKind(_0x15db99, edge);
  if (!inputKind) {
    return false;
  }
  if (inputKind !== "video") {
    return true;
  }
  const _0x50d7d0 = Array.isArray(_0x15db99?.videos) ? _0x15db99.videos : [];
  if (_0x50d7d0.some(_0x1c772b => getVideoSourceKey(_0x1c772b) && !isUnavailableVideoRecord(_0x1c772b))) {
    return true;
  }
  if (getVideoSourceKey(_0x15db99) && !isUnavailableVideoRecord(_0x15db99)) {
    return true;
  }
  const _0x4a1b76 = isVideoPath(edge?.sourceMediaKey) ? normalizeText(edge?.sourceMediaKey) : "";
  return Boolean(_0x4a1b76);
}
export function isInputNodeCompatibleWithTarget(_0x2d6de0 = {}, _0x3b000f = {}, _0x2218fb = null) {
  if (!canTargetReceiveInputs(_0x3b000f)) {
    return false;
  }
  const effectiveInputKind = resolveEffectiveInputKind(_0x2d6de0, _0x2218fb);
  if (!effectiveInputKind) {
    return false;
  }
  if (!isInputKindAllowed(getTargetInputPolicy(_0x3b000f), effectiveInputKind)) {
    return false;
  }
  return hasUsableInputNodeSource(_0x2d6de0, {
    edge: _0x2218fb,
    kind: effectiveInputKind
  });
}
export function canAppendInputKindWithinLimit(_0x5cd8b9, _0x2e6f29, _0x381f52 = {}) {
  const inputKind = normalizeInputKind(_0x2e6f29);
  if (!inputKind) {
    return false;
  }
  if (!isInputKindAllowed(_0x5cd8b9, inputKind)) {
    return false;
  }
  const _0x447a38 = Number(_0x5cd8b9?.maxByKind?.[inputKind]);
  if (!Number.isFinite(_0x447a38)) {
    return true;
  }
  if (_0x447a38 <= 0) {
    return false;
  }
  return Number(_0x381f52?.[inputKind] || 0) < _0x447a38;
}
export function isInputKindAllowed(_0x3cf574, _0x30fd74) {
  const inputKind = normalizeInputKind(_0x30fd74);
  if (!inputKind) {
    return false;
  }
  const _0x3825b0 = Array.isArray(_0x3cf574?.allowedKinds) ? _0x3cf574.allowedKinds : INPUT_KIND_ORDER;
  return _0x3825b0.includes(inputKind);
}
export function getInputLimitReason(_0x317026, _0x452a60, _0x4e6de = {}) {
  const inputKind = normalizeInputKind(_0x452a60);
  if (!inputKind) {
    return "";
  }
  if (!isInputKindAllowed(_0x317026, inputKind)) {
    return modelInputPolicyText("unsupported");
  }
  const _0x2c4953 = Number(_0x317026?.maxByKind?.[inputKind]);
  if (!Number.isFinite(_0x2c4953)) {
    return "";
  }
  if (_0x2c4953 <= 0) {
    return modelInputPolicyText("unsupported");
  }
  const _0x155f25 = Number(_0x4e6de?.[inputKind] || 0);
  if (_0x155f25 < _0x2c4953) {
    return "";
  }
  return modelInputPolicyText("limitReached", {
    max: _0x2c4953,
    type: getInputKindLabel(inputKind)
  });
}
