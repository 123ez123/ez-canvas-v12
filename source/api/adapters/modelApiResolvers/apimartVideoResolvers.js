import { normalizeRatioLabelText } from "../../imageRatioPolicy.js";
import { uploadModelApiMediaInputs } from "../../mediaInputUploadRouter.js";
import { applyApimartPrivateAvatarAssetsToUrls, supportsApimartPrivateAvatarAssets } from "../apimartPrivateAvatarAssetResolver.js";
import { appendUniqueUrl, isPresentValue, normalizeInputList, normalizeInputUrlsBySlot, normalizeKlingKeepOriginalSound, normalizeOptionalIntegerInRange, normalizePositiveInteger, replaceKlingO1PromptImageReferences, stripPrefix } from "./sharedResolverUtils.js";
import { resolveMinimaxH3Request } from "./minimaxH3VideoResolverShared.js";
const VEO3_MODEL_CHOICES = new Set(["fast", "quality"]);
const VEO3_IMAGE_GENERATION_TYPES = new Set(["frame", "reference"]);
const VIDU_Q3_VIDEO_MODELS = new Set(["viduq3-turbo", "viduq3-pro"]);
const VIDU_Q3_REFERENCE_MODELS = new Set(["viduq3", "viduq3-mix"]);
function normalizeApimartVeo3ModelChoice(_0x486623) {
  const _0x28afce = String(_0x486623 || "").trim().toLowerCase();
  if (VEO3_MODEL_CHOICES.has(_0x28afce)) {
    return _0x28afce;
  } else {
    return "fast";
  }
}
function getApimartVeo3ModelChoice(_0x1a694b = {}) {
  return normalizeApimartVeo3ModelChoice(_0x1a694b?.generationParams?.mode ?? _0x1a694b?.mode);
}
function normalizeApimartVeo3GenerationType(_0x461994, {
  modelChoice = "fast"
} = {}) {
  const _0x3fabf7 = String(_0x461994 || "").trim().toLowerCase();
  const _0x4cc2cf = VEO3_IMAGE_GENERATION_TYPES.has(_0x3fabf7) ? _0x3fabf7 : "frame";
  if (normalizeApimartVeo3ModelChoice(modelChoice) === "quality") {
    return "frame";
  }
  return _0x4cc2cf;
}
function getApimartVeo3GenerationType(_0x33f8a0 = {}) {
  const apimartVeo3ModelChoice = getApimartVeo3ModelChoice(_0x33f8a0);
  return normalizeApimartVeo3GenerationType(_0x33f8a0?.generationParams?.generation_type ?? _0x33f8a0?.generation_type, {
    modelChoice: apimartVeo3ModelChoice
  });
}
function validateApimartVeo3ImageCount(_0x18bdea = {}, _0x1ea6c4 = 0, {
  allowTextOnly = false
} = {}) {
  const _0xc4381e = Math.max(0, Math.trunc(Number(_0x1ea6c4) || 0));
  if (allowTextOnly && _0xc4381e === 0) {
    return Object.freeze({
      ok: true,
      message: ""
    });
  }
  const apimartVeo3GenerationType = getApimartVeo3GenerationType(_0x18bdea);
  if (apimartVeo3GenerationType === "reference") {
    return Object.freeze({
      ok: _0xc4381e <= 3,
      message: _0xc4381e <= 3 ? "" : "VEO3 参考图模式最多接入 3 张图片"
    });
  }
  return Object.freeze({
    ok: _0xc4381e <= 2,
    message: _0xc4381e <= 2 ? "" : "VEO3 首尾帧模式最多接入 2 张图片"
  });
}
export function apimartOmniFlashVideo({
  currentBody: _0x343e5e
}) {
  const _0x58d550 = {
    ..._0x343e5e
  };
  if (!String(_0x58d550.prompt || "").trim()) {
    throw new Error("Gemini Omni 1.1 Flash Ext requires a prompt");
  }
  const _0x13bdc6 = String(_0x58d550.generation_type || "frame").trim().toLowerCase();
  if (_0x13bdc6 !== "frame" && _0x13bdc6 !== "reference") {
    throw new Error("Gemini Omni 1.1 Flash Ext generation_type must be frame or reference");
  }
  _0x58d550.generation_type = _0x13bdc6;
  const inputList = normalizeInputList(_0x58d550.image_urls);
  if (_0x13bdc6 === "frame" && inputList.length > 1) {
    throw new Error("Gemini Omni 1.1 Flash Ext frame mode supports at most 1 image");
  }
  if (_0x13bdc6 === "reference" && inputList.length > 0 && inputList.length !== 1 && inputList.length !== 3) {
    throw new Error("Gemini Omni 1.1 Flash Ext reference mode supports only 1 or 3 images");
  }
  if (normalizeInputList(_0x58d550.video_urls).length > 0) {
    delete _0x58d550.duration;
  }
  return _0x58d550;
}
export function apimartVeo3Video({
  currentBody: _0x3a257c,
  inputImages = [],
  payload = {}
}) {
  const _0x1e67bb = {
    ..._0x3a257c
  };
  const inputList = normalizeInputList(inputImages);
  const apimartVeo3ModelChoice = getApimartVeo3ModelChoice(payload);
  const apimartVeo3GenerationType = getApimartVeo3GenerationType(payload);
  _0x1e67bb.duration = 8;
  delete _0x1e67bb.official_fallback;
  const _0x1cc608 = String(_0x1e67bb.resolution || "").trim().toLowerCase();
  if (_0x1e67bb.enable_gif === true && (_0x1cc608 === "1080p" || _0x1cc608 === "4k")) {
    throw new Error("APIMart VEO3 GIF output only supports 720p resolution");
  }
  const response_4db64f = validateApimartVeo3ImageCount({
    generationParams: {
      mode: apimartVeo3ModelChoice,
      generation_type: apimartVeo3GenerationType
    }
  }, inputList.length, {
    allowTextOnly: true
  });
  if (!response_4db64f.ok) {
    throw new Error(response_4db64f.message);
  }
  if (inputList.length === 0) {
    delete _0x1e67bb.generation_type;
    delete _0x1e67bb.image_urls;
    return _0x1e67bb;
  }
  _0x1e67bb.generation_type = apimartVeo3GenerationType === "reference" ? "reference" : "frame";
  _0x1e67bb.image_urls = _0x1e67bb.generation_type === "reference" ? inputList.slice(0, 3) : inputList.slice(0, 2);
  return _0x1e67bb;
}
export function apimartHappyHorseVideo({
  currentBody: _0x2e82f4,
  inputImages = [],
  inputVideos = [],
  payload = {},
  finalPrompt = "",
  finalUrlsBySlot = {},
  executionManifest = null
}) {
  const _0x35303f = {
    ..._0x2e82f4
  };
  const _0x792a80 = executionManifest?.extensions?.happyHorse && typeof executionManifest.extensions.happyHorse === "object" && !Array.isArray(executionManifest.extensions.happyHorse) ? executionManifest.extensions.happyHorse : {};
  const _0x2f2b77 = String(_0x792a80.versionLabel || "HappyHorse 1.0").trim();
  const _0x21364b = _0x792a80.supportsEdit !== false;
  const _0x8d4b29 = String(_0x35303f.prompt || finalPrompt || payload?.prompt || "").trim();
  if (!_0x8d4b29) {
    throw new Error(_0x2f2b77 + " prompt is required");
  }
  const inputList = normalizeInputList(inputImages);
  const inputList2 = normalizeInputList(inputVideos);
  const inputUrlsBySlot = normalizeInputUrlsBySlot(finalUrlsBySlot);
  const _0x1a4fa6 = (_0x4fc1a5 = [], _0x3e37b5 = []) => {
    const _0x6c4f5a = [];
    const _0x41545d = _0x4c7489 => {
      const _0x2812fd = String(_0x4c7489 || "").trim();
      if (_0x2812fd && !_0x6c4f5a.includes(_0x2812fd)) {
        _0x6c4f5a.push(_0x2812fd);
      }
    };
    _0x4fc1a5.forEach(_0x276cf5 => _0x41545d(inputUrlsBySlot[_0x276cf5]));
    normalizeInputList(_0x3e37b5).forEach(_0x41545d);
    return _0x6c4f5a;
  };
  let _0x10bfc6 = String(payload?.generationParams?.happyhorse_mode || payload?.happyhorse_mode || "auto").trim();
  const _0xbd2818 = inputList.length > 0 || inputList2.length > 0 || Object.keys(inputUrlsBySlot).length > 0;
  if ((_0x10bfc6 === "image" || _0x10bfc6 === "reference" || _0x10bfc6 === "edit") && !_0xbd2818) {
    _0x10bfc6 = "auto";
  }
  delete _0x35303f.happyhorse_mode;
  if (!_0x21364b && inputList2.length > 0) {
    throw new Error(_0x2f2b77 + " does not support video edit mode");
  }
  if (_0x10bfc6 === "edit") {
    if (!_0x21364b) {
      throw new Error(_0x2f2b77 + " does not support video edit mode");
    }
    if (!inputList2[0]) {
      throw new Error(_0x2f2b77 + " video edit requires video_url input");
    }
    const _0xf0f0bf = _0x1a4fa6(["editRefImage"], inputList);
    _0x35303f.video_url = inputList2[0];
    if (_0xf0f0bf.length > 0) {
      _0x35303f.image_urls = _0xf0f0bf.slice(0, 5);
    }
    const _0xefd12f = String(payload?.generationParams?.audio_setting || payload?.audio_setting || "").trim();
    if (_0xefd12f === "auto" || _0xefd12f === "origin") {
      _0x35303f.audio_setting = _0xefd12f;
    }
    delete _0x35303f.first_frame_image;
    delete _0x35303f.size;
    delete _0x35303f.duration;
    return _0x35303f;
  }
  delete _0x35303f.audio_setting;
  if (_0x10bfc6 === "image") {
    const _0x7b10d5 = _0x1a4fa6(["firstFrame"], inputList);
    if (!_0x7b10d5[0]) {
      throw new Error(_0x2f2b77 + " image-to-video requires first_frame_image input");
    }
    _0x35303f.first_frame_image = _0x7b10d5[0];
    delete _0x35303f.image_urls;
    delete _0x35303f.video_url;
    delete _0x35303f.size;
    return _0x35303f;
  }
  if (_0x10bfc6 === "reference") {
    const _0x366a90 = _0x1a4fa6(["referenceImage"], inputList);
    if (_0x366a90.length <= 0) {
      throw new Error(_0x2f2b77 + " reference mode requires image_urls input");
    }
    _0x35303f.image_urls = _0x366a90.slice(0, 9);
    delete _0x35303f.first_frame_image;
    delete _0x35303f.video_url;
    return _0x35303f;
  }
  if (_0x10bfc6 !== "auto") {
    throw new Error("Unsupported " + _0x2f2b77 + " mode: " + _0x10bfc6);
  }
  if (inputList.length > 0 || inputList2.length > 0) {
    throw new Error(_0x2f2b77 + " media inputs require an explicit mode selection");
  }
  delete _0x35303f.first_frame_image;
  delete _0x35303f.image_urls;
  delete _0x35303f.video_url;
  return _0x35303f;
}
export function apimartHailuo23Video({
  currentBody: _0x44c8cb,
  inputImages = [],
  finalUrlsBySlot = {},
  modelToken = ""
}) {
  const _0x2adacf = {
    ..._0x44c8cb
  };
  delete _0x2adacf.last_frame_image;
  const inputList = normalizeInputList(inputImages);
  const inputUrlsBySlot = normalizeInputUrlsBySlot(finalUrlsBySlot);
  const _0xc7d661 = Object.keys(inputUrlsBySlot).length > 0;
  if (_0xc7d661) {
    delete _0x2adacf.first_frame_image;
    if (inputUrlsBySlot.firstFrame) {
      _0x2adacf.first_frame_image = inputUrlsBySlot.firstFrame;
    }
  } else if (inputList[0]) {
    _0x2adacf.first_frame_image = inputList[0];
  }
  const _0x1a6224 = String(modelToken || _0x2adacf.model || "").trim().toLowerCase();
  if (_0x1a6224 === "minimax-hailuo-2.3-fast" && !String(_0x2adacf.first_frame_image || "").trim()) {
    throw new Error("APIMart Hailuo 2.3 Fast requires first_frame_image input");
  }
  return _0x2adacf;
}
function removeApimartMinimaxH3TransientFields(_0x1f3121) {
  delete _0x1f3121.apimart_minimax_h3_mode;
  delete _0x1f3121.first_frame_image;
  delete _0x1f3121.last_frame_image;
  delete _0x1f3121.image_urls;
  delete _0x1f3121.video_urls;
  delete _0x1f3121.audio_urls;
}
export function apimartMinimaxH3Video({
  currentBody: _0x152b87,
  inputImages = [],
  inputVideos = [],
  inputAudios = [],
  payload = {},
  finalPrompt = "",
  finalUrlsBySlot = {}
}) {
  const _0x2d39d6 = {
    ..._0x152b87
  };
  const minimaxH3Request = resolveMinimaxH3Request({
    currentBody: _0x152b87,
    inputImages: inputImages,
    inputVideos: inputVideos,
    inputAudios: inputAudios,
    payload: payload,
    finalPrompt: finalPrompt,
    finalUrlsBySlot: finalUrlsBySlot,
    modeFieldId: "apimart_minimax_h3_mode",
    providerLabel: "APIMart"
  });
  _0x2d39d6.prompt = minimaxH3Request.prompt;
  _0x2d39d6.resolution = minimaxH3Request.resolution;
  _0x2d39d6.duration = minimaxH3Request.duration;
  removeApimartMinimaxH3TransientFields(_0x2d39d6);
  if (minimaxH3Request.mode === "reference") {
    if (minimaxH3Request.referenceImages.length > 0) {
      _0x2d39d6.image_urls = minimaxH3Request.referenceImages;
    }
    if (minimaxH3Request.referenceVideos.length > 0) {
      _0x2d39d6.video_urls = minimaxH3Request.referenceVideos;
    }
    if (minimaxH3Request.referenceAudios.length > 0) {
      _0x2d39d6.audio_urls = minimaxH3Request.referenceAudios;
    }
    _0x2d39d6.aspect_ratio = minimaxH3Request.ratio;
    return _0x2d39d6;
  }
  if (!minimaxH3Request.firstFrameImage && !minimaxH3Request.lastFrameImage) {
    _0x2d39d6.aspect_ratio = minimaxH3Request.ratio;
    return _0x2d39d6;
  }
  if (minimaxH3Request.firstFrameImage) {
    _0x2d39d6.first_frame_image = minimaxH3Request.firstFrameImage;
  }
  if (minimaxH3Request.lastFrameImage) {
    _0x2d39d6.last_frame_image = minimaxH3Request.lastFrameImage;
  }
  delete _0x2d39d6.aspect_ratio;
  return _0x2d39d6;
}
export function apimartViduQ3Video({
  currentBody: _0x3016b9,
  inputImages = [],
  payload = {},
  finalPrompt = "",
  modelToken = ""
}) {
  const _0x1322e3 = {
    ..._0x3016b9
  };
  const _0x1e397d = String(_0x1322e3.prompt || finalPrompt || payload?.prompt || "").trim();
  if (!_0x1e397d) {
    throw new Error("APIMart Vidu Q3 prompt is required");
  }
  _0x1322e3.prompt = _0x1e397d;
  const _0x1b7fdc = String(payload?.generationParams?.vidu_q3_generation_mode || payload?.vidu_q3_generation_mode || "video").trim().toLowerCase();
  const _0x17dbfe = String(modelToken || _0x1322e3.model || "viduq3-turbo").trim().toLowerCase();
  const inputList = normalizeInputList(inputImages);
  const inputUrlsBySlot = normalizeInputUrlsBySlot(payload?.inputUrlsBySlot);
  const _0x172f43 = Math.max(inputList.length, normalizeInputList(payload?.inputUrls).length, normalizeInputList(payload?.images).length, Object.keys(inputUrlsBySlot).length);
  if (_0x1b7fdc === "reference") {
    if (!VIDU_Q3_REFERENCE_MODELS.has(_0x17dbfe)) {
      throw new Error("APIMart Vidu Q3 reference mode only supports viduq3 or viduq3-mix");
    }
    if (inputList.length < 1 || _0x172f43 > 7) {
      throw new Error("APIMart Vidu Q3 reference mode requires 1-7 image inputs");
    }
    _0x1322e3.model = _0x17dbfe;
    _0x1322e3.image_urls = inputList.slice(0, 7);
    delete _0x1322e3.audio;
    return _0x1322e3;
  }
  if (!VIDU_Q3_VIDEO_MODELS.has(_0x17dbfe)) {
    throw new Error("APIMart Vidu Q3 video generation mode only supports viduq3-turbo or viduq3-pro");
  }
  if (_0x172f43 > 2) {
    throw new Error("APIMart Vidu Q3 video generation mode supports at most 2 image inputs");
  }
  _0x1322e3.model = _0x17dbfe;
  if (inputList.length > 0) {
    _0x1322e3.image_urls = inputList.slice(0, 2);
    delete _0x1322e3.aspect_ratio;
  } else {
    delete _0x1322e3.image_urls;
  }
  return _0x1322e3;
}
export function apimartWan27Video({
  currentBody: _0x49c0ab,
  payload = {}
}) {
  const _0x200bed = {
    ..._0x49c0ab
  };
  const inputList = normalizeInputList(_0x200bed.image_urls);
  const inputList2 = normalizeInputList(_0x200bed.video_urls);
  const _0x128ae0 = isPresentValue(_0x200bed.audio_url) ? String(_0x200bed.audio_url || "").trim() : "";
  const _0x4fcf29 = !!_0x128ae0;
  const _0x3881ad = String(payload?.generationParams?.wan27_mode || payload?.wan27_mode || "image").trim().toLowerCase();
  delete _0x200bed.wan27_mode;
  delete _0x200bed.wan27_reference_input;
  delete _0x200bed.wan27_edit_input;
  if (_0x3881ad === "reference") {
    _0x200bed.model = "wan2.7-r2v";
    const _0x21605c = inputList.slice(0, 1);
    const _0x5e840e = inputList2.slice(0, Math.max(0, 5 - _0x21605c.length));
    if (_0x21605c.length <= 0 && _0x5e840e.length <= 0) {
      throw new Error("APIMart Wan2.7-R2V requires image_with_roles or video_urls input");
    }
    if (_0x21605c.length > 0) {
      _0x200bed.image_with_roles = _0x21605c.map((_0x219ca9, _0x4eba36) => ({
        url: _0x219ca9,
        role: "reference_image",
        ...(_0x4eba36 === 0 && _0x128ae0 ? {
          reference_voice: _0x128ae0
        } : {})
      }));
    } else {
      delete _0x200bed.image_with_roles;
    }
    if (_0x5e840e.length > 0) {
      _0x200bed.video_urls = _0x5e840e;
    } else {
      delete _0x200bed.video_urls;
    }
    delete _0x200bed.image_urls;
    delete _0x200bed.audio_url;
    return _0x200bed;
  }
  if (_0x3881ad === "edit") {
    _0x200bed.model = "wan2.7-videoedit";
    if (!inputList2[0]) {
      throw new Error("APIMart Wan2.7-VideoEdit requires video_urls input");
    }
    _0x200bed.video_urls = inputList2.slice(0, 2);
    if (inputList.length > 0) {
      _0x200bed.image_urls = inputList.slice(0, 4);
    } else {
      delete _0x200bed.image_urls;
    }
    delete _0x200bed.audio_url;
    return _0x200bed;
  }
  _0x200bed.model = "wan2.7";
  if (inputList.length > 0 && inputList2.length > 0) {
    throw new Error("APIMart Wan2.7 image_urls cannot be used with video_urls");
  }
  if (inputList2.length > 0 && _0x4fcf29) {
    throw new Error("APIMart Wan2.7 video_urls cannot be used with audio_url");
  }
  if (inputList.length > 0 || inputList2.length > 0) {
    delete _0x200bed.size;
  }
  return _0x200bed;
}
function normalizeKlingV3OmniMode(_0x59cdb2) {
  const _0x47c4ab = String(_0x59cdb2 || "").trim().toLowerCase();
  if (_0x47c4ab === "reference" || _0x47c4ab === "edit") {
    return _0x47c4ab;
  } else {
    return "image";
  }
}
function buildKlingV3OmniVideoItem(_0x41a5f9, _0x379bb0, _0x4cdff3 = false) {
  return {
    video_url: _0x41a5f9,
    refer_type: _0x379bb0,
    keep_original_sound: normalizeKlingKeepOriginalSound(_0x4cdff3) ? "yes" : "no"
  };
}
function normalizeKlingO1VideoRole(_0x17b950) {
  const _0x38cc24 = String(_0x17b950 || "").trim().toLowerCase();
  if (_0x38cc24 === "feature" || _0x38cc24 === "feature_reference") {
    return "feature";
  }
  if (_0x38cc24 === "base" || _0x38cc24 === "edit") {
    return "base";
  } else {
    return "";
  }
}
export function apimartKlingO1Video({
  currentBody: _0x507ce8,
  inputImages = [],
  inputVideos = [],
  payload = {}
}) {
  const _0x3c2577 = {
    ..._0x507ce8
  };
  const _0x165534 = normalizeInputList(inputImages).slice(0, 2);
  const _0x187fa7 = normalizeInputList(inputVideos).slice(0, 1);
  const klingO1VideoRole = normalizeKlingO1VideoRole(payload?.klingO1VideoRole || payload?.kling_o1_video_role || payload?.generationParams?.kling_o1_video_role);
  const klingKeepOriginalSound = normalizeKlingKeepOriginalSound(_0x3c2577.keep_original_sound ?? payload?.generationParams?.keep_original_sound ?? payload?.keep_original_sound);
  delete _0x3c2577.kling_o1_video_role;
  delete _0x3c2577.klingO1VideoRole;
  delete _0x3c2577.keep_original_sound;
  delete _0x3c2577.video_list;
  if (_0x187fa7.length > 0) {
    const _0x406f90 = klingO1VideoRole || "base";
    _0x3c2577.video_list = [buildKlingV3OmniVideoItem(_0x187fa7[0], _0x406f90, klingKeepOriginalSound)];
    if (_0x406f90 === "base") {
      if (_0x165534.length > 0) {
        throw new Error("APIMart Kling O1 base video cannot be used with image_urls");
      }
      delete _0x3c2577.image_urls;
      delete _0x3c2577.duration;
      delete _0x3c2577.aspect_ratio;
      _0x3c2577.prompt = replaceKlingO1PromptImageReferences(_0x3c2577.prompt, 0);
      return _0x3c2577;
    }
    if (_0x165534.length > 1) {
      throw new Error("APIMart Kling O1 feature video supports at most one image_url");
    }
    if (_0x165534.length > 0) {
      _0x3c2577.image_urls = _0x165534.slice(0, 1);
    } else {
      delete _0x3c2577.image_urls;
    }
    _0x3c2577.prompt = replaceKlingO1PromptImageReferences(_0x3c2577.prompt, _0x3c2577.image_urls?.length || 0);
    return _0x3c2577;
  }
  if (_0x165534.length > 0) {
    _0x3c2577.image_urls = _0x165534;
  } else {
    delete _0x3c2577.image_urls;
  }
  _0x3c2577.prompt = replaceKlingO1PromptImageReferences(_0x3c2577.prompt, _0x3c2577.image_urls?.length || 0);
  return _0x3c2577;
}
export function apimartKlingV3OmniVideo({
  currentBody: _0x108cbb,
  inputImages = [],
  inputVideos = [],
  payload = {},
  finalUrlsBySlot = {}
}) {
  const _0x476640 = {
    ..._0x108cbb
  };
  const inputList = normalizeInputList(inputImages);
  const inputList2 = normalizeInputList(inputVideos);
  const inputUrlsBySlot = normalizeInputUrlsBySlot(finalUrlsBySlot);
  const klingV3OmniMode = normalizeKlingV3OmniMode(payload?.generationParams?.kling_v3_omni_mode || payload?.kling_v3_omni_mode || "image");
  delete _0x476640.kling_v3_omni_mode;
  delete _0x476640.image_with_roles;
  delete _0x476640.video_list;
  if (klingV3OmniMode === "edit") {
    if (!inputList2[0]) {
      throw new Error("APIMart Kling V3 Omni video edit requires video_list input");
    }
    _0x476640.video_list = [buildKlingV3OmniVideoItem(inputList2[0], "base")];
    delete _0x476640.image_urls;
    delete _0x476640.image_with_roles;
    delete _0x476640.audio;
    delete _0x476640.duration;
    delete _0x476640.aspect_ratio;
    return _0x476640;
  }
  if (klingV3OmniMode === "reference") {
    const _0x7d9fc5 = [];
    appendUniqueUrl(_0x7d9fc5, inputUrlsBySlot.referenceImage);
    inputList.forEach(_0x39936b => appendUniqueUrl(_0x7d9fc5, _0x39936b));
    const _0x1f8af0 = _0x7d9fc5.slice(0, 1);
    const _0x1c16fd = inputList2[0] || "";
    if (_0x1f8af0.length <= 0 && !_0x1c16fd) {
      throw new Error("APIMart Kling V3 Omni reference mode requires image or video input");
    }
    if (_0x1f8af0.length > 0) {
      _0x476640.image_with_roles = _0x1f8af0.map(_0x4b43af => ({
        url: _0x4b43af,
        role: "reference"
      }));
    } else {
      delete _0x476640.image_with_roles;
    }
    if (_0x1c16fd) {
      _0x476640.video_list = [buildKlingV3OmniVideoItem(_0x1c16fd, "feature")];
      delete _0x476640.audio;
    } else {
      delete _0x476640.video_list;
    }
    delete _0x476640.image_urls;
    return _0x476640;
  }
  if (inputList2.length > 0) {
    throw new Error("APIMart Kling V3 Omni image mode does not support video_list input");
  }
  const _0x5ed2ae = Object.prototype.hasOwnProperty.call(inputUrlsBySlot, "firstFrame") || Object.prototype.hasOwnProperty.call(inputUrlsBySlot, "lastFrame");
  const _0x4eaaa0 = _0x5ed2ae ? inputUrlsBySlot.firstFrame || "" : inputList[0] || "";
  const _0x3f876d = _0x5ed2ae ? inputUrlsBySlot.lastFrame || "" : inputList.find(_0x3f55bc => _0x3f55bc && _0x3f55bc !== _0x4eaaa0) || "";
  if (!_0x4eaaa0 && _0x3f876d) {
    throw new Error("APIMart Kling V3 Omni last_frame requires first_frame input");
  }
  const _0x360cda = [];
  if (_0x4eaaa0) {
    _0x360cda.push({
      url: _0x4eaaa0,
      role: "first_frame"
    });
  }
  if (_0x3f876d) {
    _0x360cda.push({
      url: _0x3f876d,
      role: "last_frame"
    });
  }
  if (_0x360cda.length > 0) {
    _0x476640.image_with_roles = _0x360cda;
    delete _0x476640.image_urls;
  } else {
    delete _0x476640.image_urls;
  }
  return _0x476640;
}
function normalizeSeedanceVideoSize(_0x3309e8) {
  const _0x5c71e8 = String(_0x3309e8 || "").trim();
  if (!_0x5c71e8) {
    return "16:9";
  }
  if (isSeedanceAdaptiveRatio(_0x5c71e8)) {
    return "adaptive";
  }
  return normalizeRatioLabelText(_0x5c71e8);
}
function normalizeSeedanceAspectRatio(_0x34a60c) {
  return normalizeSeedanceVideoSize(_0x34a60c || "16:9");
}
function readSeedanceVideoParam(_0x216346, ..._0x46955f) {
  const _0x175bcb = [_0x216346, _0x216346?.generationParams];
  for (const _0xb8f85 of _0x175bcb) {
    if (!_0xb8f85 || typeof _0xb8f85 !== "object" || Array.isArray(_0xb8f85)) {
      continue;
    }
    for (const _0x4fc189 of _0x46955f) {
      if (Object.prototype.hasOwnProperty.call(_0xb8f85, _0x4fc189)) {
        return _0xb8f85[_0x4fc189];
      }
    }
  }
  return undefined;
}
function isSeedanceAdaptiveRatio(_0x3893a3) {
  const _0x282dda = String(_0x3893a3 ?? "").trim().toLowerCase();
  return ["自适应", "adaptive", "auto", "default"].includes(_0x282dda);
}
function normalizeSeedanceBoolean(_0x4d8e60, _0x3b46e6 = false) {
  if (typeof _0x4d8e60 === "boolean") {
    return _0x4d8e60;
  }
  if (typeof _0x4d8e60 === "number") {
    return _0x4d8e60 !== 0;
  }
  const _0x182094 = String(_0x4d8e60 ?? "").trim().toLowerCase();
  if (["true", "1", "yes", "on"].includes(_0x182094)) {
    return true;
  }
  if (["false", "0", "no", "off"].includes(_0x182094)) {
    return false;
  }
  return _0x3b46e6 === true;
}
function normalizeSeedanceVideoDuration(_0x54c996, _0x94ce4 = {}) {
  const _0x178294 = Number(_0x94ce4.defaultDuration ?? 5);
  const _0x51e783 = Number.isFinite(_0x178294) ? Math.trunc(_0x178294) : 5;
  const _0x3dc3b1 = Number(_0x54c996 ?? _0x51e783);
  if (!Number.isFinite(_0x3dc3b1)) {
    return _0x51e783;
  }
  const _0x378432 = Math.trunc(_0x3dc3b1);
  if (_0x94ce4.allowAutoDuration === true && _0x378432 === -1) {
    return -1;
  }
  const _0x173655 = Number(_0x94ce4.minDuration);
  const _0x5c1802 = Number(_0x94ce4.maxDuration);
  if (Number.isFinite(_0x173655) && _0x378432 < _0x173655) {
    throw new Error("APIMart Seedance duration must be at least " + _0x173655 + " seconds");
  }
  if (Number.isFinite(_0x5c1802) && _0x378432 > _0x5c1802) {
    throw new Error("APIMart Seedance duration must be at most " + _0x5c1802 + " seconds");
  }
  return _0x378432;
}
function normalizeSeedanceVideoResolution(_0x4482ce, _0x17e523 = {}) {
  const _0x89019e = String(_0x17e523.defaultResolution || "720p").trim().toLowerCase();
  const _0x4038d3 = String(_0x4482ce || _0x89019e).trim().toLowerCase();
  const _0x2e2c77 = Array.isArray(_0x17e523.allowedResolutions) ? _0x17e523.allowedResolutions.map(_0x45705f => String(_0x45705f || "").trim().toLowerCase()).filter(Boolean) : [];
  if (_0x2e2c77.length === 0) {
    return _0x4038d3 || _0x89019e;
  }
  if (_0x2e2c77.includes(_0x4038d3)) {
    return _0x4038d3;
  }
  if (_0x2e2c77.includes(_0x89019e)) {
    return _0x89019e;
  } else {
    return _0x2e2c77[0];
  }
}
function getApimartSeedanceVideoPolicy(_0x220bd9) {
  const seedanceVideo = _0x220bd9?.extensions?.seedanceVideo;
  if (seedanceVideo && typeof seedanceVideo === "object" && !Array.isArray(seedanceVideo)) {
    return seedanceVideo;
  } else {
    return {};
  }
}
function collectVideoInputUrls(_0x13247b) {
  return Array.from(new Set([String(_0x13247b.videoUrl || "").trim(), ...normalizeInputList(_0x13247b.videos), ...normalizeInputList(_0x13247b.videoUrls)].filter(Boolean)));
}
function collectAudioInputUrls(_0x289149) {
  return Array.from(new Set([String(_0x289149.audioUrl || "").trim(), ...normalizeInputList(_0x289149.audios), ...normalizeInputList(_0x289149.audioUrls)].filter(Boolean)));
}
async function resolveInputVideos(_0x256cbb, _0x3e71ec) {
  if (_0x256cbb.length === 0) {
    return [];
  }
  const _0x46fc8c = await uploadModelApiMediaInputs("video", _0x256cbb, _0x3e71ec, {
    fallbackProvider: "runninghub",
    strictUpload: true
  });
  if (!Array.isArray(_0x46fc8c) || _0x46fc8c.length === 0) {
    throw new Error("APIMART 视频上传失败：未返回有效视频地址，请重试或重新选择视频");
  }
  return _0x46fc8c.map(_0x3489a7 => String(_0x3489a7 || "").trim()).filter(Boolean);
}
async function resolveInputAudios(_0x18ae5e, _0x452de6) {
  if (_0x18ae5e.length === 0) {
    return [];
  }
  const _0x4e2589 = await uploadModelApiMediaInputs("audio", _0x18ae5e, _0x452de6, {
    fallbackProvider: "runninghub",
    strictUpload: true
  });
  if (!Array.isArray(_0x4e2589) || _0x4e2589.length === 0) {
    throw new Error("APIMART 音频上传失败：未返回有效音频地址，请重试或重新选择音频");
  }
  return _0x4e2589.map(_0xa0dc67 => String(_0xa0dc67 || "").trim()).filter(Boolean);
}
export async function apimartSeedanceVideo({
  payload: _0x5da25f,
  finalPrompt: _0x401d71,
  modelToken: _0xe5085e,
  apiKey: _0x27cc29,
  ctx: _0x3674d5,
  executionManifest: _0x4a022c
}) {
  const _0x44ff64 = _0xe5085e || stripPrefix(_0x5da25f.model, "apimart/");
  const apimartSeedanceVideoPolicy = getApimartSeedanceVideoPolicy(_0x4a022c);
  const supportsApimartPrivateAvatarAssets2 = supportsApimartPrivateAvatarAssets(_0x44ff64, apimartSeedanceVideoPolicy);
  const _0x20f874 = apimartSeedanceVideoPolicy.supportsVideoReferences === true;
  const _0x17eb13 = apimartSeedanceVideoPolicy.supportsAudioReferences === true;
  const apimartPrivateAvatarAssetsToUrls = applyApimartPrivateAvatarAssetsToUrls(collectVideoInputUrls(_0x5da25f), _0x5da25f, {
    sourceKind: "video",
    enabled: supportsApimartPrivateAvatarAssets2
  });
  if (!_0x20f874 && apimartPrivateAvatarAssetsToUrls.length > 0) {
    throw new Error("APIMart Seedance model does not support video references");
  }
  const _0x4dc96f = apimartPrivateAvatarAssetsToUrls.length > 0 && _0x20f874 ? await resolveInputVideos(apimartPrivateAvatarAssetsToUrls, _0x3674d5) : [];
  const apimartPrivateAvatarAssetsToUrls2 = applyApimartPrivateAvatarAssetsToUrls([String(_0x5da25f.first || _0x5da25f.firstFrameUrl || "").trim(), String(_0x5da25f.last || _0x5da25f.lastFrameUrl || "").trim()].filter(Boolean), _0x5da25f, {
    sourceKind: "image",
    enabled: supportsApimartPrivateAvatarAssets2
  });
  const positiveInteger = normalizePositiveInteger(apimartSeedanceVideoPolicy.maxRoleImageCount, 2);
  if (apimartPrivateAvatarAssetsToUrls2.length > positiveInteger) {
    throw new Error(apimartSeedanceVideoPolicy.roleImageLimitError || "APIMart Seedance model does not support this many role images");
  }
  let _0x2b6dac = [];
  if (apimartPrivateAvatarAssetsToUrls2.length > 0) {
    const _0x18d15b = await uploadModelApiMediaInputs("image", apimartPrivateAvatarAssetsToUrls2, _0x3674d5, {
      apiKey: _0x27cc29,
      fallbackProvider: "apimart",
      uploadOptions: {
        applyInputQualityProfile: true
      },
      strictUpload: true
    });
    _0x2b6dac = [_0x18d15b?.[0] ? {
      url: String(_0x18d15b[0]).trim(),
      role: "first_frame"
    } : null, _0x18d15b?.[1] ? {
      url: String(_0x18d15b[1]).trim(),
      role: "last_frame"
    } : null].filter(Boolean);
  }
  const _0x18285f = Array.isArray(_0x5da25f.images) ? _0x5da25f.images : Array.isArray(_0x5da25f.inputUrls) ? _0x5da25f.inputUrls : [];
  const apimartPrivateAvatarAssetsToUrls3 = applyApimartPrivateAvatarAssetsToUrls(_0x18285f, _0x5da25f, {
    sourceKind: "image",
    enabled: supportsApimartPrivateAvatarAssets2
  });
  const set = new Set(apimartPrivateAvatarAssetsToUrls2);
  const _0x1900d1 = _0x2b6dac.length > 0 && apimartSeedanceVideoPolicy.combineRoleAndReferenceImages === true ? apimartPrivateAvatarAssetsToUrls3.filter(_0x3cabf3 => !set.has(_0x3cabf3)) : apimartPrivateAvatarAssetsToUrls3;
  const _0x171012 = _0x1900d1.length > 0 && (_0x2b6dac.length <= 0 || apimartSeedanceVideoPolicy.combineRoleAndReferenceImages === true) ? await uploadModelApiMediaInputs("image", _0x1900d1, _0x3674d5, {
    apiKey: _0x27cc29,
    fallbackProvider: "apimart",
    uploadOptions: {
      applyInputQualityProfile: true
    },
    strictUpload: true
  }) : [];
  const apimartPrivateAvatarAssetsToUrls4 = applyApimartPrivateAvatarAssetsToUrls(collectAudioInputUrls(_0x5da25f), _0x5da25f, {
    sourceKind: "audio",
    enabled: supportsApimartPrivateAvatarAssets2
  });
  if (!_0x17eb13 && apimartPrivateAvatarAssetsToUrls4.length > 0) {
    throw new Error("APIMart Seedance model does not support audio references");
  }
  const _0x1d0303 = _0x17eb13 && apimartPrivateAvatarAssetsToUrls4.length > 0 ? await resolveInputAudios(apimartPrivateAvatarAssetsToUrls4, _0x3674d5) : [];
  const seedanceVideoParam = readSeedanceVideoParam(_0x5da25f, "duration");
  const seedanceVideoParam2 = readSeedanceVideoParam(_0x5da25f, "resolution");
  const seedanceVideoParam3 = readSeedanceVideoParam(_0x5da25f, "aspectRatio", "size", "aspect_ratio");
  const _0x54cab4 = apimartSeedanceVideoPolicy.preserveAdaptiveRatio === true && isSeedanceAdaptiveRatio(seedanceVideoParam3) ? seedanceVideoParam3 : _0x5da25f.resolvedRatioLabel || seedanceVideoParam3;
  const _0x216f9a = {
    model: _0x44ff64,
    prompt: _0x401d71,
    duration: normalizeSeedanceVideoDuration(seedanceVideoParam, apimartSeedanceVideoPolicy),
    resolution: normalizeSeedanceVideoResolution(seedanceVideoParam2, apimartSeedanceVideoPolicy)
  };
  if (apimartSeedanceVideoPolicy.ratioField === "size") {
    _0x216f9a.size = normalizeSeedanceVideoSize(_0x54cab4 || apimartSeedanceVideoPolicy.defaultRatio);
  } else {
    _0x216f9a.aspect_ratio = normalizeSeedanceAspectRatio(_0x54cab4 || apimartSeedanceVideoPolicy.defaultRatio);
  }
  const optionalIntegerInRange = normalizeOptionalIntegerInRange(readSeedanceVideoParam(_0x5da25f, "seed"), {
    min: 0,
    max: 2147483647
  });
  if (optionalIntegerInRange !== null) {
    _0x216f9a.seed = optionalIntegerInRange;
  }
  if (apimartSeedanceVideoPolicy.supportsGenerateAudioParam === true) {
    const seedanceVideoParam4 = readSeedanceVideoParam(_0x5da25f, "generateAudio", "generate_audio", "audio");
    const seedanceBoolean = normalizeSeedanceBoolean(seedanceVideoParam4, apimartSeedanceVideoPolicy.generateAudioDefault === true);
    if (seedanceBoolean || apimartSeedanceVideoPolicy.emitGenerateAudioBoolean === true) {
      const _0x1f6ce9 = String(apimartSeedanceVideoPolicy.generateAudioField || "audio").trim();
      _0x216f9a[_0x1f6ce9 || "audio"] = seedanceBoolean;
    }
  }
  if (apimartSeedanceVideoPolicy.supportsWatermarkParam === true) {
    _0x216f9a.watermark = normalizeSeedanceBoolean(readSeedanceVideoParam(_0x5da25f, "watermark"), false);
  }
  if (apimartSeedanceVideoPolicy.supportsOutputFormatParam === true) {
    const _0x3275c4 = String(readSeedanceVideoParam(_0x5da25f, "outputFormat", "output_format") || "mp4").trim().toLowerCase();
    _0x216f9a.output_format = ["mp4", "mov"].includes(_0x3275c4) ? _0x3275c4 : "mp4";
  }
  if (apimartSeedanceVideoPolicy.supportsWebSearchParam === true && normalizeSeedanceBoolean(readSeedanceVideoParam(_0x5da25f, "webSearch"), false)) {
    _0x216f9a.tools = [{
      type: "web_search"
    }];
  }
  if (apimartSeedanceVideoPolicy.supportsCameraFixedParam === true && normalizeSeedanceBoolean(readSeedanceVideoParam(_0x5da25f, "camerafixed", "cameraFixed"), false)) {
    _0x216f9a.camerafixed = true;
  }
  const positiveInteger2 = normalizePositiveInteger(apimartSeedanceVideoPolicy.maxImageCount, 1);
  if (_0x2b6dac.length > 0) {
    const _0x4a7465 = apimartSeedanceVideoPolicy.allowRoleImagesWithMedia === true;
    const _0x3817ae = _0x4dc96f.length > 0 || _0x1d0303.length > 0;
    const _0xf7adab = _0x4a7465 && _0x3817ae ? _0x2b6dac.map(_0x454afb => ({
      ..._0x454afb,
      role: "reference_image"
    })) : _0x2b6dac;
    const set2 = new Set(_0xf7adab.map(_0x339810 => String(_0x339810?.url || "").trim()));
    _0x216f9a.image_with_roles = [..._0xf7adab, ...(apimartSeedanceVideoPolicy.combineRoleAndReferenceImages === true ? _0x171012.filter(_0x2b83e5 => !set2.has(String(_0x2b83e5 || "").trim())).map(_0x18948c => ({
      url: _0x18948c,
      role: "reference_image"
    })) : [])].slice(0, positiveInteger2);
    const _0x259fe1 = _0x216f9a.image_with_roles.some(_0x105979 => _0x105979.role === "first_frame" || _0x105979.role === "last_frame");
    if (_0x259fe1 && apimartSeedanceVideoPolicy.roleImagesRequireAdaptiveRatio === true) {
      const _0x2c2322 = apimartSeedanceVideoPolicy.ratioField === "size" ? "size" : "aspect_ratio";
      _0x216f9a[_0x2c2322] = "adaptive";
    }
  } else if (_0x171012.length > 0) {
    _0x216f9a.image_urls = _0x171012.slice(0, positiveInteger2);
  }
  const _0x3ca608 = _0x2b6dac.length > 0 && apimartSeedanceVideoPolicy.allowRoleImagesWithMedia !== true;
  if (_0x20f874 && !_0x3ca608 && _0x4dc96f.length > 0) {
    _0x216f9a.video_urls = _0x4dc96f.slice(0, normalizePositiveInteger(apimartSeedanceVideoPolicy.maxVideoReferenceCount, 3));
  }
  if (_0x17eb13 && !_0x3ca608 && _0x1d0303.length > 0) {
    _0x216f9a.audio_urls = _0x1d0303.slice(0, normalizePositiveInteger(apimartSeedanceVideoPolicy.maxAudioReferenceCount, 3));
  }
  return _0x216f9a;
}
