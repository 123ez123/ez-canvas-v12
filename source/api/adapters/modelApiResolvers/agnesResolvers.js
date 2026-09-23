import { appendUniqueUrl, normalizeInputList, normalizeInputUrlsBySlot, normalizeOptionalIntegerInRange } from "./sharedResolverUtils.js";
import { isPublicHttpMediaUrl, uploadModelApiMediaInputs } from "../../mediaInputUploadRouter.js";
import { isConfiguredObjectStorageEnabled } from "../../objectStorageApi.js";
import { convertImageBlobToDataUrl } from "../../../src/services/imagePngConversionService.js";
function isReusableAgnesImageInput(_0x3ed1ab) {
  const _0x2324b7 = String(_0x3ed1ab || "").trim();
  return /^data:image\/[a-z0-9.+-]+;base64,/i.test(_0x2324b7) || /^https:\/\//i.test(_0x2324b7) && isPublicHttpMediaUrl(_0x2324b7);
}
async function resolveAgnesImageInputs(_0x3cb2eb, _0x2a150f = {}) {
  const inputList = normalizeInputList(_0x3cb2eb);
  if (inputList.length === 0) {
    return [];
  }
  if (isConfiguredObjectStorageEnabled()) {
    return uploadModelApiMediaInputs("image", inputList, _0x2a150f, {
      strictUpload: true
    });
  }
  const _0xc3d7fc = [];
  for (const _0x508e4c of inputList) {
    if (isReusableAgnesImageInput(_0x508e4c)) {
      _0xc3d7fc.push(_0x508e4c);
      continue;
    }
    if (typeof _0x2a150f.loadInputImageBlob !== "function") {
      throw new Error("Agnes 图生图无法读取本地参考图");
    }
    const inputImageBlob = await _0x2a150f.loadInputImageBlob(_0x508e4c);
    const imageBlobToDataUrl = await convertImageBlobToDataUrl(inputImageBlob, _0x508e4c);
    if (!imageBlobToDataUrl) {
      throw new Error("Agnes 图生图无法读取本地参考图");
    }
    _0xc3d7fc.push(imageBlobToDataUrl);
  }
  return _0xc3d7fc;
}
export async function agnesImage({
  currentBody: _0x4cfac6,
  ctx: _0x19d2bc
}) {
  const _0x40e4f6 = {
    ..._0x4cfac6
  };
  const agnesImageInputs = await resolveAgnesImageInputs(_0x40e4f6.extra_body?.image, _0x19d2bc);
  const _0x20cd83 = _0x40e4f6.extra_body && typeof _0x40e4f6.extra_body === "object" && !Array.isArray(_0x40e4f6.extra_body) ? {
    ..._0x40e4f6.extra_body
  } : {};
  delete _0x40e4f6.tags;
  _0x20cd83.response_format = agnesImageInputs.length > 0 ? "b64_json" : "url";
  if (agnesImageInputs.length > 0) {
    _0x20cd83.image = agnesImageInputs;
  } else {
    delete _0x20cd83.image;
  }
  if (Object.keys(_0x20cd83).length > 0) {
    _0x40e4f6.extra_body = _0x20cd83;
  } else {
    delete _0x40e4f6.extra_body;
  }
  return _0x40e4f6;
}
function normalizeAgnesVideoFrameCount(_0x375456) {
  const _0x393edf = Number(_0x375456);
  if (!Number.isFinite(_0x393edf)) {
    return _0x375456;
  }
  const _0x2c64de = 49;
  const _0x1eddcd = 441;
  const _0x23e2c9 = Math.min(Math.max(_0x2c64de, Math.trunc(_0x393edf)), _0x1eddcd);
  const _0x5bb9c1 = Math.round((_0x23e2c9 - 1) / 8) * 8 + 1;
  return Math.min(_0x1eddcd, Math.max(_0x2c64de, _0x5bb9c1));
}
function normalizeAgnesVideoFrameRate(_0x3fb32f) {
  const _0x39456b = Number(_0x3fb32f);
  if (!Number.isFinite(_0x39456b)) {
    return _0x3fb32f;
  }
  const _0x5e7a00 = Math.min(Math.max(1, Math.trunc(_0x39456b)), 60);
  return _0x5e7a00;
}
export function agnesVideo({
  currentBody: _0x1968fc
}) {
  const _0xac82c7 = {
    ..._0x1968fc
  };
  const optionalIntegerInRange = normalizeOptionalIntegerInRange(_0xac82c7.seed);
  if (optionalIntegerInRange === null) {
    delete _0xac82c7.seed;
  } else {
    _0xac82c7.seed = optionalIntegerInRange;
  }
  delete _0xac82c7.agnes_video_mode;
  if (_0xac82c7.num_frames !== undefined) {
    _0xac82c7.num_frames = normalizeAgnesVideoFrameCount(_0xac82c7.num_frames);
  }
  if (_0xac82c7.frame_rate !== undefined) {
    _0xac82c7.frame_rate = normalizeAgnesVideoFrameRate(_0xac82c7.frame_rate);
  }
  const inputList = normalizeInputList(_0xac82c7.extra_body?.image);
  const _0x18ccd4 = inputList.slice(0, 2);
  if (_0x18ccd4.length === 0) {
    delete _0xac82c7.image;
    delete _0xac82c7.extra_body;
    return _0xac82c7;
  }
  if (_0x18ccd4.length === 1) {
    _0xac82c7.image = _0x18ccd4[0];
    delete _0xac82c7.extra_body;
    return _0xac82c7;
  }
  _0xac82c7.extra_body = {
    image: _0x18ccd4,
    mode: "keyframes"
  };
  delete _0xac82c7.image;
  return _0xac82c7;
}
function normalizeAgnesVideo25Mode(_0x2f2acf) {
  const _0x292550 = String(_0x2f2acf || "").trim().toLowerCase();
  if (_0x292550 === "reference") {
    return "reference";
  } else {
    return "keyframe";
  }
}
function normalizeAgnesVideo25PromptReferences(_0x129ae0) {
  return String(_0x129ae0 || "").replace(/@\s*(?:图片|图像)\s*([1-9]\d*)/gu, "<Picture $1>").replace(/@\s*视频\s*([1-9]\d*)/gu, "<Video $1>").replace(/@\s*(?:声音|音频)\s*([1-9]\d*)/gu, "<Audio $1>");
}
function getAgnesVideo25Policy(_0x28538d = {}) {
  const agnesVideo252 = _0x28538d?.extensions?.agnesVideo25;
  if (agnesVideo252 && typeof agnesVideo252 === "object" && !Array.isArray(agnesVideo252)) {
    return agnesVideo252;
  } else {
    return {};
  }
}
function getAgnesVideo25Maximum(_0x10aaa3, _0xf08479, _0x280fa3) {
  const _0x5ee7e5 = Number(_0x10aaa3?.[_0xf08479]);
  if (Number.isInteger(_0x5ee7e5) && _0x5ee7e5 >= 0) {
    return _0x5ee7e5;
  } else {
    return _0x280fa3;
  }
}
function collectAgnesVideo25Images({
  inputImages = [],
  finalUrlsBySlot = {},
  selectedSlots = []
}) {
  const _0x5893db = [];
  const inputUrlsBySlot = normalizeInputUrlsBySlot(finalUrlsBySlot);
  const set = new Set(normalizeInputList(Object.values(inputUrlsBySlot)));
  selectedSlots.forEach(_0x322a60 => appendUniqueUrl(_0x5893db, inputUrlsBySlot[_0x322a60]));
  normalizeInputList(inputImages).forEach(_0x3b8534 => {
    if (!set.has(_0x3b8534)) {
      appendUniqueUrl(_0x5893db, _0x3b8534);
    }
  });
  return {
    images: _0x5893db,
    slotUrls: inputUrlsBySlot
  };
}
function assertAgnesVideo25Maximum(_0x5d4537, _0x47527b, _0x467f38) {
  if (_0x47527b.length <= _0x467f38) {
    return;
  }
  throw new Error("Agnes Video 2.5 " + _0x5d4537 + "最多支持 " + _0x467f38 + " 个，当前传入 " + _0x47527b.length + " 个");
}
export function agnesVideo25({
  currentBody: _0x3a515f,
  executionManifest: _0x2b0d95,
  inputImages = [],
  inputVideos = [],
  inputAudios = [],
  finalUrlsBySlot = {}
}) {
  const _0x1a904e = {
    ..._0x3a515f
  };
  const optionalIntegerInRange = normalizeOptionalIntegerInRange(_0x1a904e.seed);
  if (optionalIntegerInRange === null) {
    delete _0x1a904e.seed;
  } else {
    _0x1a904e.seed = optionalIntegerInRange;
  }
  const agnesVideo25Mode = normalizeAgnesVideo25Mode(_0x1a904e.mode);
  const inputList = normalizeInputList(inputVideos);
  const inputList2 = normalizeInputList(inputAudios);
  const agnesVideo25Policy = getAgnesVideo25Policy(_0x2b0d95);
  const agnesVideo25Maximum = getAgnesVideo25Maximum(agnesVideo25Policy, "maxReferenceImages", 9);
  const agnesVideo25Maximum2 = getAgnesVideo25Maximum(agnesVideo25Policy, "maxReferenceVideos", 3);
  const agnesVideo25Maximum3 = getAgnesVideo25Maximum(agnesVideo25Policy, "maxReferenceAudios", 3);
  _0x1a904e.mode = agnesVideo25Mode;
  if (agnesVideo25Mode === "keyframe") {
    if (inputList.length > 0 || inputList2.length > 0) {
      throw new Error("Agnes Video 2.5 首尾帧模式只接受图片输入");
    }
    const {
      images: images,
      slotUrls: slotUrls
    } = collectAgnesVideo25Images({
      inputImages: inputImages,
      finalUrlsBySlot: finalUrlsBySlot,
      selectedSlots: ["firstFrame", "lastFrame"]
    });
    if (images.length === 0) {
      _0x1a904e.mode = "text";
      return _0x1a904e;
    }
    if (images.length > 2) {
      throw new Error("Agnes Video 2.5 首尾帧模式最多支持两张图片");
    }
    const _0x38bf79 = Boolean(slotUrls.firstFrame || slotUrls.lastFrame);
    const _0x255930 = String(_0x38bf79 ? slotUrls.firstFrame || "" : images[0] || "").trim();
    const _0x17ede3 = String(_0x38bf79 ? slotUrls.lastFrame || "" : images[1] || "").trim();
    if (_0x255930) {
      _0x1a904e.first_frame = _0x255930;
    }
    if (_0x17ede3) {
      _0x1a904e.last_frame = _0x17ede3;
    }
    return _0x1a904e;
  }
  _0x1a904e.prompt = normalizeAgnesVideo25PromptReferences(_0x1a904e.prompt);
  const {
    images: images
  } = collectAgnesVideo25Images({
    inputImages: inputImages,
    finalUrlsBySlot: finalUrlsBySlot,
    selectedSlots: ["referenceImage"]
  });
  assertAgnesVideo25Maximum("参考图片", images, agnesVideo25Maximum);
  assertAgnesVideo25Maximum("参考视频", inputList, agnesVideo25Maximum2);
  assertAgnesVideo25Maximum("参考音频", inputList2, agnesVideo25Maximum3);
  if (images.length === 0 && inputList.length === 0 && inputList2.length === 0) {
    throw new Error("Agnes Video 2.5 多模态参考模式至少需要一种参考素材");
  }
  if (images.length > 0) {
    _0x1a904e.images = images;
  }
  if (inputList2.length > 0) {
    _0x1a904e.audios = inputList2;
  }
  if (inputList.length > 0) {
    _0x1a904e.videos = inputList.map(_0x1127ca => ({
      url: _0x1127ca,
      start_seconds: 0,
      require_audio: false
    }));
  }
  return _0x1a904e;
}
