import { normalizeRatioLabelText } from "../../imageRatioPolicy.js";
import { appendUniqueUrl, normalizeInputList, normalizeInputUrlsBySlot, normalizeOptionalIntegerInRange, normalizePositiveInteger, stripPrefix } from "./sharedResolverUtils.js";
function normalizeSeedanceRouteMode(_0x4a0c72) {
  const _0x376444 = String(_0x4a0c72 || "").trim().toLowerCase();
  if (_0x376444 === "multimodal2video" || _0x376444 === "reference") {
    return "multimodal2video";
  }
  if (_0x376444 === "frames2video" || _0x376444 === "frames") {
    return "frames2video";
  }
  if (_0x376444 === "image2video" || _0x376444 === "image" || _0x376444 === "frame") {
    return "image2video";
  }
  return "text2video";
}
function getVolcengineSeedance2Mode(_0x193b5c = {}, _0x311b96 = {}) {
  return normalizeSeedanceRouteMode(_0x193b5c?.dreaminaRouteMode || _0x193b5c?.dreaminaTaskType || _0x193b5c?.generationParams?.dreaminaRouteMode || _0x311b96.volcengine_seedance_2_mode || _0x193b5c?.generationParams?.volcengine_seedance_2_mode || _0x193b5c?.volcengine_seedance_2_mode);
}
function resolveVolcengineSeedance2TaskType({
  routeMode = "",
  frameImageCount = 0,
  referenceImageCount = 0,
  videoCount = 0,
  audioCount = 0
} = {}) {
  const seedanceRouteMode = normalizeSeedanceRouteMode(routeMode);
  const positiveInteger = normalizePositiveInteger(frameImageCount, 0);
  const positiveInteger2 = normalizePositiveInteger(referenceImageCount, 0);
  const positiveInteger3 = normalizePositiveInteger(videoCount, 0);
  const positiveInteger4 = normalizePositiveInteger(audioCount, 0);
  if (seedanceRouteMode === "frames2video") {
    if (positiveInteger >= 2) {
      return "frames2video";
    }
    if (positiveInteger === 1) {
      return "image2video";
    }
    return "text2video";
  }
  if (seedanceRouteMode === "image2video") {
    return "image2video";
  }
  if (seedanceRouteMode === "text2video") {
    return "text2video";
  }
  if (positiveInteger2 > 0 || positiveInteger3 > 0 || positiveInteger4 > 0) {
    return "multimodal2video";
  }
  return "text2video";
}
function getVolcengineSeedance2ModelTier(_0x541567 = "") {
  const _0x374b6f = String(_0x541567 || "").toLowerCase();
  if (_0x374b6f.includes("mini")) {
    return "mini";
  }
  if (_0x374b6f.includes("fast")) {
    return "fast";
  }
  return "standard";
}
function normalizeVolcengineSeedance2Resolution(_0x2c9de9, _0x2966ab = {}, _0x1aa914 = "") {
  const _0x4d440b = String(_0x2c9de9 || _0x2966ab.defaultResolution || "720p").trim().toLowerCase();
  const _0x26851c = Array.isArray(_0x2966ab.allowedResolutions) ? _0x2966ab.allowedResolutions.map(_0x4e3fa6 => String(_0x4e3fa6 || "").trim().toLowerCase()).filter(Boolean) : [];
  if (_0x26851c.length > 0) {
    if (_0x26851c.includes(_0x4d440b)) {
      return _0x4d440b;
    } else if (_0x26851c.includes(String(_0x2966ab.defaultResolution || "").trim().toLowerCase())) {
      return String(_0x2966ab.defaultResolution).trim().toLowerCase();
    } else {
      return _0x26851c[0];
    }
  }
  const volcengineSeedance2ModelTier = getVolcengineSeedance2ModelTier(_0x1aa914);
  if (_0x4d440b === "4k" && volcengineSeedance2ModelTier === "standard") {
    return "4k";
  }
  if (_0x4d440b === "1080p" && volcengineSeedance2ModelTier === "standard") {
    return "1080p";
  }
  if (_0x4d440b === "480p") {
    return "480p";
  }
  return "720p";
}
function normalizeVolcengineSeedance2Ratio(_0xc7c8a4, _0x392d27 = {}) {
  const _0xb6952 = String(_0xc7c8a4 || "").trim();
  if (!_0xb6952 || _0xb6952 === "auto" || _0xb6952 === "default" || _0xb6952 === "自适应") {
    return _0x392d27.defaultRatio || "adaptive";
  }
  const ratioLabelText = normalizeRatioLabelText(_0xb6952);
  if (["16:9", "4:3", "1:1", "3:4", "9:16", "21:9"].includes(ratioLabelText)) {
    return ratioLabelText;
  } else {
    return _0x392d27.defaultRatio || "adaptive";
  }
}
function normalizeVolcengineSeedance2Duration(_0x1dba58, _0x56f4f9 = {}) {
  const _0x25f3a8 = Number(_0x1dba58);
  if (_0x25f3a8 === -1 && _0x56f4f9.allowAutoDuration !== false) {
    return -1;
  }
  const positiveInteger = normalizePositiveInteger(_0x56f4f9.minDuration, 4);
  const positiveInteger2 = normalizePositiveInteger(_0x56f4f9.maxDuration, 15);
  if (!Number.isFinite(_0x25f3a8)) {
    const _0x14add5 = Number(_0x56f4f9.defaultDuration);
    if (_0x14add5 === -1 && _0x56f4f9.allowAutoDuration !== false) {
      return -1;
    } else if (Number.isFinite(_0x14add5)) {
      return Math.max(positiveInteger, Math.min(positiveInteger2, Math.trunc(_0x14add5)));
    } else {
      return 5;
    }
  }
  return Math.max(positiveInteger, Math.min(positiveInteger2, Math.trunc(_0x25f3a8)));
}
function normalizeVolcengineBoolean(_0x1642af, _0x35f875 = false) {
  if (_0x1642af === true || _0x1642af === false) {
    return _0x1642af;
  }
  if (_0x1642af === undefined || _0x1642af === null || String(_0x1642af).trim() === "") {
    return _0x35f875;
  }
  const _0x2e32f2 = String(_0x1642af ?? "").trim().toLowerCase();
  if (["true", "1", "yes", "on"].includes(_0x2e32f2)) {
    return true;
  }
  if (["false", "0", "no", "off"].includes(_0x2e32f2)) {
    return false;
  }
  return _0x35f875;
}
function normalizeVolcengineSeedance2Priority(_0x332225) {
  if (_0x332225 === undefined || _0x332225 === null || String(_0x332225).trim() === "") {
    return null;
  }
  const int = Number.parseInt(String(_0x332225).trim(), 10);
  if (!Number.isFinite(int)) {
    return null;
  }
  return Math.max(0, Math.min(9, int));
}
function normalizeVolcengineSeedance2OutputFormat(_0x48bd37) {
  const _0x5fc9cb = String(_0x48bd37 || "mp4").trim().toLowerCase();
  if (_0x5fc9cb === "mov") {
    return "mov";
  } else {
    return "mp4";
  }
}
function normalizeVolcengineOmniReferenceTaskType(_0x228e89) {
  const _0x5474a4 = String(_0x228e89 || "").trim().toLowerCase();
  if (["auto", "reference", "edit"].includes(_0x5474a4)) {
    return _0x5474a4;
  } else {
    return "";
  }
}
function getVolcengineSeedance2Policy(_0x58382e) {
  const seedanceVideo = _0x58382e?.extensions?.seedanceVideo;
  if (seedanceVideo && typeof seedanceVideo === "object" && !Array.isArray(seedanceVideo)) {
    return seedanceVideo;
  } else {
    return {};
  }
}
function getVolcengineSlotMedia(_0x34da48 = {}, _0x71217c) {
  return String(normalizeInputUrlsBySlot(_0x34da48)[_0x71217c] || "").trim();
}
function collectVolcengineSeedance2FrameImages({
  inputImages = [],
  finalUrlsBySlot = {}
} = {}) {
  const _0x475602 = [];
  appendUniqueUrl(_0x475602, getVolcengineSlotMedia(finalUrlsBySlot, "firstFrame"));
  appendUniqueUrl(_0x475602, getVolcengineSlotMedia(finalUrlsBySlot, "lastFrame"));
  normalizeInputList(inputImages).forEach(_0x3fd33d => appendUniqueUrl(_0x475602, _0x3fd33d));
  return _0x475602;
}
function collectVolcengineSeedance2ReferenceImages({
  inputImages = [],
  finalUrlsBySlot = {}
} = {}) {
  const _0x5321c3 = [];
  appendUniqueUrl(_0x5321c3, getVolcengineSlotMedia(finalUrlsBySlot, "referenceImage"));
  const set = new Set(normalizeInputList(Object.values(normalizeInputUrlsBySlot(finalUrlsBySlot))));
  normalizeInputList(inputImages).forEach(_0x19027e => {
    if (!set.has(_0x19027e)) {
      appendUniqueUrl(_0x5321c3, _0x19027e);
    }
  });
  return _0x5321c3;
}
function pushVolcengineContentItem(_0x2e44af, _0x2690b6, _0x411472, _0x46f868) {
  const _0x37ad50 = String(_0x411472 || "").trim();
  if (!_0x37ad50) {
    return;
  }
  const _0x53f237 = {
    type: _0x2690b6
  };
  if (_0x2690b6 === "image_url") {
    _0x53f237.image_url = {
      url: _0x37ad50
    };
  } else if (_0x2690b6 === "video_url") {
    _0x53f237.video_url = {
      url: _0x37ad50
    };
  } else if (_0x2690b6 === "audio_url") {
    _0x53f237.audio_url = {
      url: _0x37ad50
    };
  }
  if (_0x46f868) {
    _0x53f237.role = _0x46f868;
  }
  _0x2e44af.push(_0x53f237);
}
export function volcengineSeedance2Video({
  currentBody: _0x1ec948,
  inputImages = [],
  inputVideos = [],
  inputAudios = [],
  payload = {},
  finalPrompt = "",
  finalUrlsBySlot = {},
  modelToken = "",
  executionManifest: _0x227665
}) {
  const _0x803b3b = {
    ..._0x1ec948
  };
  const volcengineSeedance2Policy = getVolcengineSeedance2Policy(_0x227665);
  const _0x2ea807 = String(_0x803b3b.prompt || finalPrompt || payload?.prompt || "").trim();
  const volcengineSeedance2Mode = getVolcengineSeedance2Mode(payload, _0x803b3b);
  const volcengineSeedance2FrameImages = collectVolcengineSeedance2FrameImages({
    inputImages: inputImages,
    finalUrlsBySlot: finalUrlsBySlot
  });
  const volcengineSeedance2ReferenceImages = collectVolcengineSeedance2ReferenceImages({
    inputImages: inputImages,
    finalUrlsBySlot: finalUrlsBySlot
  });
  const inputList = normalizeInputList(inputVideos);
  const inputList2 = normalizeInputList(inputAudios);
  const volcengineOmniReferenceTaskType = normalizeVolcengineOmniReferenceTaskType(_0x803b3b.omni_reference_task_type || payload?.generationParams?.omniReferenceTaskType || payload?.generationParams?.omni_reference_task_type);
  const volcengineSeedance2TaskType = resolveVolcengineSeedance2TaskType({
    routeMode: volcengineSeedance2Mode,
    frameImageCount: volcengineSeedance2FrameImages.length,
    referenceImageCount: volcengineSeedance2ReferenceImages.length,
    videoCount: inputList.length,
    audioCount: inputList2.length
  });
  const _0x4411b7 = [];
  if (_0x2ea807) {
    _0x4411b7.push({
      type: "text",
      text: _0x2ea807
    });
  }
  if (volcengineSeedance2TaskType === "text2video") {
    if (!_0x2ea807) {
      throw new Error("Volcengine Seedance prompt is required");
    }
    if (volcengineSeedance2FrameImages.length > 0 || inputList.length > 0 || inputList2.length > 0) {
      throw new Error("Volcengine Seedance text mode does not accept media input");
    }
  } else if (volcengineSeedance2TaskType === "image2video") {
    if (inputList.length > 0 || inputList2.length > 0) {
      throw new Error("Volcengine Seedance image mode does not accept video or audio input");
    }
    if (volcengineSeedance2FrameImages.length < 1) {
      throw new Error("Volcengine Seedance image mode requires 1 image input");
    }
    pushVolcengineContentItem(_0x4411b7, "image_url", volcengineSeedance2FrameImages[0], "first_frame");
  } else if (volcengineSeedance2TaskType === "frames2video") {
    if (inputList.length > 0 || inputList2.length > 0) {
      throw new Error("Volcengine Seedance first-last-frame mode only accepts images");
    }
    if (volcengineSeedance2FrameImages.length < 2) {
      throw new Error("Volcengine Seedance first-last-frame mode requires 2 image inputs");
    }
    pushVolcengineContentItem(_0x4411b7, "image_url", volcengineSeedance2FrameImages[0], "first_frame");
    pushVolcengineContentItem(_0x4411b7, "image_url", volcengineSeedance2FrameImages[1], "last_frame");
  } else {
    const positiveInteger = normalizePositiveInteger(volcengineSeedance2Policy.maxImageCount, 9);
    const positiveInteger2 = normalizePositiveInteger(volcengineSeedance2Policy.maxVideoReferenceCount, 3);
    const positiveInteger3 = normalizePositiveInteger(volcengineSeedance2Policy.maxAudioReferenceCount, 3);
    const _0x682e1f = volcengineSeedance2Policy.allowAudioOnlyReferences === true;
    if (volcengineSeedance2ReferenceImages.length + inputList.length <= 0 && (!_0x682e1f || !(inputList2.length > 0))) {
      throw new Error("Volcengine Seedance multimodal mode requires image or video input");
    }
    if (volcengineSeedance2ReferenceImages.length > positiveInteger) {
      throw new Error("Volcengine Seedance multimodal mode supports at most " + positiveInteger + " image inputs");
    }
    if (inputList.length > positiveInteger2) {
      throw new Error("Volcengine Seedance multimodal mode supports at most " + positiveInteger2 + " video inputs");
    }
    if (inputList2.length > positiveInteger3) {
      throw new Error("Volcengine Seedance multimodal mode supports at most " + positiveInteger3 + " audio inputs");
    }
    volcengineSeedance2ReferenceImages.slice(0, positiveInteger).forEach(_0x359f26 => pushVolcengineContentItem(_0x4411b7, "image_url", _0x359f26, "reference_image"));
    inputList.slice(0, positiveInteger2).forEach(_0x584061 => pushVolcengineContentItem(_0x4411b7, "video_url", _0x584061, "reference_video"));
    inputList2.slice(0, positiveInteger3).forEach(_0x1243b8 => pushVolcengineContentItem(_0x4411b7, "audio_url", _0x1243b8, "reference_audio"));
  }
  if (_0x4411b7.length === 0) {
    throw new Error("Volcengine Seedance request content is empty");
  }
  if (volcengineOmniReferenceTaskType === "edit" && inputList.length < 1) {
    throw new Error("Volcengine Seedance edit mode requires a reference video");
  }
  const model = modelToken || _0x803b3b.model || stripPrefix(payload.model, "volcengine/");
  const _0x17e5f3 = volcengineSeedance2Policy.roleImagesRequireAdaptiveRatio === true && (volcengineSeedance2TaskType === "image2video" || volcengineSeedance2TaskType === "frames2video") ? "adaptive" : normalizeVolcengineSeedance2Ratio(_0x803b3b.ratio, volcengineSeedance2Policy);
  const _0x5a6690 = volcengineOmniReferenceTaskType === "edit";
  const _0x2550b3 = {
    model: model,
    content: _0x4411b7,
    resolution: normalizeVolcengineSeedance2Resolution(_0x803b3b.resolution, volcengineSeedance2Policy, model),
    ratio: _0x5a6690 ? "adaptive" : _0x17e5f3,
    duration: _0x5a6690 ? -1 : normalizeVolcengineSeedance2Duration(_0x803b3b.duration, volcengineSeedance2Policy),
    generate_audio: normalizeVolcengineBoolean(_0x803b3b.generate_audio, true),
    watermark: normalizeVolcengineBoolean(_0x803b3b.watermark, false)
  };
  if (volcengineSeedance2Policy.supportsOutputFormatParam === true) {
    _0x2550b3.output_format = normalizeVolcengineSeedance2OutputFormat(_0x803b3b.output_format);
  }
  if (normalizeVolcengineBoolean(_0x803b3b.webSearch, false)) {
    _0x2550b3.tools = [{
      type: "web_search"
    }];
  }
  const volcengineSeedance2Priority = normalizeVolcengineSeedance2Priority(_0x803b3b.priority);
  if (volcengineSeedance2Priority !== null && volcengineSeedance2Priority > 0) {
    _0x2550b3.priority = volcengineSeedance2Priority;
  }
  if (volcengineSeedance2Policy.supportsSeedParam === true) {
    const optionalIntegerInRange = normalizeOptionalIntegerInRange(_0x803b3b.seed, {
      min: -1,
      max: 2147483647
    });
    if (optionalIntegerInRange !== null) {
      _0x2550b3.seed = optionalIntegerInRange;
    }
  }
  if (volcengineOmniReferenceTaskType) {
    _0x2550b3.omni_reference_task_type = volcengineOmniReferenceTaskType;
  }
  return _0x2550b3;
}
