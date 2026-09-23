import { translateMinimaxH3EditorAssetMentions } from "../minimaxH3Prompt.js";
function appendUrl(_0x19a916, _0x3cf588) {
  if (Array.isArray(_0x3cf588)) {
    _0x3cf588.forEach(_0xc16f97 => appendUrl(_0x19a916, _0xc16f97));
    return;
  }
  const _0x5d57eb = _0x3cf588 && typeof _0x3cf588 === "object" ? _0x3cf588.url || _0x3cf588.src || _0x3cf588.fileUrl || _0x3cf588.file_url || "" : _0x3cf588;
  const _0x981724 = String(_0x5d57eb || "").trim();
  if (_0x981724 && !_0x19a916.includes(_0x981724)) {
    _0x19a916.push(_0x981724);
  }
}
function normalizeUrlList(_0x38a723) {
  const _0x3dabea = [];
  appendUrl(_0x3dabea, _0x38a723);
  return _0x3dabea;
}
function getSlotUrls(_0x591a7b, _0x19bbed) {
  if (!_0x591a7b || typeof _0x591a7b !== "object") {
    return [];
  }
  return normalizeUrlList(_0x591a7b[_0x19bbed]);
}
function collectImages(_0x26a063, _0x31e1d0, _0x4aea88 = []) {
  const _0x42ccdc = [];
  _0x4aea88.forEach(_0x83a653 => appendUrl(_0x42ccdc, getSlotUrls(_0x31e1d0, _0x83a653)));
  appendUrl(_0x42ccdc, _0x26a063);
  return _0x42ccdc;
}
function getPolicy(_0x3c8a73) {
  const binghuoVideo2 = _0x3c8a73?.extensions?.binghuoVideo;
  if (binghuoVideo2 && typeof binghuoVideo2 === "object" && !Array.isArray(binghuoVideo2)) {
    return binghuoVideo2;
  } else {
    return {};
  }
}
function requireMaximum(_0x2b9ef2, _0x4f58e1, _0x79e075) {
  const _0x29a3b1 = Number(_0x79e075);
  if (!Number.isFinite(_0x29a3b1) || _0x29a3b1 < 0 || _0x4f58e1.length <= _0x29a3b1) {
    return;
  }
  throw new Error("便宜渠道当前模型最多支持 " + _0x29a3b1 + " 个" + _0x2b9ef2);
}
function requireMinimumImages(_0x1f0bed, _0x2e6f7e) {
  const _0x166ecc = Number(_0x2e6f7e);
  if (!Number.isFinite(_0x166ecc) || _0x166ecc <= 0 || _0x1f0bed.length >= _0x166ecc) {
    return;
  }
  throw new Error("便宜渠道当前模型至少需要 " + _0x166ecc + " 张参考图");
}
function getMode(_0x57d9a3, _0x38dbc1) {
  const _0x189d63 = String(_0x38dbc1.modeField || "").trim();
  if (!_0x189d63) {
    return "";
  }
  return String(_0x57d9a3?.generationParams?.[_0x189d63] ?? _0x57d9a3?.[_0x189d63] ?? "").trim();
}
const RAW_FIELD_ALIASES = Object.freeze({
  aspectRatio: Object.freeze(["aspectRatio", "aspect_ratio", "ratio", "size"]),
  duration: Object.freeze(["duration", "seconds"]),
  generateAudio: Object.freeze(["generateAudio", "generate_audio"]),
  resolution: Object.freeze(["resolution"]),
  skipReview: Object.freeze(["skipReview", "skip_review"])
});
function readRawFieldValue(_0x332421, _0x1f024d) {
  const _0x523e60 = RAW_FIELD_ALIASES[_0x1f024d] || [_0x1f024d];
  const _0x3c0193 = _0x332421?.generationParams && typeof _0x332421.generationParams === "object" && !Array.isArray(_0x332421.generationParams) ? _0x332421.generationParams : {};
  for (const _0x3938e5 of _0x523e60) {
    if (Object.prototype.hasOwnProperty.call(_0x3c0193, _0x3938e5)) {
      return _0x3c0193[_0x3938e5];
    }
  }
  for (const _0x568b7b of _0x523e60) {
    if (Object.prototype.hasOwnProperty.call(_0x332421 || {}, _0x568b7b)) {
      return _0x332421[_0x568b7b];
    }
  }
  return undefined;
}
function getFieldOptionValues(_0x5481e1) {
  return (Array.isArray(_0x5481e1?.options) ? _0x5481e1.options : []).map(_0x2ea11e => _0x2ea11e && typeof _0x2ea11e === "object" && !Array.isArray(_0x2ea11e) ? _0x2ea11e.value : _0x2ea11e);
}
function isSameOptionValue(_0x1c57a0, _0x3afc87) {
  const _0x501ade = Number(_0x1c57a0);
  const _0x5ddc1d = Number(_0x3afc87);
  if (String(_0x1c57a0).trim() !== "" && String(_0x3afc87).trim() !== "" && Number.isFinite(_0x501ade) && Number.isFinite(_0x5ddc1d)) {
    return _0x501ade === _0x5ddc1d;
  }
  return String(_0x1c57a0 ?? "").trim().toLowerCase() === String(_0x3afc87 ?? "").trim().toLowerCase();
}
function validateRawFieldValue(_0x30f119, _0x30162c, _0x21f72c) {
  const _0x240d58 = String(_0x30162c?.id || "").trim();
  if (!_0x240d58) {
    return;
  }
  const rawFieldValue = readRawFieldValue(_0x30f119, _0x240d58);
  if (rawFieldValue === undefined || rawFieldValue === null || String(rawFieldValue).trim() === "") {
    return;
  }
  const _0x3d0c33 = String(_0x30162c?.label || _0x240d58).trim();
  const _0x1098f1 = String(_0x30162c?.type || "").trim().toLowerCase();
  const fieldOptionValues = getFieldOptionValues(_0x30162c);
  if (fieldOptionValues.length > 0 && !fieldOptionValues.some(_0x5c75c4 => isSameOptionValue(_0x5c75c4, rawFieldValue))) {
    throw new Error("便宜渠道 " + _0x21f72c + " 的" + _0x3d0c33 + "不支持“" + rawFieldValue + "”，可选：" + fieldOptionValues.join(" / "));
  }
  if (_0x1098f1 === "toggle") {
    const _0x18abc2 = String(rawFieldValue).trim().toLowerCase();
    if (rawFieldValue !== true && rawFieldValue !== false && !["true", "false", "1", "0", "yes", "no", "on", "off"].includes(_0x18abc2)) {
      throw new Error("便宜渠道 " + _0x21f72c + " 的" + _0x3d0c33 + "只能开启或关闭");
    }
    return;
  }
  if (_0x1098f1 !== "slider" || fieldOptionValues.length > 0) {
    return;
  }
  const _0x3c6350 = Number(rawFieldValue);
  const _0x42d1d8 = Number(_0x30162c?.min);
  const _0x3c3ae4 = Number(_0x30162c?.max);
  const _0x5b319a = Number(_0x30162c?.step);
  if (!Number.isFinite(_0x3c6350)) {
    throw new Error("便宜渠道 " + _0x21f72c + " 的" + _0x3d0c33 + "必须是数字");
  }
  if (Number.isFinite(_0x42d1d8) && _0x3c6350 < _0x42d1d8) {
    throw new Error("便宜渠道 " + _0x21f72c + " 的" + _0x3d0c33 + "不能小于 " + _0x42d1d8);
  }
  if (Number.isFinite(_0x3c3ae4) && _0x3c6350 > _0x3c3ae4) {
    throw new Error("便宜渠道 " + _0x21f72c + " 的" + _0x3d0c33 + "不能大于 " + _0x3c3ae4);
  }
  if (Number.isFinite(_0x5b319a) && _0x5b319a > 0 && Number.isFinite(_0x42d1d8) && Math.abs((_0x3c6350 - _0x42d1d8) / _0x5b319a - Math.round((_0x3c6350 - _0x42d1d8) / _0x5b319a)) > 1e-9) {
    throw new Error("便宜渠道 " + _0x21f72c + " 的" + _0x3d0c33 + "必须按 " + _0x5b319a + " 递增");
  }
}
function validateRawUiSchemaParams(_0x25b4ca, _0x10bba2) {
  const _0x1998f7 = Array.isArray(_0x10bba2?.uiSchema?.fields) ? _0x10bba2.uiSchema.fields : [];
  const _0xc8dec5 = String(_0x10bba2?.displayName || _0x10bba2?.modelId || "当前模型").trim();
  _0x1998f7.forEach(_0x5ba297 => validateRawFieldValue(_0x25b4ca, _0x5ba297, _0xc8dec5));
}
function normalizeRawInputList(_0x249398) {
  return (Array.isArray(_0x249398) ? _0x249398 : [_0x249398]).map(_0x4d7354 => String(_0x4d7354 || "").trim()).filter(Boolean);
}
function collectRawInputUrls(_0x37a549, _0x1cc2f7) {
  if (_0x1cc2f7 === "image") {
    const _0x2a2721 = Object.values(_0x37a549?.inputUrlsBySlot && typeof _0x37a549.inputUrlsBySlot === "object" && !Array.isArray(_0x37a549.inputUrlsBySlot) ? _0x37a549.inputUrlsBySlot : {}).flatMap(normalizeRawInputList);
    const _0x34c87d = [..._0x2a2721, ...normalizeRawInputList(_0x37a549?.images), ...normalizeRawInputList(_0x37a549?.inputUrls)];
    return Array.from(new Set(_0x34c87d));
  }
  if (_0x1cc2f7 === "video") {
    return Array.from(new Set([...normalizeRawInputList(_0x37a549?.videoUrl), ...normalizeRawInputList(_0x37a549?.videos), ...normalizeRawInputList(_0x37a549?.videoUrls), ...normalizeRawInputList(_0x37a549?.reference_videos)]));
  }
  return Array.from(new Set([...normalizeRawInputList(_0x37a549?.audioUrl), ...normalizeRawInputList(_0x37a549?.audios), ...normalizeRawInputList(_0x37a549?.audioUrls), ...normalizeRawInputList(_0x37a549?.reference_audios)]));
}
function collectRawActiveImageUrls(_0x15bdfb, _0x3b1a0e, _0x470235) {
  if (_0x470235 !== true) {
    return collectRawInputUrls(_0x15bdfb, "image");
  }
  const _0x3831c2 = _0x15bdfb?.inputUrlsBySlot && typeof _0x15bdfb.inputUrlsBySlot === "object" && !Array.isArray(_0x15bdfb.inputUrlsBySlot) ? _0x15bdfb.inputUrlsBySlot : {};
  const set = new Set(Object.values(_0x3831c2).flatMap(normalizeRawInputList));
  const _0x18d586 = [...normalizeRawInputList(_0x15bdfb?.images), ...normalizeRawInputList(_0x15bdfb?.inputUrls)].filter(_0x19cb09 => !set.has(_0x19cb09));
  const _0x256b09 = _0x3b1a0e === "frames" ? ["firstFrame", "lastFrame"] : ["referenceImage"];
  return Array.from(new Set([..._0x256b09.flatMap(_0xe81962 => normalizeRawInputList(_0x3831c2[_0xe81962])), ..._0x18d586]));
}
function validateRawInputCounts(_0x5b56ff, _0x326a4c) {
  const _0x23fe2d = _0x326a4c.supportsFrames === true ? String(readRawFieldValue(_0x5b56ff, _0x326a4c.modeField) || "reference").trim().toLowerCase() : "reference";
  const _0x264404 = _0x23fe2d === "frames" ? {
    image: 2,
    video: 0,
    audio: 0
  } : {
    image: _0x326a4c.maxImages,
    video: _0x326a4c.maxVideos,
    audio: _0x326a4c.maxAudios
  };
  for (const [_0x1ce093, _0x2af081] of [["image", "参考图"], ["video", "参考视频"], ["audio", "参考音频"]]) {
    const _0x160774 = _0x1ce093 === "image" ? collectRawActiveImageUrls(_0x5b56ff, _0x23fe2d, _0x326a4c.supportsFrames) : collectRawInputUrls(_0x5b56ff, _0x1ce093);
    const _0x2db7ce = Number(_0x264404[_0x1ce093]);
    if (Number.isFinite(_0x2db7ce) && _0x160774.length > _0x2db7ce) {
      throw new Error("便宜渠道当前模型最多支持 " + _0x2db7ce + " 个" + _0x2af081 + "，当前传入 " + _0x160774.length + " 个，请删减后重试");
    }
  }
}
function validateAssetRefs(_0x3dca94, _0x44132c, _0x3812c3, _0x4a8699, _0x42facf) {
  const set = new Set(Array.isArray(_0x3dca94.allowAssetRefKinds) ? _0x3dca94.allowAssetRefKinds : []);
  const _0x41d6b1 = _0x42facf && typeof _0x42facf === "object" ? _0x42facf : {};
  const _0x44b6b7 = {
    image: normalizeUrlList([_0x44132c, _0x41d6b1.firstFrame, _0x41d6b1.lastFrame, _0x41d6b1.referenceImage]),
    video: normalizeUrlList([_0x3812c3, _0x41d6b1.referenceVideo]),
    audio: normalizeUrlList([_0x4a8699, _0x41d6b1.referenceAudio])
  };
  for (const [_0x194e6e, _0x4510ff] of Object.entries(_0x44b6b7)) {
    if (set.has(_0x194e6e)) {
      continue;
    }
    if (!_0x4510ff.some(_0x3d49cb => /^asset:\/\//i.test(_0x3d49cb))) {
      continue;
    }
    throw new Error("便宜渠道当前模型不支持该 asset:// 预审素材引用；请提供原始素材，系统会先上传到 /v1/assets/uploads");
  }
}
function applySeedanceInputs({
  body: _0x1035ff,
  payload: _0x5b51a2,
  policy: _0xcbf075,
  inputImages: _0x5536b6,
  inputVideos: _0x590407,
  inputAudios: _0x31203e,
  finalUrlsBySlot: _0x4b822e
}) {
  const urlList = normalizeUrlList(_0x590407);
  const urlList2 = normalizeUrlList(_0x31203e);
  const urlList3 = normalizeUrlList(_0x5536b6);
  requireMaximum("参考视频", urlList, _0xcbf075.maxVideos);
  requireMaximum("参考音频", urlList2, _0xcbf075.maxAudios);
  delete _0x1035ff.images;
  delete _0x1035ff.start_frame;
  delete _0x1035ff.end_frame;
  delete _0x1035ff.reference_videos;
  delete _0x1035ff.reference_audios;
  const _0x2b397c = _0xcbf075.supportsFrames === true ? getMode(_0x5b51a2, _0xcbf075) || "reference" : "reference";
  if (_0x2b397c === "frames") {
    const slotUrls = getSlotUrls(_0x4b822e, "firstFrame");
    const slotUrls2 = getSlotUrls(_0x4b822e, "lastFrame");
    const set = new Set([...slotUrls, ...slotUrls2, ...getSlotUrls(_0x4b822e, "referenceImage")]);
    const _0xf3b586 = urlList3.filter(_0x546f0c => !set.has(_0x546f0c));
    const _0x2680fc = slotUrls[0] || _0xf3b586[0] || "";
    const _0x1058dc = slotUrls2[0] || _0xf3b586[1] || "";
    requireMaximum("首帧", slotUrls, 1);
    requireMaximum("尾帧", slotUrls2, 1);
    requireMaximum("参考视频", urlList, 0);
    requireMaximum("参考音频", urlList2, 0);
    if (!_0x2680fc) {
      throw new Error("便宜渠道首尾帧模式至少需要 1 张首帧图片");
    }
    _0x1035ff.start_frame = [_0x2680fc];
    if (_0x1058dc) {
      _0x1035ff.end_frame = [_0x1058dc];
    }
    return _0x1035ff;
  }
  const set = new Set(getSlotUrls(_0x4b822e, "firstFrame"));
  const set2 = new Set(getSlotUrls(_0x4b822e, "lastFrame"));
  const images = collectImages([], _0x4b822e, ["referenceImage"]);
  urlList3.forEach(_0x2b97cf => {
    if (!set.has(_0x2b97cf) && !set2.has(_0x2b97cf)) {
      appendUrl(images, _0x2b97cf);
    }
  });
  requireMinimumImages(images, _0xcbf075.minImages);
  requireMaximum("参考图", images, _0xcbf075.maxImages);
  if (_0xcbf075.audioRequiresImage === true && urlList2.length > 0 && images.length === 0) {
    throw new Error("便宜渠道当前模型使用参考音频时至少需要 1 张参考图");
  }
  if (_0xcbf075.audioRequiresVisual === true && urlList2.length > 0 && images.length === 0 && urlList.length === 0) {
    throw new Error("便宜渠道当前模型使用参考音频时至少需要 1 张参考图或 1 个参考视频");
  }
  if (images.length) {
    _0x1035ff.images = images;
  }
  if (urlList.length) {
    _0x1035ff.reference_videos = urlList;
  }
  if (urlList2.length) {
    _0x1035ff.reference_audios = urlList2;
  }
  return _0x1035ff;
}
function applyHappyHorseInputs({
  body: _0x2fe4a1,
  payload: _0x43bf97,
  policy: _0x2622b3,
  inputImages: _0x723446,
  inputVideos: _0x451d32,
  inputAudios: _0x3aa361,
  finalUrlsBySlot: _0x3f138b
}) {
  const mode = getMode(_0x43bf97, _0x2622b3) || "auto";
  const images = collectImages(_0x723446, _0x3f138b, ["firstFrame", "referenceImage"]);
  const urlList = normalizeUrlList(_0x451d32);
  const urlList2 = normalizeUrlList(_0x3aa361);
  requireMaximum("参考图", images, _0x2622b3.maxImages);
  requireMaximum("参考视频", urlList, _0x2622b3.maxVideos);
  requireMaximum("参考音频", urlList2, _0x2622b3.maxAudios);
  if ((mode === "image" || mode === "reference") && images.length === 0) {
    throw new Error("便宜渠道 HappyHorse 图像模式需要参考图");
  }
  if (images.length) {
    _0x2fe4a1.images = images;
  } else {
    delete _0x2fe4a1.images;
  }
  if (urlList2.length) {
    _0x2fe4a1.reference_audios = urlList2;
  } else {
    delete _0x2fe4a1.reference_audios;
  }
  delete _0x2fe4a1.reference_videos;
  return _0x2fe4a1;
}
export function binghuoVideo({
  currentBody: _0x3c0c3b,
  payload = {},
  rawPayload = {},
  modelManifest = null,
  inputImages = [],
  inputVideos = [],
  inputAudios = [],
  finalUrlsBySlot = {},
  executionManifest = null
}) {
  validateRawUiSchemaParams(rawPayload, modelManifest);
  const _0x19ce43 = {
    ..._0x3c0c3b
  };
  const policy = getPolicy(executionManifest);
  if (policy.family === "minimax-h3" || policy.component === "minimaxH3") {
    _0x19ce43.prompt = translateMinimaxH3EditorAssetMentions(_0x19ce43.prompt);
  }
  validateRawInputCounts(rawPayload, policy);
  validateAssetRefs(policy, inputImages, inputVideos, inputAudios, finalUrlsBySlot);
  if (policy.component === "seedance2") {
    return applySeedanceInputs({
      body: _0x19ce43,
      payload: payload,
      policy: policy,
      inputImages: inputImages,
      inputVideos: inputVideos,
      inputAudios: inputAudios,
      finalUrlsBySlot: finalUrlsBySlot
    });
  }
  if (policy.component === "happyHorse") {
    return applyHappyHorseInputs({
      body: _0x19ce43,
      payload: payload,
      policy: policy,
      inputImages: inputImages,
      inputVideos: inputVideos,
      inputAudios: inputAudios,
      finalUrlsBySlot: finalUrlsBySlot
    });
  }
  const urlList = normalizeUrlList(inputImages);
  const urlList2 = normalizeUrlList(inputVideos);
  const urlList3 = normalizeUrlList(inputAudios);
  requireMinimumImages(urlList, policy.minImages);
  requireMaximum("参考图", urlList, policy.maxImages);
  requireMaximum("参考视频", urlList2, policy.maxVideos);
  requireMaximum("参考音频", urlList3, policy.maxAudios);
  if (urlList.length) {
    _0x19ce43.images = urlList;
  } else {
    delete _0x19ce43.images;
  }
  if (urlList2.length) {
    _0x19ce43.reference_videos = urlList2;
  } else {
    delete _0x19ce43.reference_videos;
  }
  if (urlList3.length) {
    _0x19ce43.reference_audios = urlList3;
  } else {
    delete _0x19ce43.reference_audios;
  }
  delete _0x19ce43.start_frame;
  delete _0x19ce43.end_frame;
  return _0x19ce43;
}
