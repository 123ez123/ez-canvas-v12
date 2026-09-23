import { appendUniqueUrl, normalizeInputList, normalizeInputUrlsBySlot, normalizeKlingKeepOriginalSound, normalizeOptionalIntegerInRange, replaceKlingO1PromptImageReferences } from "./sharedResolverUtils.js";
const RUNNINGHUB_HAPPYHORSE_ENDPOINTS = Object.freeze({
  text: "https://www.runninghub.cn/openapi/v2/alibaba/happyhorse-1.0/text-to-video",
  image: "https://www.runninghub.cn/openapi/v2/alibaba/happyhorse-1.0/image-to-video",
  reference: "https://www.runninghub.cn/openapi/v2/alibaba/happyhorse-1.0/reference-to-video",
  edit: "https://www.runninghub.cn/openapi/v2/alibaba/happyhorse-1.0/video-edit"
});
const RUNNINGHUB_HAPPYHORSE_11_ENDPOINTS = Object.freeze({
  text: "https://www.runninghub.cn/openapi/v2/alibaba/happyhorse-1.1/text-to-video",
  image: "https://www.runninghub.cn/openapi/v2/alibaba/happyhorse-1.1/image-to-video",
  reference: "https://www.runninghub.cn/openapi/v2/alibaba/happyhorse-1.1/reference-to-video"
});
function normalizeHappyHorseGenerationMode(_0x4ff33e) {
  const _0x3eab77 = String(_0x4ff33e || "").trim().toLowerCase();
  if (_0x3eab77 === "image" || _0x3eab77 === "reference" || _0x3eab77 === "edit") {
    return _0x3eab77;
  } else {
    return "auto";
  }
}
function getRunningHubHappyHorseMode(_0x4c2a90 = {}, _0x1319d9 = {}) {
  return normalizeHappyHorseGenerationMode(_0x1319d9.happyhorse_mode || _0x4c2a90?.generationParams?.happyhorse_mode || _0x4c2a90?.happyhorse_mode);
}
function isRunningHubHappyHorse11Model(_0x383027 = {}, _0x58c57c = {}, _0x1fafc7 = "", _0x405bb5 = {}, _0x4e5513 = {}) {
  const _0xadda84 = String(_0x405bb5?.id || _0x4e5513?.modelId || _0x1fafc7 || _0x383027?.model || _0x383027?.generationParams?.model || _0x58c57c?.model || "").trim().toLowerCase();
  return _0xadda84.includes("happyhorse-1.1") || _0xadda84.includes("happyhorse-1-1");
}
function normalizeRunningHubHappyHorseAudioSettingValue(_0x24296d) {
  const _0x3cd75a = String(_0x24296d || "").trim().toLowerCase();
  if (_0x3cd75a === "origin") {
    return "origin";
  } else {
    return "auto";
  }
}
export function runninghubHappyHorseVideo({
  currentBody: _0xe2f733,
  inputImages = [],
  inputVideos = [],
  payload = {},
  finalPrompt = "",
  finalUrlsBySlot = {},
  modelToken = "",
  executionManifest = {},
  modelManifest = {}
}) {
  const _0x2bd153 = {
    ..._0xe2f733
  };
  const isRunningHubHappyHorse11Model2 = isRunningHubHappyHorse11Model(payload, _0xe2f733, modelToken, executionManifest, modelManifest);
  const _0x4f5160 = String(_0x2bd153.prompt || finalPrompt || payload?.prompt || "").trim();
  if (!_0x4f5160) {
    throw new Error("RunningHub HappyHorse 1.0 prompt is required");
  }
  const inputList = normalizeInputList(inputImages);
  const inputList2 = normalizeInputList(inputVideos);
  const inputUrlsBySlot = normalizeInputUrlsBySlot(finalUrlsBySlot);
  const _0x496c99 = (_0x25015f = [], _0x19cd55 = []) => {
    const _0x3ba8e9 = [];
    const _0x4a8e9d = _0x30fc79 => {
      const _0x55cf5e = String(_0x30fc79 || "").trim();
      if (_0x55cf5e && !_0x3ba8e9.includes(_0x55cf5e)) {
        _0x3ba8e9.push(_0x55cf5e);
      }
    };
    _0x25015f.forEach(_0x2cadb8 => _0x4a8e9d(inputUrlsBySlot[_0x2cadb8]));
    normalizeInputList(_0x19cd55).forEach(_0x4a8e9d);
    return _0x3ba8e9;
  };
  let runningHubHappyHorseMode = getRunningHubHappyHorseMode(payload, _0x2bd153);
  const _0x302a7e = inputList.length > 0 || inputList2.length > 0 || Object.keys(inputUrlsBySlot).length > 0;
  if (runningHubHappyHorseMode !== "auto" && !_0x302a7e) {
    runningHubHappyHorseMode = "auto";
  }
  _0x2bd153.prompt = _0x4f5160;
  const optionalIntegerInRange = normalizeOptionalIntegerInRange(_0x2bd153.seed, {
    min: 0,
    max: 2147483647
  });
  if (optionalIntegerInRange === null) {
    delete _0x2bd153.seed;
  } else {
    _0x2bd153.seed = optionalIntegerInRange;
  }
  delete _0x2bd153.happyhorse_mode;
  delete _0x2bd153.imageUrl;
  delete _0x2bd153.imageUrls;
  delete _0x2bd153.videoUrl;
  if (isRunningHubHappyHorse11Model2 && inputList2.length > 0) {
    throw new Error("RunningHub HappyHorse 1.1 does not support video edit mode");
  }
  if (runningHubHappyHorseMode === "edit") {
    if (isRunningHubHappyHorse11Model2) {
      throw new Error("RunningHub HappyHorse 1.1 does not support video edit mode");
    }
    if (!inputList2[0]) {
      throw new Error("RunningHub HappyHorse 1.0 video edit requires videoUrl input");
    }
    const _0x51358b = _0x496c99(["editRefImage"], inputList);
    _0x2bd153.videoUrl = inputList2[0];
    if (_0x51358b.length > 0) {
      _0x2bd153.imageUrls = _0x51358b.slice(0, 5);
    }
    _0x2bd153.audioSetting = normalizeRunningHubHappyHorseAudioSettingValue(_0x2bd153.audioSetting ?? payload?.generationParams?.audioSetting ?? payload?.generationParams?.audio_setting ?? payload?.audioSetting ?? payload?.audio_setting);
    delete _0x2bd153.aspectRatio;
    delete _0x2bd153.duration;
    delete _0x2bd153.imageUrl;
    return _0x2bd153;
  }
  delete _0x2bd153.audioSetting;
  if (runningHubHappyHorseMode === "image") {
    const _0x1f6dac = _0x496c99(["firstFrame"], inputList);
    if (!_0x1f6dac[0]) {
      throw new Error("RunningHub HappyHorse 1.0 image-to-video requires imageUrl input");
    }
    _0x2bd153.imageUrl = _0x1f6dac[0];
    delete _0x2bd153.imageUrls;
    delete _0x2bd153.videoUrl;
    delete _0x2bd153.aspectRatio;
    return _0x2bd153;
  }
  if (runningHubHappyHorseMode === "reference") {
    const _0x519bd3 = _0x496c99(["referenceImage"], inputList);
    if (_0x519bd3.length <= 0) {
      throw new Error("RunningHub HappyHorse 1.0 reference mode requires imageUrls input");
    }
    _0x2bd153.imageUrls = _0x519bd3.slice(0, 9);
    delete _0x2bd153.imageUrl;
    delete _0x2bd153.videoUrl;
    return _0x2bd153;
  }
  if (inputList.length > 0 || inputList2.length > 0) {
    throw new Error("RunningHub HappyHorse 1.0 media inputs require an explicit mode selection");
  }
  delete _0x2bd153.imageUrl;
  delete _0x2bd153.imageUrls;
  delete _0x2bd153.videoUrl;
  return _0x2bd153;
}
function hasRunningHubHappyHorseEndpointMedia({
  currentBody = {},
  finalUrlsBySlot = {},
  inputImages = [],
  inputVideos = []
} = {}) {
  return normalizeInputList(inputImages).length > 0 || normalizeInputList(inputVideos).length > 0 || Object.keys(normalizeInputUrlsBySlot(finalUrlsBySlot)).length > 0 || Boolean(String(currentBody?.imageUrl || currentBody?.videoUrl || "").trim()) || normalizeInputList(currentBody?.imageUrls).length > 0;
}
export function runninghubHappyHorseVideoEndpoint(_0x474b2d = {}) {
  const {
    payload = {},
    currentBody = {},
    modelToken = "",
    executionManifest = {},
    modelManifest = {}
  } = _0x474b2d;
  const _0x2d82d7 = isRunningHubHappyHorse11Model(payload, currentBody, modelToken, executionManifest, modelManifest) ? RUNNINGHUB_HAPPYHORSE_11_ENDPOINTS : RUNNINGHUB_HAPPYHORSE_ENDPOINTS;
  let runningHubHappyHorseMode = getRunningHubHappyHorseMode(payload, currentBody);
  if (runningHubHappyHorseMode !== "auto" && !hasRunningHubHappyHorseEndpointMedia(_0x474b2d)) {
    runningHubHappyHorseMode = "auto";
  }
  return _0x2d82d7[runningHubHappyHorseMode] || _0x2d82d7.text;
}
const RUNNINGHUB_SEEDANCE_2_ENDPOINTS = Object.freeze({
  mini: Object.freeze({
    text: "https://www.runninghub.cn/openapi/v2/rhart-video/sparkvideo-2.0-mini/text-to-video",
    image: "https://www.runninghub.cn/openapi/v2/rhart-video/sparkvideo-2.0-mini/image-to-video",
    reference: "https://www.runninghub.cn/openapi/v2/rhart-video/sparkvideo-2.0-mini/multimodal-video"
  }),
  fast: Object.freeze({
    text: "https://www.runninghub.cn/openapi/v2/rhart-video/sparkvideo-2.0-fast/text-to-video",
    image: "https://www.runninghub.cn/openapi/v2/rhart-video/sparkvideo-2.0-fast/image-to-video",
    reference: "https://www.runninghub.cn/openapi/v2/rhart-video/sparkvideo-2.0-fast/multimodal-video"
  }),
  standard: Object.freeze({
    text: "https://www.runninghub.cn/openapi/v2/rhart-video/sparkvideo-2.0/text-to-video",
    image: "https://www.runninghub.cn/openapi/v2/rhart-video/sparkvideo-2.0/image-to-video",
    reference: "https://www.runninghub.cn/openapi/v2/rhart-video/sparkvideo-2.0/multimodal-video"
  })
});
function normalizeRunningHubSeedance2Model(_0xce5bfc) {
  const _0x2284a7 = String(_0xce5bfc || "").trim().toLowerCase();
  if (_0x2284a7 === "standard" || _0x2284a7 === "std") {
    return "standard";
  } else {
    return "fast";
  }
}
function normalizeRunningHubSeedance2Mode(_0x422ca6) {
  const _0x4a2fb9 = String(_0x422ca6 || "").trim().toLowerCase();
  if (_0x4a2fb9 === "multimodal2video" || _0x4a2fb9 === "reference") {
    return "multimodal2video";
  }
  if (_0x4a2fb9 === "frames2video" || _0x4a2fb9 === "frames") {
    return "frames2video";
  }
  if (_0x4a2fb9 === "image2video" || _0x4a2fb9 === "image" || _0x4a2fb9 === "frame") {
    return "image2video";
  }
  return "text2video";
}
function getRunningHubSeedance2Model(_0x41883e = {}, _0x356c37 = {}, _0x201fd5 = "", _0x38df65 = {}, _0x3aa176 = {}) {
  const _0x2ab974 = String(_0x201fd5 || _0x41883e?.model || _0x356c37?.model || "").trim().toLowerCase();
  const _0x5c03d7 = String(_0x38df65?.id || _0x3aa176?.modelId || "").trim().toLowerCase();
  if (_0x2ab974.includes("seedance-2.0-mini") || _0x2ab974.includes("sparkvideo-2.0-mini") || _0x5c03d7.includes("seedance-2-mini") || _0x5c03d7.includes("sparkvideo-2.0-mini")) {
    return "mini";
  }
  return normalizeRunningHubSeedance2Model(_0x356c37.rh_seedance_2_model || _0x41883e?.generationParams?.rh_seedance_2_model || _0x41883e?.rh_seedance_2_model);
}
function getRunningHubSeedance2Mode(_0x25fae9 = {}, _0x45180d = {}) {
  return normalizeRunningHubSeedance2Mode(_0x45180d.rh_seedance_2_mode || _0x25fae9?.generationParams?.rh_seedance_2_mode || _0x25fae9?.rh_seedance_2_mode);
}
function collectRunningHubSeedance2SlotImages({
  inputImages = [],
  finalUrlsBySlot = {},
  slotIds = []
} = {}) {
  const _0x21f706 = [];
  const inputUrlsBySlot = normalizeInputUrlsBySlot(finalUrlsBySlot);
  const set = new Set(normalizeInputList(Object.values(inputUrlsBySlot)));
  slotIds.forEach(_0x9d3d0d => appendUniqueUrl(_0x21f706, inputUrlsBySlot[_0x9d3d0d]));
  normalizeInputList(inputImages).forEach(_0x5464d7 => {
    if (!set.has(_0x5464d7)) {
      appendUniqueUrl(_0x21f706, _0x5464d7);
    }
  });
  return _0x21f706;
}
function collectRunningHubSeedance2FrameImages(_0x30d2a2 = {}) {
  return collectRunningHubSeedance2SlotImages({
    ..._0x30d2a2,
    slotIds: ["firstFrame", "lastFrame"]
  });
}
function collectRunningHubSeedance2ReferenceImages(_0x43353e = {}) {
  return collectRunningHubSeedance2SlotImages({
    ..._0x43353e,
    slotIds: ["referenceImage"]
  });
}
function resolveRunningHubSeedance2Route({
  payload = {},
  currentBody = {},
  modelToken = "",
  executionManifest = {},
  modelManifest = {}
} = {}) {
  const runningHubSeedance2Model = getRunningHubSeedance2Model(payload, currentBody, modelToken, executionManifest, modelManifest);
  const runningHubSeedance2Mode = getRunningHubSeedance2Mode(payload, currentBody);
  if (runningHubSeedance2Mode === "multimodal2video") {
    return Object.freeze({
      model: runningHubSeedance2Model,
      route: "reference"
    });
  }
  if (runningHubSeedance2Mode === "image2video" || runningHubSeedance2Mode === "frames2video") {
    return Object.freeze({
      model: runningHubSeedance2Model,
      route: "image"
    });
  }
  return Object.freeze({
    model: runningHubSeedance2Model,
    route: "text"
  });
}
function removeRunningHubSeedance2TransientFields(_0x2458df) {
  delete _0x2458df.rh_seedance_2_model;
  delete _0x2458df.rh_seedance_2_mode;
  delete _0x2458df.firstFrameUrl;
  delete _0x2458df.lastFrameUrl;
  delete _0x2458df.imageUrls;
  delete _0x2458df.videoUrls;
  delete _0x2458df.audioUrls;
}
function normalizeRunningHubSeedance2ConversionSlots(_0x10b67b) {
  const _0x1c3d81 = Array.isArray(_0x10b67b) ? _0x10b67b : ["all"];
  const _0x48aa06 = _0x1c3d81.map(_0x32fc44 => String(_0x32fc44 || "").trim()).filter(Boolean);
  if (_0x48aa06.length > 0) {
    return _0x48aa06;
  } else {
    return ["all"];
  }
}
export function runninghubSeedance2Video({
  currentBody: _0x1a810b,
  inputImages = [],
  inputVideos = [],
  inputAudios = [],
  payload = {},
  finalPrompt = "",
  finalUrlsBySlot = {},
  modelToken = "",
  executionManifest = {},
  modelManifest = {}
}) {
  const _0x41fb73 = {
    ..._0x1a810b
  };
  const _0x2a1011 = String(_0x41fb73.prompt || finalPrompt || payload?.prompt || "").trim();
  if (!_0x2a1011) {
    throw new Error("RunningHub Seedance 2.0 prompt is required");
  }
  const runningHubSeedance2Mode = getRunningHubSeedance2Mode(payload, _0x41fb73);
  const runningHubSeedance2FrameImages = collectRunningHubSeedance2FrameImages({
    inputImages: inputImages,
    finalUrlsBySlot: finalUrlsBySlot
  });
  const runningHubSeedance2ReferenceImages = collectRunningHubSeedance2ReferenceImages({
    inputImages: inputImages,
    finalUrlsBySlot: finalUrlsBySlot
  });
  const inputList = normalizeInputList(inputVideos);
  const inputList2 = normalizeInputList(inputAudios);
  const runningHubKlingV3RawMediaCount = getRunningHubKlingV3RawMediaCount(payload, inputVideos, "video");
  const runningHubKlingV3RawMediaCount2 = getRunningHubKlingV3RawMediaCount(payload, inputAudios, "audio");
  _0x41fb73.prompt = _0x2a1011;
  const optionalIntegerInRange = normalizeOptionalIntegerInRange(_0x41fb73.seed, {
    min: -1,
    max: 2147483647
  });
  if (optionalIntegerInRange === null) {
    delete _0x41fb73.seed;
  } else {
    _0x41fb73.seed = optionalIntegerInRange;
  }
  removeRunningHubSeedance2TransientFields(_0x41fb73);
  if (runningHubSeedance2Mode === "multimodal2video") {
    if (runningHubSeedance2ReferenceImages.length + inputList.length <= 0) {
      throw new Error("RunningHub Seedance 2.0 multimodal mode requires image or video input");
    }
    if (runningHubSeedance2ReferenceImages.length > 9) {
      throw new Error("RunningHub Seedance 2.0 multimodal mode supports at most 9 image inputs");
    }
    if (runningHubKlingV3RawMediaCount > 3) {
      throw new Error("RunningHub Seedance 2.0 multimodal mode supports at most 3 video inputs");
    }
    if (runningHubKlingV3RawMediaCount2 > 3) {
      throw new Error("RunningHub Seedance 2.0 multimodal mode supports at most 3 audio inputs");
    }
    if (inputList2.length > 0 && runningHubSeedance2ReferenceImages.length + inputList.length <= 0) {
      throw new Error("RunningHub Seedance 2.0 audio input requires image or video input");
    }
    if (runningHubSeedance2ReferenceImages.length > 0) {
      _0x41fb73.imageUrls = runningHubSeedance2ReferenceImages.slice(0, 9);
    }
    if (inputList.length > 0) {
      _0x41fb73.videoUrls = inputList.slice(0, 3);
    }
    if (inputList2.length > 0) {
      _0x41fb73.audioUrls = inputList2.slice(0, 3);
    }
    if (_0x41fb73.realPersonMode === true) {
      _0x41fb73.conversionSlots = normalizeRunningHubSeedance2ConversionSlots(_0x41fb73.conversionSlots);
    } else {
      delete _0x41fb73.conversionSlots;
    }
    delete _0x41fb73.webSearch;
    return _0x41fb73;
  }
  if (runningHubKlingV3RawMediaCount > 0) {
    throw new Error("RunningHub Seedance 2.0 text/image/frame modes do not accept video input; use multimodal mode");
  }
  if (runningHubKlingV3RawMediaCount2 > 0) {
    throw new Error("RunningHub Seedance 2.0 text/image/frame modes do not accept audio input; use multimodal mode");
  }
  if (runningHubSeedance2Mode === "text2video") {
    if (runningHubSeedance2FrameImages.length > 0) {
      throw new Error("RunningHub Seedance 2.0 text-to-video mode does not accept image input");
    }
    delete _0x41fb73.realPersonMode;
    delete _0x41fb73.conversionSlots;
    return _0x41fb73;
  }
  if (runningHubSeedance2Mode === "image2video" && runningHubSeedance2FrameImages.length !== 1) {
    throw new Error("RunningHub Seedance 2.0 image-to-video mode requires exactly 1 image input");
  }
  if (runningHubSeedance2Mode === "frames2video" && runningHubSeedance2FrameImages.length !== 2) {
    throw new Error("RunningHub Seedance 2.0 first-last-frame mode requires exactly 2 image inputs");
  }
  _0x41fb73.firstFrameUrl = runningHubSeedance2FrameImages[0];
  if (runningHubSeedance2FrameImages[1]) {
    _0x41fb73.lastFrameUrl = runningHubSeedance2FrameImages[1];
  }
  delete _0x41fb73.webSearch;
  if (_0x41fb73.realPersonMode === true) {
    _0x41fb73.conversionSlots = normalizeRunningHubSeedance2ConversionSlots(_0x41fb73.conversionSlots);
  } else {
    delete _0x41fb73.conversionSlots;
  }
  return _0x41fb73;
}
export function runninghubSeedance2VideoEndpoint({
  payload = {},
  modelToken = "",
  executionManifest = {},
  modelManifest = {}
}) {
  const {
    model: model,
    route: route
  } = resolveRunningHubSeedance2Route({
    payload: payload,
    currentBody: {},
    modelToken: modelToken || payload?.model || "",
    executionManifest: executionManifest,
    modelManifest: modelManifest
  });
  return RUNNINGHUB_SEEDANCE_2_ENDPOINTS[model]?.[route] || RUNNINGHUB_SEEDANCE_2_ENDPOINTS.fast.text;
}
const RUNNINGHUB_KLING_O1_ENDPOINTS = Object.freeze({
  text: "https://www.runninghub.cn/openapi/v2/kling-video-o1/text-to-video",
  image: "https://www.runninghub.cn/openapi/v2/kling-video-o1/image-to-video",
  frames: "https://www.runninghub.cn/openapi/v2/kling-video-o1/start-to-end",
  reference: "https://www.runninghub.cn/openapi/v2/kling-video-o1-std/refrence-to-video",
  edit: "https://www.runninghub.cn/openapi/v2/kling-video-o1-std/edit-video"
});
function normalizeRunningHubKlingO1GenerationMode(_0x253156) {
  const _0x5121c9 = String(_0x253156 || "").trim().toLowerCase();
  if (_0x5121c9 === "reference" || _0x5121c9 === "edit") {
    return _0x5121c9;
  }
  return "frame";
}
function normalizeRunningHubKlingO1QualityMode(_0xe3f1c3) {
  const _0x57b33d = String(_0xe3f1c3 || "").trim().toLowerCase();
  if (_0x57b33d === "pro") {
    return "pro";
  } else {
    return "std";
  }
}
function normalizeRunningHubKlingO1AspectRatio(_0x190a9e) {
  const _0x5e122e = String(_0x190a9e || "9:16").trim();
  if (["16:9", "9:16", "1:1"].includes(_0x5e122e)) {
    return _0x5e122e;
  } else {
    return "9:16";
  }
}
function normalizeRunningHubKlingO1Duration(_0x2bd6a7) {
  const _0x419c9a = Number(_0x2bd6a7);
  if (Number.isFinite(_0x419c9a) && Math.trunc(_0x419c9a) === 10) {
    return "10";
  } else {
    return "5";
  }
}
function getRunningHubKlingO1GenerationMode(_0x305e20 = {}, _0x1c286b = {}) {
  return normalizeRunningHubKlingO1GenerationMode(_0x1c286b.rh_kling_o1_generation_mode || _0x305e20?.generationParams?.rh_kling_o1_generation_mode || _0x305e20?.rh_kling_o1_generation_mode);
}
function collectRunningHubKlingO1FrameImages({
  inputImages = [],
  finalUrlsBySlot = {}
} = {}) {
  const _0x1ea244 = [];
  const inputUrlsBySlot = normalizeInputUrlsBySlot(finalUrlsBySlot);
  appendUniqueUrl(_0x1ea244, inputUrlsBySlot.firstFrame);
  appendUniqueUrl(_0x1ea244, inputUrlsBySlot.lastFrame);
  normalizeInputList(inputImages).forEach(_0x19c4ef => appendUniqueUrl(_0x1ea244, _0x19c4ef));
  return _0x1ea244;
}
function collectRunningHubKlingO1ReferenceImages({
  inputImages = [],
  finalUrlsBySlot = {}
} = {}) {
  const _0x573bca = [];
  const inputUrlsBySlot = normalizeInputUrlsBySlot(finalUrlsBySlot);
  appendUniqueUrl(_0x573bca, inputUrlsBySlot.referenceImage);
  normalizeInputList(inputImages).forEach(_0x18d790 => appendUniqueUrl(_0x573bca, _0x18d790));
  return _0x573bca;
}
function resolveRunningHubKlingO1Route({
  inputImages = [],
  inputVideos = [],
  payload = {},
  finalUrlsBySlot = {},
  currentBody = {}
} = {}) {
  const runningHubKlingO1GenerationMode = getRunningHubKlingO1GenerationMode(payload, currentBody);
  if (runningHubKlingO1GenerationMode === "reference") {
    return "reference";
  }
  if (runningHubKlingO1GenerationMode === "edit") {
    return "edit";
  }
  const _0x420525 = collectRunningHubKlingO1FrameImages({
    inputImages: inputImages,
    finalUrlsBySlot: finalUrlsBySlot
  }).length;
  if (_0x420525 >= 2) {
    return "frames";
  }
  if (_0x420525 === 1) {
    return "image";
  }
  const _0x26ea6b = normalizeInputList(inputVideos).length;
  if (_0x26ea6b > 0) {
    return "reference";
  } else {
    return "text";
  }
}
export function runninghubKlingO1Video({
  currentBody: _0xf2d185,
  inputImages = [],
  inputVideos = [],
  payload = {},
  finalUrlsBySlot = {}
}) {
  const _0x50c909 = {
    ..._0xf2d185
  };
  const runningHubKlingO1GenerationMode = getRunningHubKlingO1GenerationMode(payload, _0x50c909);
  const klingKeepOriginalSound = normalizeKlingKeepOriginalSound(payload?.generationParams?.keepOriginalSound ?? payload?.generationParams?.keep_original_sound ?? payload?.keepOriginalSound ?? payload?.keep_original_sound ?? _0x50c909.keepOriginalSound ?? _0x50c909.keep_original_sound);
  const _0xa24cc0 = String(_0x50c909.prompt || payload?.prompt || "").trim();
  if (!_0xa24cc0) {
    throw new Error("RunningHub Kling O1 prompt is required");
  }
  _0x50c909.prompt = _0xa24cc0;
  _0x50c909.mode = normalizeRunningHubKlingO1QualityMode(_0x50c909.mode);
  _0x50c909.aspectRatio = normalizeRunningHubKlingO1AspectRatio(_0x50c909.aspectRatio);
  _0x50c909.duration = normalizeRunningHubKlingO1Duration(_0x50c909.duration);
  delete _0x50c909.rh_kling_o1_generation_mode;
  delete _0x50c909.keep_original_sound;
  delete _0x50c909.keepOriginalSound;
  delete _0x50c909.firstImageUrl;
  delete _0x50c909.lastImageUrl;
  delete _0x50c909.imageUrls;
  delete _0x50c909.videoUrl;
  const inputList = normalizeInputList(inputVideos);
  const _0x2a8589 = Math.max(inputList.length, normalizeInputList(payload?.videos).length, normalizeInputList(payload?.videoUrls).length, String(payload?.videoUrl || "").trim() ? 1 : 0);
  if (runningHubKlingO1GenerationMode === "edit") {
    const _0x323620 = [];
    collectRunningHubKlingO1FrameImages({
      inputImages: inputImages,
      finalUrlsBySlot: finalUrlsBySlot
    }).forEach(_0x12c6ec => appendUniqueUrl(_0x323620, _0x12c6ec));
    collectRunningHubKlingO1ReferenceImages({
      inputImages: inputImages,
      finalUrlsBySlot: finalUrlsBySlot
    }).forEach(_0x44ebe5 => appendUniqueUrl(_0x323620, _0x44ebe5));
    if (_0x323620.length > 0) {
      throw new Error("RunningHub Kling O1 edit mode does not accept image input");
    }
    if (_0x2a8589 < 1 || !inputList[0]) {
      throw new Error("RunningHub Kling O1 edit mode requires 1 video input");
    }
    if (_0x2a8589 > 1) {
      throw new Error("RunningHub Kling O1 edit mode supports at most 1 video input");
    }
    _0x50c909.mode = "std";
    _0x50c909.videoUrl = inputList[0];
    _0x50c909.keepOriginalSound = klingKeepOriginalSound;
    delete _0x50c909.aspectRatio;
    delete _0x50c909.duration;
    return _0x50c909;
  }
  if (runningHubKlingO1GenerationMode === "reference") {
    const runningHubKlingO1ReferenceImages = collectRunningHubKlingO1ReferenceImages({
      inputImages: inputImages,
      finalUrlsBySlot: finalUrlsBySlot
    });
    if (runningHubKlingO1ReferenceImages.length < 1) {
      throw new Error("RunningHub Kling O1 reference mode requires at least 1 image input");
    }
    if (runningHubKlingO1ReferenceImages.length > 7) {
      throw new Error("RunningHub Kling O1 reference mode supports at most 7 image inputs");
    }
    if (_0x2a8589 < 1 || !inputList[0]) {
      throw new Error("RunningHub Kling O1 reference mode requires 1 video input");
    }
    if (_0x2a8589 > 1) {
      throw new Error("RunningHub Kling O1 reference mode supports at most 1 video input");
    }
    _0x50c909.imageUrls = runningHubKlingO1ReferenceImages;
    _0x50c909.videoUrl = inputList[0];
    _0x50c909.keepOriginalSound = klingKeepOriginalSound;
    _0x50c909.prompt = replaceKlingO1PromptImageReferences(_0x50c909.prompt, runningHubKlingO1ReferenceImages.length);
    return _0x50c909;
  }
  const runningHubKlingO1FrameImages = collectRunningHubKlingO1FrameImages({
    inputImages: inputImages,
    finalUrlsBySlot: finalUrlsBySlot
  });
  if (inputList.length > 0) {
    throw new Error("RunningHub Kling O1 frame mode does not accept video input; use reference mode");
  }
  if (runningHubKlingO1FrameImages.length > 2) {
    throw new Error("RunningHub Kling O1 frame mode supports at most 2 image inputs");
  }
  if (runningHubKlingO1FrameImages[0]) {
    _0x50c909.firstImageUrl = runningHubKlingO1FrameImages[0];
  }
  if (runningHubKlingO1FrameImages[1]) {
    _0x50c909.lastImageUrl = runningHubKlingO1FrameImages[1];
  }
  _0x50c909.prompt = replaceKlingO1PromptImageReferences(_0x50c909.prompt, runningHubKlingO1FrameImages.length);
  return _0x50c909;
}
export function runninghubKlingO1VideoEndpoint({
  inputImages = [],
  inputVideos = [],
  payload = {},
  finalUrlsBySlot = {}
}) {
  const runningHubKlingO1Route = resolveRunningHubKlingO1Route({
    inputImages: inputImages,
    inputVideos: inputVideos,
    payload: payload,
    finalUrlsBySlot: finalUrlsBySlot
  });
  return RUNNINGHUB_KLING_O1_ENDPOINTS[runningHubKlingO1Route] || RUNNINGHUB_KLING_O1_ENDPOINTS.text;
}
const RUNNINGHUB_KLING_V3_ENDPOINTS = Object.freeze({
  "turbo-pro": Object.freeze({
    text: "https://www.runninghub.cn/openapi/v2/kling-v3-turbo-pro/text-to-video",
    image: "https://www.runninghub.cn/openapi/v2/kling-v3-turbo-pro/image-to-video"
  }),
  std: Object.freeze({
    text: "https://www.runninghub.cn/openapi/v2/kling-v3.0-std/text-to-video",
    image: "https://www.runninghub.cn/openapi/v2/kling-v3.0-std/image-to-video"
  }),
  pro: Object.freeze({
    text: "https://www.runninghub.cn/openapi/v2/kling-v3.0-pro/text-to-video",
    image: "https://www.runninghub.cn/openapi/v2/kling-v3.0-pro/image-to-video"
  }),
  "4k": Object.freeze({
    text: "https://www.runninghub.cn/openapi/v2/kling-v3-4k/text-to-video",
    image: "https://www.runninghub.cn/openapi/v2/kling-v3-4k/image-to-video"
  })
});
function normalizeRunningHubKlingV3Model(_0x57ea6e) {
  const _0x21d03e = String(_0x57ea6e || "").trim().toLowerCase();
  if (_0x21d03e === "4k") {
    return "4k";
  }
  if (_0x21d03e === "pro") {
    return "pro";
  }
  return "std";
}
function getRunningHubKlingV3Model(_0x3cdb6d = {}, _0x34cadc = {}, _0x5794ef = "", _0x218997 = {}, _0x12df69 = {}) {
  const _0x19eca4 = String(_0x5794ef || _0x3cdb6d?.model || _0x34cadc?.model || "").trim().toLowerCase();
  const _0x4c3ca2 = String(_0x218997?.id || _0x12df69?.modelId || "").trim().toLowerCase();
  if (_0x19eca4.includes("kling-v3-turbo-pro") || _0x4c3ca2.includes("kling-v3-turbo-pro")) {
    return "turbo-pro";
  }
  return normalizeRunningHubKlingV3Model(_0x34cadc.rh_kling_v3_model || _0x3cdb6d?.generationParams?.resolution || _0x3cdb6d?.resolution);
}
function collectRunningHubKlingV3FrameImages({
  inputImages = [],
  finalUrlsBySlot = {}
} = {}) {
  const _0x50a197 = [];
  const inputUrlsBySlot = normalizeInputUrlsBySlot(finalUrlsBySlot);
  appendUniqueUrl(_0x50a197, inputUrlsBySlot.firstFrame);
  appendUniqueUrl(_0x50a197, inputUrlsBySlot.lastFrame);
  normalizeInputList(inputImages).forEach(_0x163c3c => appendUniqueUrl(_0x50a197, _0x163c3c));
  return _0x50a197;
}
function getRunningHubKlingV3RawMediaCount(_0xbaf282 = {}, _0x240d9c = [], _0x2213af = "") {
  const _0x1e5606 = _0x2213af === "audio" ? "audioUrl" : _0x2213af + "Url";
  const _0x258832 = _0x2213af + "s";
  const _0x535209 = _0x2213af + "Urls";
  return Math.max(normalizeInputList(_0x240d9c).length, normalizeInputList(_0xbaf282?.[_0x258832]).length, normalizeInputList(_0xbaf282?.[_0x535209]).length, String(_0xbaf282?.[_0x1e5606] || "").trim() ? 1 : 0);
}
function resolveRunningHubKlingV3Route({
  inputImages = [],
  payload = {},
  finalUrlsBySlot = {},
  currentBody = {},
  modelToken = "",
  executionManifest = {},
  modelManifest = {}
} = {}) {
  const runningHubKlingV3Model = getRunningHubKlingV3Model(payload, currentBody, modelToken, executionManifest, modelManifest);
  const _0x10dd9c = collectRunningHubKlingV3FrameImages({
    inputImages: inputImages,
    finalUrlsBySlot: finalUrlsBySlot
  }).length;
  return {
    model: runningHubKlingV3Model,
    route: _0x10dd9c > 0 ? "image" : "text"
  };
}
export function runninghubKlingV3Video({
  currentBody: _0x5db79a,
  inputImages = [],
  inputVideos = [],
  inputAudios = [],
  payload = {},
  finalUrlsBySlot = {},
  modelToken = "",
  executionManifest = {},
  modelManifest = {}
}) {
  const _0xe420e6 = {
    ..._0x5db79a
  };
  const runningHubKlingV3Model = getRunningHubKlingV3Model(payload, _0xe420e6, modelToken, executionManifest, modelManifest);
  const _0x27ccb4 = String(_0xe420e6.prompt || payload?.prompt || "").trim();
  if (!_0x27ccb4) {
    throw new Error("RunningHub Kling V3.0 prompt is required");
  }
  const runningHubKlingV3RawMediaCount = getRunningHubKlingV3RawMediaCount(payload, inputVideos, "video");
  if (runningHubKlingV3RawMediaCount > 0) {
    throw new Error("RunningHub Kling V3.0 does not accept video input");
  }
  const runningHubKlingV3RawMediaCount2 = getRunningHubKlingV3RawMediaCount(payload, inputAudios, "audio");
  if (runningHubKlingV3RawMediaCount2 > 0) {
    throw new Error("RunningHub Kling V3.0 does not accept audio input");
  }
  _0xe420e6.prompt = _0x27ccb4;
  delete _0xe420e6.rh_kling_v3_model;
  delete _0xe420e6.imageUrl;
  delete _0xe420e6.firstImageUrl;
  delete _0xe420e6.lastImageUrl;
  delete _0xe420e6.imageUrls;
  const runningHubKlingV3FrameImages = collectRunningHubKlingV3FrameImages({
    inputImages: inputImages,
    finalUrlsBySlot: finalUrlsBySlot
  });
  if (runningHubKlingV3FrameImages.length > 2) {
    throw new Error("RunningHub Kling V3.0 supports at most 2 image inputs");
  }
  if (runningHubKlingV3FrameImages.length > 0) {
    delete _0xe420e6.aspectRatio;
    if (runningHubKlingV3Model === "4k") {
      if (runningHubKlingV3FrameImages.length > 1) {
        throw new Error("RunningHub Kling V3.0 4K image-to-video supports only one imageUrl");
      }
      _0xe420e6.imageUrl = runningHubKlingV3FrameImages[0];
      return _0xe420e6;
    }
    _0xe420e6.firstImageUrl = runningHubKlingV3FrameImages[0];
    if (runningHubKlingV3FrameImages[1]) {
      _0xe420e6.lastImageUrl = runningHubKlingV3FrameImages[1];
    }
  }
  return _0xe420e6;
}
export function runninghubKlingV3VideoEndpoint({
  inputImages = [],
  payload = {},
  finalUrlsBySlot = {},
  modelToken = "",
  executionManifest = {},
  modelManifest = {}
}) {
  const {
    model: model,
    route: route
  } = resolveRunningHubKlingV3Route({
    inputImages: inputImages,
    payload: payload,
    finalUrlsBySlot: finalUrlsBySlot,
    currentBody: {
      model: modelToken
    },
    modelToken: modelToken,
    executionManifest: executionManifest,
    modelManifest: modelManifest
  });
  return RUNNINGHUB_KLING_V3_ENDPOINTS[model]?.[route] || RUNNINGHUB_KLING_V3_ENDPOINTS.std.text;
}
const RUNNINGHUB_KLING_O3_ENDPOINTS = Object.freeze({
  std: Object.freeze({
    text: "https://www.runninghub.cn/openapi/v2/kling-video-o3-std/text-to-video",
    image: "https://www.runninghub.cn/openapi/v2/kling-video-o3-std/image-to-video",
    reference: "https://www.runninghub.cn/openapi/v2/kling-video-o3-std/reference-to-video",
    edit: "https://www.runninghub.cn/openapi/v2/kling-video-o3-std/video-edit"
  }),
  pro: Object.freeze({
    text: "https://www.runninghub.cn/openapi/v2/kling-video-o3-pro/text-to-video",
    image: "https://www.runninghub.cn/openapi/v2/kling-video-o3-pro/image-to-video",
    reference: "https://www.runninghub.cn/openapi/v2/kling-video-o3-pro/reference-to-video",
    edit: "https://www.runninghub.cn/openapi/v2/kling-video-o3-pro/video-edit"
  }),
  "4k": Object.freeze({
    text: "https://www.runninghub.cn/openapi/v2/kling-video-o3-4k/text-to-video",
    image: "https://www.runninghub.cn/openapi/v2/kling-video-o3-4k/image-to-video",
    reference: "https://www.runninghub.cn/openapi/v2/kling-video-o3-4k/reference-to-video"
  })
});
function normalizeRunningHubKlingO3GenerationMode(_0xe49cae) {
  const _0x5cc045 = String(_0xe49cae || "").trim().toLowerCase();
  if (_0x5cc045 === "reference" || _0x5cc045 === "edit") {
    return _0x5cc045;
  }
  return "frame";
}
function normalizeRunningHubKlingO3Model(_0x10d62f) {
  const _0x5c9c00 = String(_0x10d62f || "").trim().toLowerCase();
  if (_0x5c9c00 === "4k") {
    return "4k";
  }
  if (_0x5c9c00 === "pro") {
    return "pro";
  }
  return "std";
}
function getRunningHubKlingO3GenerationMode(_0xfe90b9 = {}, _0x46cb12 = {}) {
  return normalizeRunningHubKlingO3GenerationMode(_0x46cb12.kling_v3_omni_mode || _0xfe90b9?.generationParams?.kling_v3_omni_mode || _0xfe90b9?.kling_v3_omni_mode);
}
function getRunningHubKlingO3Model(_0x592507 = {}, _0x34cc46 = {}) {
  return normalizeRunningHubKlingO3Model(_0x34cc46.rh_kling_o3_model || _0x592507?.generationParams?.resolution || _0x592507?.resolution);
}
function collectRunningHubKlingO3SlotImages({
  inputImages = [],
  finalUrlsBySlot = {},
  slotIds = []
} = {}) {
  const _0x5330eb = [];
  const inputUrlsBySlot = normalizeInputUrlsBySlot(finalUrlsBySlot);
  const set = new Set(normalizeInputList(Object.values(inputUrlsBySlot)));
  slotIds.forEach(_0xef37cc => appendUniqueUrl(_0x5330eb, inputUrlsBySlot[_0xef37cc]));
  normalizeInputList(inputImages).forEach(_0xa486c1 => {
    if (!set.has(_0xa486c1)) {
      appendUniqueUrl(_0x5330eb, _0xa486c1);
    }
  });
  return _0x5330eb;
}
function collectRunningHubKlingO3FrameImages(_0x2a78ce = {}) {
  return collectRunningHubKlingO3SlotImages({
    ..._0x2a78ce,
    slotIds: ["firstFrame", "lastFrame"]
  });
}
function collectRunningHubKlingO3ReferenceImages(_0x17938a = {}) {
  return collectRunningHubKlingO3SlotImages({
    ..._0x17938a,
    slotIds: ["referenceImage"]
  });
}
function collectRunningHubKlingO3EditImages(_0x15e786 = {}) {
  return collectRunningHubKlingO3SlotImages({
    ..._0x15e786,
    slotIds: ["editRefImage"]
  });
}
function resolveRunningHubKlingO3Route({
  inputImages = [],
  payload = {},
  finalUrlsBySlot = {},
  currentBody = {}
} = {}) {
  const runningHubKlingO3Model = getRunningHubKlingO3Model(payload, currentBody);
  const runningHubKlingO3GenerationMode = getRunningHubKlingO3GenerationMode(payload, currentBody);
  if (runningHubKlingO3GenerationMode === "reference") {
    return {
      model: runningHubKlingO3Model,
      route: "reference"
    };
  }
  if (runningHubKlingO3GenerationMode === "edit") {
    return {
      model: runningHubKlingO3Model,
      route: "edit"
    };
  }
  const _0x33da49 = collectRunningHubKlingO3FrameImages({
    inputImages: inputImages,
    finalUrlsBySlot: finalUrlsBySlot
  }).length;
  return {
    model: runningHubKlingO3Model,
    route: _0x33da49 > 0 ? "image" : "text"
  };
}
export function runninghubKlingO3Video({
  currentBody: _0x264334,
  inputImages = [],
  inputVideos = [],
  inputAudios = [],
  payload = {},
  finalUrlsBySlot = {}
}) {
  const _0x323ccb = {
    ..._0x264334
  };
  const runningHubKlingO3Model = getRunningHubKlingO3Model(payload, _0x323ccb);
  const runningHubKlingO3GenerationMode = getRunningHubKlingO3GenerationMode(payload, _0x323ccb);
  const _0x34cae1 = String(_0x323ccb.prompt || payload?.prompt || "").trim();
  if (!_0x34cae1) {
    throw new Error("RunningHub Kling O3 prompt is required");
  }
  const runningHubKlingV3RawMediaCount = getRunningHubKlingV3RawMediaCount(payload, inputAudios, "audio");
  if (runningHubKlingV3RawMediaCount > 0) {
    throw new Error("RunningHub Kling O3 does not accept direct audio input");
  }
  const inputList = normalizeInputList(inputVideos);
  const runningHubKlingV3RawMediaCount2 = getRunningHubKlingV3RawMediaCount(payload, inputVideos, "video");
  const klingKeepOriginalSound = normalizeKlingKeepOriginalSound(_0x323ccb.keepOriginalSound ?? _0x323ccb.keep_original_sound ?? payload?.generationParams?.keepOriginalSound ?? payload?.generationParams?.keep_original_sound ?? payload?.keepOriginalSound ?? payload?.keep_original_sound);
  _0x323ccb.prompt = _0x34cae1;
  delete _0x323ccb.kling_v3_omni_mode;
  delete _0x323ccb.rh_kling_o3_model;
  delete _0x323ccb.keep_original_sound;
  delete _0x323ccb.keepOriginalSound;
  delete _0x323ccb.firstImageUrl;
  delete _0x323ccb.lastImageUrl;
  delete _0x323ccb.imageUrl;
  delete _0x323ccb.imageUrls;
  delete _0x323ccb.videoUrl;
  if (runningHubKlingO3GenerationMode === "edit") {
    if (runningHubKlingO3Model === "4k") {
      throw new Error("RunningHub Kling O3 4K does not support video edit");
    }
    if (runningHubKlingV3RawMediaCount2 < 1 || !inputList[0]) {
      throw new Error("RunningHub Kling O3 edit mode requires 1 video input");
    }
    if (runningHubKlingV3RawMediaCount2 > 1) {
      throw new Error("RunningHub Kling O3 edit mode supports at most 1 video input");
    }
    const runningHubKlingO3EditImages = collectRunningHubKlingO3EditImages({
      inputImages: inputImages,
      finalUrlsBySlot: finalUrlsBySlot
    });
    if (runningHubKlingO3EditImages.length > 7) {
      throw new Error("RunningHub Kling O3 edit mode supports at most 7 image inputs");
    }
    _0x323ccb.videoUrl = inputList[0];
    if (runningHubKlingO3EditImages.length > 0) {
      _0x323ccb.imageUrls = runningHubKlingO3EditImages;
    }
    _0x323ccb.keepOriginalSound = klingKeepOriginalSound;
    delete _0x323ccb.aspectRatio;
    delete _0x323ccb.duration;
    delete _0x323ccb.sound;
    delete _0x323ccb.multiShot;
    delete _0x323ccb.shotType;
    return _0x323ccb;
  }
  if (runningHubKlingO3GenerationMode === "reference") {
    const runningHubKlingO3ReferenceImages = collectRunningHubKlingO3ReferenceImages({
      inputImages: inputImages,
      finalUrlsBySlot: finalUrlsBySlot
    });
    if (runningHubKlingO3ReferenceImages.length < 1) {
      throw new Error("RunningHub Kling O3 reference mode requires at least 1 image input");
    }
    if (runningHubKlingV3RawMediaCount2 > 1) {
      throw new Error("RunningHub Kling O3 reference mode supports at most 1 video input");
    }
    if (inputList[0] && runningHubKlingO3ReferenceImages.length > 4) {
      throw new Error("RunningHub Kling O3 reference mode supports at most 4 image inputs with video input");
    }
    if (runningHubKlingO3ReferenceImages.length > 7) {
      throw new Error("RunningHub Kling O3 reference mode supports at most 7 image inputs");
    }
    _0x323ccb.imageUrls = runningHubKlingO3ReferenceImages;
    if (inputList[0]) {
      _0x323ccb.videoUrl = inputList[0];
    }
    _0x323ccb.keepOriginalSound = klingKeepOriginalSound;
    if (runningHubKlingO3Model !== "4k") {
      delete _0x323ccb.shotType;
    }
    return _0x323ccb;
  }
  if (runningHubKlingV3RawMediaCount2 > 0) {
    throw new Error("RunningHub Kling O3 frame mode does not accept video input; use reference or edit mode");
  }
  const runningHubKlingO3FrameImages = collectRunningHubKlingO3FrameImages({
    inputImages: inputImages,
    finalUrlsBySlot: finalUrlsBySlot
  });
  if (runningHubKlingO3FrameImages.length > 2) {
    throw new Error("RunningHub Kling O3 frame mode supports at most 2 image inputs");
  }
  if (runningHubKlingO3Model === "4k" && runningHubKlingO3FrameImages.length > 1) {
    throw new Error("RunningHub Kling O3 4K image-to-video supports only one firstImageUrl");
  }
  if (runningHubKlingO3FrameImages.length > 0) {
    delete _0x323ccb.aspectRatio;
    _0x323ccb.firstImageUrl = runningHubKlingO3FrameImages[0];
    if (runningHubKlingO3FrameImages[1]) {
      _0x323ccb.lastImageUrl = runningHubKlingO3FrameImages[1];
    }
  }
  return _0x323ccb;
}
export function runninghubKlingO3VideoEndpoint({
  inputImages = [],
  payload = {},
  finalUrlsBySlot = {}
}) {
  const {
    model: model,
    route: route
  } = resolveRunningHubKlingO3Route({
    inputImages: inputImages,
    payload: payload,
    finalUrlsBySlot: finalUrlsBySlot
  });
  return RUNNINGHUB_KLING_O3_ENDPOINTS[model]?.[route] || RUNNINGHUB_KLING_O3_ENDPOINTS.std.text;
}
const RUNNINGHUB_HAILUO_23_ENDPOINTS = Object.freeze({
  t2vStandard: "https://www.runninghub.cn/openapi/v2/minimax/hailuo-2.3/t2v-standard",
  t2vPro: "https://www.runninghub.cn/openapi/v2/minimax/hailuo-2.3/t2v-pro",
  i2vStandard: "https://www.runninghub.cn/openapi/v2/minimax/hailuo-2.3/i2v-standard",
  i2vPro: "https://www.runninghub.cn/openapi/v2/minimax/hailuo-2.3/image-to-video-pro",
  i2vFast: "https://www.runninghub.cn/openapi/v2/minimax/hailuo-2.3-fast/image-to-video",
  i2vFastPro: "https://www.runninghub.cn/openapi/v2/minimax/hailuo-2.3-fast-pro/image-to-video"
});
function normalizeRunningHubHailuo23Quality(_0x4d9b94) {
  const _0x136efa = String(_0x4d9b94 || "").trim().toLowerCase();
  if (_0x136efa === "pro") {
    return "pro";
  }
  if (_0x136efa === "fast") {
    return "fast";
  }
  if (_0x136efa === "fastpro" || _0x136efa === "fast-pro" || _0x136efa === "fast_pro") {
    return "fastPro";
  }
  return "standard";
}
function normalizeRunningHubHailuo23Duration(_0x3b4c54) {
  const _0x1f2911 = Number(_0x3b4c54);
  if (Number.isFinite(_0x1f2911) && Math.trunc(_0x1f2911) === 10) {
    return "10";
  } else {
    return "6";
  }
}
function getRunningHubHailuo23Quality(_0x481153 = {}, _0x272a35 = {}) {
  return normalizeRunningHubHailuo23Quality(_0x272a35.rh_hailuo_23_quality || _0x481153?.generationParams?.rh_hailuo_23_quality || _0x481153?.rh_hailuo_23_quality);
}
function collectRunningHubHailuo23FrameImages({
  inputImages = [],
  finalUrlsBySlot = {}
} = {}) {
  const _0x474c43 = [];
  const inputUrlsBySlot = normalizeInputUrlsBySlot(finalUrlsBySlot);
  appendUniqueUrl(_0x474c43, inputUrlsBySlot.firstFrame);
  normalizeInputList(inputImages).forEach(_0x5c091e => appendUniqueUrl(_0x474c43, _0x5c091e));
  return _0x474c43;
}
function getRunningHubHailuo23RawVideoCount(_0x457602 = {}, _0x157644 = []) {
  return Math.max(normalizeInputList(_0x157644).length, normalizeInputList(_0x457602?.videos).length, normalizeInputList(_0x457602?.videoUrls).length, String(_0x457602?.videoUrl || "").trim() ? 1 : 0);
}
function resolveRunningHubHailuo23Route({
  inputImages = [],
  payload = {},
  finalUrlsBySlot = {},
  currentBody = {}
} = {}) {
  const runningHubHailuo23Quality = getRunningHubHailuo23Quality(payload, currentBody);
  const _0x1827e4 = collectRunningHubHailuo23FrameImages({
    inputImages: inputImages,
    finalUrlsBySlot: finalUrlsBySlot
  }).length;
  if (runningHubHailuo23Quality === "fast") {
    return "i2vFast";
  }
  if (runningHubHailuo23Quality === "fastPro") {
    return "i2vFastPro";
  }
  if (runningHubHailuo23Quality === "pro") {
    if (_0x1827e4 > 0) {
      return "i2vPro";
    } else {
      return "t2vPro";
    }
  }
  if (_0x1827e4 > 0) {
    return "i2vStandard";
  } else {
    return "t2vStandard";
  }
}
export function runninghubHailuo23Video({
  currentBody: _0x17ef36,
  inputImages = [],
  inputVideos = [],
  payload = {},
  finalUrlsBySlot = {}
}) {
  const _0xbe8b82 = {
    ..._0x17ef36
  };
  const _0x4989f6 = String(_0xbe8b82.prompt || payload?.prompt || "").trim();
  if (!_0x4989f6) {
    throw new Error("RunningHub Hailuo 2.3 prompt is required");
  }
  const runningHubHailuo23Quality = getRunningHubHailuo23Quality(payload, _0xbe8b82);
  const runningHubHailuo23FrameImages = collectRunningHubHailuo23FrameImages({
    inputImages: inputImages,
    finalUrlsBySlot: finalUrlsBySlot
  });
  const runningHubHailuo23RawVideoCount = getRunningHubHailuo23RawVideoCount(payload, inputVideos);
  if (runningHubHailuo23RawVideoCount > 0) {
    throw new Error("RunningHub Hailuo 2.3 does not accept video input");
  }
  if (runningHubHailuo23FrameImages.length > 1) {
    throw new Error("RunningHub Hailuo 2.3 supports only imageUrl input");
  }
  _0xbe8b82.prompt = _0x4989f6;
  _0xbe8b82.duration = normalizeRunningHubHailuo23Duration(_0xbe8b82.duration);
  delete _0xbe8b82.rh_hailuo_23_quality;
  delete _0xbe8b82.firstImageUrl;
  delete _0xbe8b82.lastImageUrl;
  delete _0xbe8b82.imageUrl;
  delete _0xbe8b82.imageUrls;
  delete _0xbe8b82.videoUrl;
  if (runningHubHailuo23Quality === "fast" || runningHubHailuo23Quality === "fastPro") {
    if (!runningHubHailuo23FrameImages[0]) {
      throw new Error("RunningHub Hailuo 2.3 Fast requires imageUrl input");
    }
    _0xbe8b82.imageUrl = runningHubHailuo23FrameImages[0];
    if (runningHubHailuo23Quality === "fastPro") {
      _0xbe8b82.duration = "6";
    }
    return _0xbe8b82;
  }
  if (runningHubHailuo23Quality === "pro") {
    delete _0xbe8b82.duration;
  }
  if (runningHubHailuo23FrameImages[0]) {
    _0xbe8b82.imageUrl = runningHubHailuo23FrameImages[0];
  }
  return _0xbe8b82;
}
export function runninghubHailuo23VideoEndpoint({
  inputImages = [],
  payload = {},
  finalUrlsBySlot = {}
}) {
  const runningHubHailuo23Route = resolveRunningHubHailuo23Route({
    inputImages: inputImages,
    payload: payload,
    finalUrlsBySlot: finalUrlsBySlot
  });
  return RUNNINGHUB_HAILUO_23_ENDPOINTS[runningHubHailuo23Route] || RUNNINGHUB_HAILUO_23_ENDPOINTS.t2vStandard;
}
const RUNNINGHUB_VEO3_ENDPOINTS = Object.freeze({
  lowCost: Object.freeze({
    text: Object.freeze({
      fast: "https://www.runninghub.cn/openapi/v2/rhart-video-v3.1-fast/text-to-video",
      pro: "https://www.runninghub.cn/openapi/v2/rhart-video-v3.1-pro/text-to-video"
    }),
    image: Object.freeze({
      fast: "https://www.runninghub.cn/openapi/v2/rhart-video-v3.1-fast/image-to-video"
    }),
    frames: Object.freeze({
      fast: "https://www.runninghub.cn/openapi/v2/rhart-video-v3.1-fast/start-end-to-video",
      pro: "https://www.runninghub.cn/openapi/v2/rhart-video-v3.1-pro/start-end-to-video"
    })
  }),
  official: Object.freeze({
    text: Object.freeze({
      fast: "https://www.runninghub.cn/openapi/v2/rhart-video-v3.1-fast-official/text-to-video",
      pro: "https://www.runninghub.cn/openapi/v2/rhart-video-v3.1-pro-official/text-to-video",
      lite: "https://www.runninghub.cn/openapi/v2/rhart-video-v3.1-lite-official/text-to-video"
    }),
    image: Object.freeze({
      fast: "https://www.runninghub.cn/openapi/v2/rhart-video-v3.1-fast-official/image-to-video",
      pro: "https://www.runninghub.cn/openapi/v2/rhart-video-v3.1-pro-official/image-to-video",
      lite: "https://www.runninghub.cn/openapi/v2/rhart-video-v3.1-lite-official/image-to-video"
    }),
    frames: Object.freeze({
      lite: "https://www.runninghub.cn/openapi/v2/rhart-video-v3.1-lite-official/start-end-to-video"
    }),
    reference: Object.freeze({
      fast: "https://www.runninghub.cn/openapi/v2/rhart-video-v3.1-fast-official/reference-to-video",
      pro: "https://www.runninghub.cn/openapi/v2/rhart-video-v3.1-pro-official/reference-to-video"
    }),
    extend: Object.freeze({
      fast: "https://www.runninghub.cn/openapi/v2/rhart-video-v3.1-fast-official/video-extend",
      pro: "https://www.runninghub.cn/openapi/v2/rhart-video-v3.1-pro-official/video-extend"
    })
  })
});
function normalizeRunningHubVeo3Channel(_0x3d32a3) {
  const _0x4eff97 = String(_0x3d32a3 || "").trim().toLowerCase();
  if (_0x4eff97 === "official" || _0x4eff97 === "stable" || _0x4eff97 === "officialstable") {
    return "official";
  }
  return "lowCost";
}
function normalizeRunningHubVeo3Mode(_0x26c2a4, {
  channel = "lowCost"
} = {}) {
  const _0x32d084 = String(_0x26c2a4 || "").trim().toLowerCase();
  if (_0x32d084 === "quality" || _0x32d084 === "pro") {
    return "pro";
  }
  if (_0x32d084 === "lite" && channel === "official") {
    return "lite";
  }
  return "fast";
}
function getRunningHubVeo3Channel(_0x18340e = {}, _0x4a493c = {}) {
  return normalizeRunningHubVeo3Channel(_0x4a493c.rh_veo3_channel || _0x18340e?.generationParams?.rh_veo3_channel || _0x18340e?.rh_veo3_channel);
}
function getRunningHubVeo3Mode(_0x33f192 = {}, _0x560877 = {}) {
  const runningHubVeo3Channel = getRunningHubVeo3Channel(_0x33f192, _0x560877);
  return normalizeRunningHubVeo3Mode(_0x560877.mode || _0x33f192?.generationParams?.mode || _0x33f192?.mode, {
    channel: runningHubVeo3Channel
  });
}
function getRunningHubVeo3GenerationType(_0x1d94bb = {}, _0x2540c6 = {}) {
  const _0x208f2b = String(_0x2540c6.generation_type || _0x1d94bb?.generationParams?.generation_type || _0x1d94bb?.generation_type || "frame").trim().toLowerCase();
  if (_0x208f2b === "reference" || _0x208f2b === "extend") {
    return _0x208f2b;
  }
  return "frame";
}
function collectRunningHubVeo3FrameImages({
  inputImages = [],
  finalUrlsBySlot = {}
} = {}) {
  const _0x2a15c8 = [];
  const inputUrlsBySlot = normalizeInputUrlsBySlot(finalUrlsBySlot);
  appendUniqueUrl(_0x2a15c8, inputUrlsBySlot.firstFrame);
  appendUniqueUrl(_0x2a15c8, inputUrlsBySlot.lastFrame);
  normalizeInputList(inputImages).forEach(_0x264c06 => appendUniqueUrl(_0x2a15c8, _0x264c06));
  return _0x2a15c8;
}
function collectRunningHubVeo3ReferenceImages({
  inputImages = [],
  finalUrlsBySlot = {}
} = {}) {
  const _0x1b5fd2 = [];
  const inputUrlsBySlot = normalizeInputUrlsBySlot(finalUrlsBySlot);
  appendUniqueUrl(_0x1b5fd2, inputUrlsBySlot.referenceImage);
  normalizeInputList(inputImages).forEach(_0x858ed5 => appendUniqueUrl(_0x1b5fd2, _0x858ed5));
  return _0x1b5fd2;
}
function getRunningHubVeo3RawVideoCount(_0x4b2fe7 = {}, _0x2dd219 = []) {
  return Math.max(normalizeInputList(_0x2dd219).length, normalizeInputList(_0x4b2fe7?.videos).length, normalizeInputList(_0x4b2fe7?.videoUrls).length, String(_0x4b2fe7?.videoUrl || "").trim() ? 1 : 0);
}
function resolveRunningHubVeo3Route({
  inputImages = [],
  inputVideos = [],
  payload = {},
  finalUrlsBySlot = {},
  currentBody = {}
} = {}) {
  const runningHubVeo3Channel = getRunningHubVeo3Channel(payload, currentBody);
  const runningHubVeo3Mode = getRunningHubVeo3Mode(payload, currentBody);
  const runningHubVeo3GenerationType = getRunningHubVeo3GenerationType(payload, currentBody);
  if (runningHubVeo3GenerationType === "extend" || normalizeInputList(inputVideos).length > 0) {
    return Object.freeze({
      channel: runningHubVeo3Channel,
      mode: runningHubVeo3Mode,
      route: "extend"
    });
  }
  if (runningHubVeo3GenerationType === "reference") {
    return Object.freeze({
      channel: runningHubVeo3Channel,
      mode: runningHubVeo3Mode,
      route: "reference"
    });
  }
  const runningHubVeo3FrameImages = collectRunningHubVeo3FrameImages({
    inputImages: inputImages,
    finalUrlsBySlot: finalUrlsBySlot
  });
  if (runningHubVeo3FrameImages.length >= 2) {
    return Object.freeze({
      channel: runningHubVeo3Channel,
      mode: runningHubVeo3Mode,
      route: "frames"
    });
  }
  if (runningHubVeo3FrameImages.length === 1) {
    return Object.freeze({
      channel: runningHubVeo3Channel,
      mode: runningHubVeo3Mode,
      route: runningHubVeo3Channel === "lowCost" && runningHubVeo3Mode === "pro" ? "frames" : "image"
    });
  }
  return Object.freeze({
    channel: runningHubVeo3Channel,
    mode: runningHubVeo3Mode,
    route: "text"
  });
}
function normalizeRunningHubVeo3BodyResolution(_0x4fe155, {
  channel: _0x5a3c8b,
  mode: _0x3f97ff
}) {
  const _0x4a7529 = String(_0x4fe155 || "720p").trim().toLowerCase();
  if (_0x5a3c8b === "lowCost") {
    return "720p";
  }
  if (_0x3f97ff === "lite" && _0x4a7529 === "4k") {
    return "1080p";
  }
  if (_0x4a7529 === "4k" || _0x4a7529 === "1080p") {
    return _0x4a7529;
  }
  return "720p";
}
function normalizeRunningHubVeo3BodyDuration(_0x14e220, {
  channel: _0x20551c,
  mode: _0x500d86
}) {
  if (_0x20551c === "lowCost") {
    return "8";
  }
  const _0x8d1769 = Math.trunc(Number(_0x14e220));
  if (_0x500d86 === "lite") {
    if (_0x8d1769 === 8) {
      return "8";
    } else {
      return "6";
    }
  }
  if ([4, 6, 8].includes(_0x8d1769)) {
    return String(_0x8d1769);
  } else {
    return "8";
  }
}
function removeRunningHubVeo3TransientFields(_0x11253b) {
  delete _0x11253b.rh_veo3_channel;
  delete _0x11253b.mode;
  delete _0x11253b.generation_type;
  delete _0x11253b.imageUrl;
  delete _0x11253b.imageUrls;
  delete _0x11253b.firstFrameUrl;
  delete _0x11253b.lastFrameUrl;
  delete _0x11253b.firstImageUrl;
  delete _0x11253b.lastImageUrl;
  delete _0x11253b.videoUrl;
  delete _0x11253b.video;
}
export function runninghubVeo3Video({
  currentBody: _0x2129d1,
  inputImages = [],
  inputVideos = [],
  payload = {},
  finalUrlsBySlot = {}
}) {
  const _0x24571f = {
    ..._0x2129d1
  };
  const runningHubVeo3Route = resolveRunningHubVeo3Route({
    inputImages: inputImages,
    inputVideos: inputVideos,
    payload: payload,
    finalUrlsBySlot: finalUrlsBySlot,
    currentBody: _0x24571f
  });
  const {
    channel: channel,
    mode: mode,
    route: route
  } = runningHubVeo3Route;
  const runningHubVeo3GenerationType = getRunningHubVeo3GenerationType(payload, _0x24571f);
  const runningHubVeo3RawVideoCount = getRunningHubVeo3RawVideoCount(payload, inputVideos);
  if (runningHubVeo3RawVideoCount > 0 && route !== "extend") {
    throw new Error("RunningHub Veo3 does not accept video input");
  }
  const _0x2162ed = String(_0x24571f.prompt || payload?.prompt || "").trim();
  if (route !== "extend") {
    if (!_0x2162ed) {
      throw new Error("RunningHub Veo3 prompt is required");
    }
    _0x24571f.prompt = _0x2162ed;
  }
  _0x24571f.resolution = normalizeRunningHubVeo3BodyResolution(_0x24571f.resolution, {
    channel: channel,
    mode: mode
  });
  _0x24571f.duration = normalizeRunningHubVeo3BodyDuration(_0x24571f.duration, {
    channel: channel,
    mode: mode
  });
  removeRunningHubVeo3TransientFields(_0x24571f);
  if (route === "extend") {
    if (channel !== "official" || mode === "lite") {
      throw new Error("RunningHub Veo3 video extend only supports official Fast or Pro");
    }
    const inputList = normalizeInputList(inputVideos);
    if (runningHubVeo3RawVideoCount < 1 || !inputList[0]) {
      throw new Error("RunningHub Veo3 video extend requires 1 video input");
    }
    if (runningHubVeo3RawVideoCount > 1) {
      throw new Error("RunningHub Veo3 video extend supports at most 1 video input");
    }
    const _0xd25d61 = [];
    collectRunningHubVeo3FrameImages({
      inputImages: inputImages,
      finalUrlsBySlot: finalUrlsBySlot
    }).forEach(_0x14a89a => appendUniqueUrl(_0xd25d61, _0x14a89a));
    collectRunningHubVeo3ReferenceImages({
      inputImages: inputImages,
      finalUrlsBySlot: finalUrlsBySlot
    }).forEach(_0x2562bf => appendUniqueUrl(_0xd25d61, _0x2562bf));
    if (_0xd25d61.length > 0) {
      throw new Error("RunningHub Veo3 video extend does not accept image input");
    }
    _0x24571f.video = inputList[0];
    delete _0x24571f.prompt;
    delete _0x24571f.duration;
    delete _0x24571f.aspectRatio;
    delete _0x24571f.generateAudio;
    return _0x24571f;
  }
  if (runningHubVeo3GenerationType === "reference") {
    if (channel !== "official" || mode === "lite") {
      throw new Error("RunningHub Veo3 reference mode only supports official Fast or Pro");
    }
    const runningHubVeo3ReferenceImages = collectRunningHubVeo3ReferenceImages({
      inputImages: inputImages,
      finalUrlsBySlot: finalUrlsBySlot
    });
    if (runningHubVeo3ReferenceImages.length < 1) {
      throw new Error("RunningHub Veo3 reference mode requires 1-3 image inputs");
    }
    if (runningHubVeo3ReferenceImages.length > 3) {
      throw new Error("RunningHub Veo3 reference mode supports at most 3 image inputs");
    }
    _0x24571f.imageUrls = runningHubVeo3ReferenceImages;
    delete _0x24571f.duration;
    if (mode === "pro") {
      delete _0x24571f.aspectRatio;
    }
    return _0x24571f;
  }
  const runningHubVeo3FrameImages = collectRunningHubVeo3FrameImages({
    inputImages: inputImages,
    finalUrlsBySlot: finalUrlsBySlot
  });
  if (runningHubVeo3FrameImages.length > 2) {
    throw new Error("RunningHub Veo3 frame mode supports at most 2 image inputs");
  }
  if (runningHubVeo3FrameImages.length >= 2 && channel === "official" && mode !== "lite") {
    throw new Error("RunningHub Veo3 official Fast/Pro start-end endpoint is not published; use official Lite or low-cost channel");
  }
  if (runningHubVeo3FrameImages.length === 1) {
    if (channel === "official") {
      _0x24571f.imageUrl = runningHubVeo3FrameImages[0];
    } else if (mode === "pro") {
      _0x24571f.firstFrameUrl = runningHubVeo3FrameImages[0];
    } else {
      _0x24571f.imageUrls = [runningHubVeo3FrameImages[0]];
    }
  } else if (runningHubVeo3FrameImages.length === 2) {
    if (channel === "official") {
      _0x24571f.firstImageUrl = runningHubVeo3FrameImages[0];
      _0x24571f.lastImageUrl = runningHubVeo3FrameImages[1];
      delete _0x24571f.duration;
    } else {
      _0x24571f.firstFrameUrl = runningHubVeo3FrameImages[0];
      _0x24571f.lastFrameUrl = runningHubVeo3FrameImages[1];
    }
  }
  if (channel === "lowCost" || mode === "lite") {
    delete _0x24571f.generateAudio;
  }
  return _0x24571f;
}
export function runninghubVeo3VideoEndpoint({
  inputImages = [],
  inputVideos = [],
  payload = {},
  finalUrlsBySlot = {}
}) {
  const {
    channel: channel,
    mode: mode,
    route: route
  } = resolveRunningHubVeo3Route({
    inputImages: inputImages,
    inputVideos: inputVideos,
    payload: payload,
    finalUrlsBySlot: finalUrlsBySlot
  });
  return RUNNINGHUB_VEO3_ENDPOINTS[channel]?.[route]?.[mode] || RUNNINGHUB_VEO3_ENDPOINTS.lowCost.text.fast;
}
const RUNNINGHUB_WAN27_ENDPOINTS = Object.freeze({
  text: "https://www.runninghub.cn/openapi/v2/alibaba/wan-2.7/text-to-video",
  image: "https://www.runninghub.cn/openapi/v2/alibaba/wan-2.7/image-to-video",
  video: "https://www.runninghub.cn/openapi/v2/alibaba/wan-2.7/video-extend",
  reference: "https://www.runninghub.cn/openapi/v2/alibaba/wan-2.7/reference-to-video",
  edit: "https://www.runninghub.cn/openapi/v2/alibaba/wan-2.7/video-edit"
});
function normalizeRunningHubWan27Mode(_0x44414a) {
  const _0x321d88 = String(_0x44414a || "").trim().toLowerCase();
  if (_0x321d88 === "video" || _0x321d88 === "reference" || _0x321d88 === "edit") {
    return _0x321d88;
  } else {
    return "image";
  }
}
function getRunningHubWan27Mode(_0x1439a7 = {}, _0x2cb313 = {}) {
  return normalizeRunningHubWan27Mode(_0x2cb313.wan27_mode || _0x1439a7?.generationParams?.wan27_mode || _0x1439a7?.wan27_mode);
}
function collectRunningHubWan27Images({
  mode: _0x4dab18,
  inputImages = [],
  finalUrlsBySlot = {}
} = {}) {
  const _0x39e9d8 = [];
  const inputUrlsBySlot = normalizeInputUrlsBySlot(finalUrlsBySlot);
  if (_0x4dab18 === "image") {
    appendUniqueUrl(_0x39e9d8, inputUrlsBySlot.firstFrame);
    appendUniqueUrl(_0x39e9d8, inputUrlsBySlot.lastFrame);
  } else if (_0x4dab18 === "reference") {
    appendUniqueUrl(_0x39e9d8, inputUrlsBySlot.referenceImage);
  } else if (_0x4dab18 === "edit") {
    appendUniqueUrl(_0x39e9d8, inputUrlsBySlot.editRefImage);
  }
  normalizeInputList(inputImages).forEach(_0x19620c => appendUniqueUrl(_0x39e9d8, _0x19620c));
  return _0x39e9d8;
}
function removeRunningHubWan27TransientFields(_0x55bcf4) {
  delete _0x55bcf4.wan27_mode;
  delete _0x55bcf4.firstImageUrl;
  delete _0x55bcf4.lastImageUrl;
  delete _0x55bcf4.imageUrl;
  delete _0x55bcf4.imageUrls;
  delete _0x55bcf4.videoUrl;
  delete _0x55bcf4.videoUrls;
  if (!_0x55bcf4.aspectRatio) {
    delete _0x55bcf4.aspectRatio;
  }
}
function resolveRunningHubWan27Route({
  inputImages = [],
  inputVideos = [],
  payload = {},
  finalUrlsBySlot = {},
  currentBody = {}
} = {}) {
  const runningHubWan27Mode = getRunningHubWan27Mode(payload, currentBody);
  if (runningHubWan27Mode === "reference" || runningHubWan27Mode === "edit") {
    return runningHubWan27Mode;
  }
  const inputList = normalizeInputList(inputVideos);
  if (runningHubWan27Mode === "video" && inputList.length > 0) {
    return "video";
  }
  const runningHubWan27Images = collectRunningHubWan27Images({
    mode: runningHubWan27Mode,
    inputImages: inputImages,
    finalUrlsBySlot: finalUrlsBySlot
  });
  if (runningHubWan27Images.length > 0) {
    return "image";
  }
  return "text";
}
export function runninghubWan27Video({
  currentBody: _0x1e4caa,
  inputImages = [],
  inputVideos = [],
  inputAudios = [],
  payload = {},
  finalUrlsBySlot = {}
}) {
  const _0x5e14cd = {
    ..._0x1e4caa
  };
  const _0x45eac3 = String(_0x5e14cd.prompt || payload?.prompt || "").trim();
  if (!_0x45eac3) {
    throw new Error("RunningHub Wan2.7 prompt is required");
  }
  const runningHubWan27Mode = getRunningHubWan27Mode(payload, _0x5e14cd);
  const runningHubWan27Images = collectRunningHubWan27Images({
    mode: runningHubWan27Mode,
    inputImages: inputImages,
    finalUrlsBySlot: finalUrlsBySlot
  });
  const inputList = normalizeInputList(inputVideos);
  const _0x5ceacc = String(_0x5e14cd.audioUrl || "").trim() || normalizeInputList(inputAudios)[0] || "";
  _0x5e14cd.prompt = _0x45eac3;
  if (_0x5ceacc) {
    _0x5e14cd.audioUrl = _0x5ceacc;
  }
  removeRunningHubWan27TransientFields(_0x5e14cd);
  if (runningHubWan27Mode === "reference") {
    const _0x19a404 = runningHubWan27Images.length + inputList.length;
    if (_0x19a404 <= 0) {
      throw new Error("RunningHub Wan2.7 reference mode requires image or video input");
    }
    if (_0x19a404 > 5) {
      throw new Error("RunningHub Wan2.7 reference mode supports at most 5 inputs");
    }
    if (_0x5ceacc) {
      throw new Error("RunningHub Wan2.7 reference mode does not accept audio input");
    }
    if (runningHubWan27Images.length > 0) {
      _0x5e14cd.imageUrls = runningHubWan27Images;
    }
    if (inputList.length > 0) {
      _0x5e14cd.videoUrls = inputList;
    }
    return _0x5e14cd;
  }
  if (runningHubWan27Mode === "edit") {
    if (!inputList[0]) {
      throw new Error("RunningHub Wan2.7 video edit requires original video input");
    }
    if (inputList.length > 1) {
      throw new Error("RunningHub Wan2.7 video edit accepts only one original video");
    }
    if (runningHubWan27Images.length > 3) {
      throw new Error("RunningHub Wan2.7 video edit supports at most 3 image inputs");
    }
    if (_0x5ceacc) {
      throw new Error("RunningHub Wan2.7 video edit does not accept audio input");
    }
    _0x5e14cd.videoUrl = inputList[0];
    if (runningHubWan27Images.length > 0) {
      _0x5e14cd.imageUrls = runningHubWan27Images.slice(0, 3);
    }
    return _0x5e14cd;
  }
  if (runningHubWan27Mode === "video") {
    if (runningHubWan27Images.length > 0) {
      throw new Error("RunningHub Wan2.7 video extend does not accept image input");
    }
    if (inputList.length > 1) {
      throw new Error("RunningHub Wan2.7 video extend accepts only one video input");
    }
    if (inputList[0]) {
      _0x5e14cd.videoUrl = inputList[0];
    }
    return _0x5e14cd;
  }
  if (inputList.length > 0) {
    throw new Error("RunningHub Wan2.7 image mode does not accept video input");
  }
  if (runningHubWan27Images.length > 2) {
    throw new Error("RunningHub Wan2.7 image mode supports at most 2 image inputs");
  }
  if (runningHubWan27Images[0]) {
    delete _0x5e14cd.aspectRatio;
    _0x5e14cd.firstImageUrl = runningHubWan27Images[0];
  }
  if (runningHubWan27Images[1]) {
    _0x5e14cd.lastImageUrl = runningHubWan27Images[1];
  }
  return _0x5e14cd;
}
export function runninghubWan27VideoEndpoint({
  inputImages = [],
  inputVideos = [],
  payload = {},
  finalUrlsBySlot = {}
}) {
  const runningHubWan27Route = resolveRunningHubWan27Route({
    inputImages: inputImages,
    inputVideos: inputVideos,
    payload: payload,
    finalUrlsBySlot: finalUrlsBySlot
  });
  return RUNNINGHUB_WAN27_ENDPOINTS[runningHubWan27Route] || RUNNINGHUB_WAN27_ENDPOINTS.text;
}
