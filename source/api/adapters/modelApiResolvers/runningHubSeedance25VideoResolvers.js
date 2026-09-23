import { appendUniqueUrl, normalizeInputList, normalizeInputUrlsBySlot, normalizeOptionalIntegerInRange } from "./sharedResolverUtils.js";
const RUNNINGHUB_SEEDANCE_2_5_ENDPOINTS = Object.freeze({
  text: "https://www.runninghub.cn/openapi/v2/bytedance/seedance-2.5-token/text-to-video",
  image: "https://www.runninghub.cn/openapi/v2/bytedance/seedance-2.5-token/image-to-video",
  reference: "https://www.runninghub.cn/openapi/v2/bytedance/seedance-2.5-token/multimodal-video"
});
function normalizeRunningHubSeedance25Mode(_0x3d48ce) {
  const _0x16ed88 = String(_0x3d48ce || "").trim().toLowerCase();
  if (_0x16ed88 === "multimodal2video" || _0x16ed88 === "reference") {
    return "multimodal2video";
  }
  if (_0x16ed88 === "frames2video" || _0x16ed88 === "frames") {
    return "frames2video";
  }
  if (_0x16ed88 === "image2video" || _0x16ed88 === "image" || _0x16ed88 === "frame") {
    return "image2video";
  }
  return "text2video";
}
function getRunningHubSeedance25Mode(_0x111ebe = {}, _0x3525be = {}) {
  return normalizeRunningHubSeedance25Mode(_0x3525be.rh_seedance_2_mode || _0x111ebe?.generationParams?.rh_seedance_2_mode || _0x111ebe?.rh_seedance_2_mode);
}
function getRunningHubSeedance25OmniReferenceTaskType(_0x4fd048 = {}, _0x5bde12 = {}) {
  const _0x23f8ce = String(_0x4fd048?.generationParams?.omniReferenceTaskType || _0x4fd048?.omniReferenceTaskType || _0x5bde12.omniReferenceTaskType || "").trim().toLowerCase();
  if (_0x23f8ce === "edit") {
    return "edit";
  } else {
    return "auto";
  }
}
function getRawMediaCount(_0x4ec468 = {}, _0x23743f = [], _0x21f687 = "") {
  const _0x1013f2 = _0x21f687 === "audio" ? "audioUrl" : _0x21f687 + "Url";
  return Math.max(normalizeInputList(_0x23743f).length, normalizeInputList(_0x4ec468?.[_0x21f687 + "s"]).length, normalizeInputList(_0x4ec468?.[_0x21f687 + "Urls"]).length, String(_0x4ec468?.[_0x1013f2] || "").trim() ? 1 : 0);
}
function getRunningHubSeedance25MediaCounts({
  payload = {},
  inputImages = [],
  inputVideos = [],
  inputAudios = []
} = {}) {
  return Object.freeze({
    image: getRawMediaCount(payload, inputImages, "image"),
    video: getRawMediaCount(payload, inputVideos, "video"),
    audio: getRawMediaCount(payload, inputAudios, "audio")
  });
}
function collectSlotImages({
  inputImages = [],
  finalUrlsBySlot = {},
  slotIds = []
} = {}) {
  const _0x2fe768 = [];
  const inputUrlsBySlot = normalizeInputUrlsBySlot(finalUrlsBySlot);
  const set = new Set(normalizeInputList(Object.values(inputUrlsBySlot)));
  slotIds.forEach(_0x3c1667 => appendUniqueUrl(_0x2fe768, inputUrlsBySlot[_0x3c1667]));
  normalizeInputList(inputImages).forEach(_0x1d5dce => {
    if (!set.has(_0x1d5dce)) {
      appendUniqueUrl(_0x2fe768, _0x1d5dce);
    }
  });
  return _0x2fe768;
}
function resolveRunningHubSeedance25Route(_0x2e64ac = {}) {
  const runningHubSeedance25MediaCounts = getRunningHubSeedance25MediaCounts(_0x2e64ac);
  if (runningHubSeedance25MediaCounts.image + runningHubSeedance25MediaCounts.video + runningHubSeedance25MediaCounts.audio <= 0) {
    return "text";
  }
  const runningHubSeedance25Mode = getRunningHubSeedance25Mode(_0x2e64ac.payload, _0x2e64ac.currentBody);
  if (runningHubSeedance25Mode === "multimodal2video") {
    return "reference";
  }
  if (runningHubSeedance25Mode === "image2video" || runningHubSeedance25Mode === "frames2video") {
    return "image";
  }
  return "text";
}
function removeTransientFields(_0x5195bf) {
  delete _0x5195bf.rh_seedance_2_mode;
  delete _0x5195bf.firstFrameUrl;
  delete _0x5195bf.lastFrameUrl;
  delete _0x5195bf.imageUrls;
  delete _0x5195bf.videoUrls;
  delete _0x5195bf.audioUrls;
}
function removeUnsupportedFields(_0x544439, _0x376e0d) {
  if (_0x376e0d !== "text") {
    delete _0x544439.webSearch;
  }
  if (_0x376e0d !== "reference") {
    delete _0x544439.omniReferenceTaskType;
  }
  if (_0x376e0d === "text") {
    delete _0x544439.realPersonMode;
    delete _0x544439.conversionSlots;
  }
}
function normalizeConversionSlots(_0x32b1a2) {
  const _0x424440 = Array.isArray(_0x32b1a2) ? _0x32b1a2 : ["all"];
  const _0x20334f = _0x424440.map(_0x2b37a7 => String(_0x2b37a7 || "").trim()).filter(Boolean);
  if (_0x20334f.length > 0) {
    return _0x20334f;
  } else {
    return ["all"];
  }
}
function applyRealPersonConversionSlots(_0x1b9e21) {
  if (_0x1b9e21.realPersonMode === true) {
    _0x1b9e21.conversionSlots = normalizeConversionSlots(_0x1b9e21.conversionSlots);
  } else {
    delete _0x1b9e21.conversionSlots;
  }
}
export function runninghubSeedance25Video({
  currentBody: _0x333a38,
  inputImages = [],
  inputVideos = [],
  inputAudios = [],
  payload = {},
  finalPrompt = "",
  finalUrlsBySlot = {}
}) {
  const _0x451ebd = {
    ..._0x333a38
  };
  const _0x2383b2 = String(_0x451ebd.prompt || finalPrompt || payload?.prompt || "").trim();
  if (!_0x2383b2) {
    throw new Error("RunningHub Seedance 2.5 prompt is required");
  }
  const runningHubSeedance25Mode = getRunningHubSeedance25Mode(payload, _0x451ebd);
  const runningHubSeedance25MediaCounts = getRunningHubSeedance25MediaCounts({
    payload: payload,
    inputImages: inputImages,
    inputVideos: inputVideos,
    inputAudios: inputAudios
  });
  const _0x5902d1 = runningHubSeedance25MediaCounts.image + runningHubSeedance25MediaCounts.video + runningHubSeedance25MediaCounts.audio > 0;
  const _0x345d9a = _0x5902d1 ? runningHubSeedance25Mode : "text2video";
  const _0x188339 = _0x345d9a === "multimodal2video" ? "reference" : _0x345d9a === "image2video" || _0x345d9a === "frames2video" ? "image" : "text";
  const slotImages = collectSlotImages({
    inputImages: inputImages,
    finalUrlsBySlot: finalUrlsBySlot,
    slotIds: ["firstFrame", "lastFrame"]
  });
  const slotImages2 = collectSlotImages({
    inputImages: inputImages,
    finalUrlsBySlot: finalUrlsBySlot,
    slotIds: ["referenceImage"]
  });
  const inputList = normalizeInputList(inputVideos);
  const inputList2 = normalizeInputList(inputAudios);
  _0x451ebd.prompt = _0x2383b2;
  const optionalIntegerInRange = normalizeOptionalIntegerInRange(_0x451ebd.seed, {
    min: -1,
    max: 2147483647
  });
  if (optionalIntegerInRange === null) {
    delete _0x451ebd.seed;
  } else {
    _0x451ebd.seed = optionalIntegerInRange;
  }
  removeTransientFields(_0x451ebd);
  removeUnsupportedFields(_0x451ebd, _0x188339);
  if (_0x188339 === "text") {
    if (_0x5902d1) {
      throw new Error("RunningHub Seedance 2.5 text-to-video mode does not accept media input; choose image, frames, or multimodal mode");
    }
    return _0x451ebd;
  }
  if (_0x188339 === "reference") {
    if (slotImages2.length + inputList.length + inputList2.length <= 0) {
      throw new Error("RunningHub Seedance 2.5 multimodal mode requires image, video, or audio input");
    }
    if (runningHubSeedance25MediaCounts.image > 30) {
      throw new Error("RunningHub Seedance 2.5 multimodal mode supports at most 30 image inputs");
    }
    if (runningHubSeedance25MediaCounts.video > 10) {
      throw new Error("RunningHub Seedance 2.5 multimodal mode supports at most 10 video inputs");
    }
    if (runningHubSeedance25MediaCounts.audio > 10) {
      throw new Error("RunningHub Seedance 2.5 multimodal mode supports at most 10 audio inputs");
    }
    if (slotImages2.length > 0) {
      _0x451ebd.imageUrls = slotImages2.slice(0, 30);
    }
    if (inputList.length > 0) {
      _0x451ebd.videoUrls = inputList.slice(0, 10);
    }
    if (inputList2.length > 0) {
      _0x451ebd.audioUrls = inputList2.slice(0, 10);
    }
    _0x451ebd.omniReferenceTaskType = getRunningHubSeedance25OmniReferenceTaskType(payload, _0x451ebd);
    applyRealPersonConversionSlots(_0x451ebd);
    return _0x451ebd;
  }
  if (runningHubSeedance25MediaCounts.video > 0 || runningHubSeedance25MediaCounts.audio > 0) {
    throw new Error("RunningHub Seedance 2.5 image/frame modes only accept image input; use multimodal mode for video or audio");
  }
  if (_0x345d9a === "image2video" && slotImages.length !== 1) {
    throw new Error("RunningHub Seedance 2.5 image-to-video mode requires exactly 1 image input");
  }
  if (_0x345d9a === "frames2video" && slotImages.length !== 2) {
    throw new Error("RunningHub Seedance 2.5 first-last-frame mode requires exactly 2 image inputs");
  }
  _0x451ebd.firstFrameUrl = slotImages[0];
  if (slotImages[1]) {
    _0x451ebd.lastFrameUrl = slotImages[1];
  }
  _0x451ebd.ratio = "adaptive";
  applyRealPersonConversionSlots(_0x451ebd);
  return _0x451ebd;
}
export function runninghubSeedance25VideoEndpoint(_0x3c51ca = {}) {
  return RUNNINGHUB_SEEDANCE_2_5_ENDPOINTS[resolveRunningHubSeedance25Route(_0x3c51ca)];
}
