import { getFixedInputSlotConfigFromManifest, resolveFixedInputSlotForRef } from "../../modules/fixedInputAssetRefs.js";
import { resolveEffectiveInputKind } from "../../modules/modelInputPolicy.js";
import { validateModelMediaInputLimits } from "../../modules/modelMediaInputLimits.js";
import { getModelApiVideoMaxInputVideoSeconds, isHappyHorseModelApiVideo, isWan27ModelApiVideo, supportsHappyHorseModelApiVideoEdit } from "../../modules/modelApiVideoResolverPolicy.js";
import { resolveModelExecution } from "../../manifests/index.js";
import { t } from "../../i18n/index.js";
import { getMissingManifestInputRequirement } from "../aigenImage/manifestInputRequirements.js";
import { resolveModelApiVideoInputMaterials } from "./modelApiVideoInputPolicy.js";
import { applyVideoNodeAdaptiveAspectRatio } from "./videoNodeAdaptiveAspectRatio.js";
export { buildSubmitRandomizedSeedPatch } from "./modelApiVideoRandomSeedPolicy.js";
const APIMART_KLING_V3_OMNI_MODEL_ID = "apimart/kling-v3-omni";
const APIMART_KLING_O1_MODEL_ID = "apimart/kling-video-o1";
const HAPPYHORSE_VIDEO_INPUT_MAX_SECONDS = 15;
const WAN27_AUDIO_INPUT_MIN_SECONDS = 2;
const WAN27_AUDIO_INPUT_MAX_SECONDS = 30;
const WAN27_AUDIO_INPUT_MAX_BYTES = 15728640;
const WAN27_VIDEO_EXTEND_MAX_SECONDS = 10;
const WAN27_REFERENCE_VIDEO_MAX_SECONDS = 30;
const WAN27_EDIT_VIDEO_MIN_SECONDS = 2;
const WAN27_EDIT_VIDEO_MAX_SECONDS = 10;
const KLING_V3_OMNI_VIDEO_MIN_SECONDS = 3;
const KLING_V3_OMNI_EDIT_VIDEO_MAX_SECONDS = 10;
const KLING_O1_VIDEO_MIN_SECONDS = 3;
const KLING_O1_VIDEO_MAX_SECONDS = 10;
function videoTaskText(_0x3804a2, _0x3c5218 = {}) {
  return t("videoTask." + _0x3804a2, _0x3c5218);
}
function getPlainObject(_0x136b83) {
  if (_0x136b83 && typeof _0x136b83 === "object" && !Array.isArray(_0x136b83)) {
    return _0x136b83;
  } else {
    return {};
  }
}
function normalizePositiveNumber(_0x87fe81) {
  const _0x5f2c70 = Number(_0x87fe81);
  if (Number.isFinite(_0x5f2c70) && _0x5f2c70 > 0) {
    return _0x5f2c70;
  } else {
    return 0;
  }
}
function isCanonicalProviderModel(_0x16b4ab, _0x5955ad, _0x1aa067) {
  const modelExecution = resolveModelExecution(_0x16b4ab, {
    providerHint: _0x5955ad
  }) || resolveModelExecution(_0x16b4ab);
  const _0x3dd424 = String(modelExecution?.canonicalModelId || modelExecution?.modelManifest?.modelId || _0x16b4ab || "").trim();
  const _0x10aaf1 = String(modelExecution?.modelManifest?.provider || _0x5955ad || "").trim().toLowerCase();
  return _0x3dd424 === _0x1aa067 && (!_0x10aaf1 || _0x10aaf1 === "apimart");
}
function buildVideoInputUrlsByFixedKindSlot({
  fixedInputConfig = null,
  refs = [],
  assetInputRefs = [],
  kind = "image"
} = {}) {
  const _0x393eca = String(kind || "").trim();
  const _0x580a66 = (fixedInputConfig?.visibleSlots || []).map(_0x3d95a7 => String(_0x3d95a7 || "").trim()).filter(_0x1417d9 => _0x1417d9 && String(fixedInputConfig?.slotKindById?.[_0x1417d9] || "") === _0x393eca);
  if (_0x580a66.length === 0) {
    return {};
  }
  const _0x570206 = {};
  const set = new Set();
  const _0x1911dd = (_0x4a2326, _0xdd2d9) => {
    const _0x240ce3 = String(_0x4a2326 || "").trim();
    const _0x1132a4 = String(_0xdd2d9 || "").trim();
    if (!_0x240ce3 || !_0x1132a4 || _0x570206[_0x240ce3]) {
      return false;
    }
    if (!_0x580a66.includes(_0x240ce3)) {
      return false;
    }
    _0x570206[_0x240ce3] = _0x1132a4;
    set.add(_0x1132a4);
    return true;
  };
  const _0x216513 = (_0x3de75e, {
    allowAuto = true
  } = {}) => {
    const _0x160921 = String(_0x3de75e?.url || "").trim();
    if (!_0x160921 || set.has(_0x160921)) {
      return false;
    }
    const effectiveInputKind = resolveEffectiveInputKind(_0x3de75e) || _0x3de75e?.type || _0x393eca;
    if (String(effectiveInputKind || "").trim() !== _0x393eca) {
      return false;
    }
    const fixedInputSlotForRef = resolveFixedInputSlotForRef({
      fixedInputConfig: fixedInputConfig,
      refSlot: _0x3de75e?.refSlot,
      kind: _0x393eca,
      occupiedSlots: _0x570206,
      sourceNode: _0x3de75e?.nodeData || _0x3de75e
    });
    if (!allowAuto && fixedInputSlotForRef.reason !== "explicit") {
      return false;
    }
    return _0x1911dd(fixedInputSlotForRef.slot, _0x160921);
  };
  const _0x3b193a = _0x4913d7 => {
    const _0x17ea4d = String(_0x4913d7 || "").trim();
    if (!_0x17ea4d || set.has(_0x17ea4d)) {
      return false;
    }
    const fixedInputSlotForRef = resolveFixedInputSlotForRef({
      fixedInputConfig: fixedInputConfig,
      refSlot: "",
      kind: _0x393eca,
      occupiedSlots: _0x570206,
      sourceNode: {
        type: _0x393eca,
        url: _0x17ea4d
      }
    });
    return _0x1911dd(fixedInputSlotForRef.slot, _0x17ea4d);
  };
  const _0x136a6a = [...(Array.isArray(refs) ? refs : []), ...(Array.isArray(assetInputRefs) ? assetInputRefs : [])];
  _0x136a6a.forEach(_0x34900f => _0x216513(_0x34900f, {
    allowAuto: false
  }));
  (Array.isArray(refs) ? refs : []).forEach(_0x152073 => _0x216513(_0x152073));
  (Array.isArray(assetInputRefs) ? assetInputRefs : []).forEach(_0xdac27b => {
    const effectiveInputKind = resolveEffectiveInputKind(_0xdac27b) || _0xdac27b?.type;
    if (effectiveInputKind === _0x393eca) {
      _0x3b193a(_0xdac27b?.url);
    }
  });
  return _0x570206;
}
function buildVideoInputUrlsByFixedImageSlot(_0x3f2b09 = {}) {
  return buildVideoInputUrlsByFixedKindSlot({
    ..._0x3f2b09,
    refs: _0x3f2b09.imageRefs,
    kind: "image"
  });
}
function normalizeHappyHorseMode(_0x212c6a) {
  const _0x5206f3 = String(_0x212c6a || "").trim().toLowerCase();
  if (_0x5206f3 === "image" || _0x5206f3 === "reference" || _0x5206f3 === "edit") {
    return _0x5206f3;
  } else {
    return "auto";
  }
}
function getHappyHorseMode(_0x2a9377 = {}) {
  const plainObject = getPlainObject(_0x2a9377?.generationParams);
  return normalizeHappyHorseMode(plainObject.happyhorse_mode ?? _0x2a9377?.happyhorse_mode);
}
function normalizeWan27Mode(_0xb7a704) {
  const _0x5c79dc = String(_0xb7a704 || "").trim().toLowerCase();
  if (_0x5c79dc === "video" || _0x5c79dc === "reference" || _0x5c79dc === "edit") {
    return _0x5c79dc;
  } else {
    return "image";
  }
}
function getWan27Mode(_0x3b003b = {}) {
  const plainObject = getPlainObject(_0x3b003b?.generationParams);
  return normalizeWan27Mode(plainObject.wan27_mode ?? _0x3b003b?.wan27_mode);
}
function normalizeKlingV3OmniMode(_0xd402d1) {
  const _0x444c49 = String(_0xd402d1 || "").trim().toLowerCase();
  if (_0x444c49 === "reference" || _0x444c49 === "edit") {
    return _0x444c49;
  } else {
    return "image";
  }
}
function getKlingV3OmniMode(_0x313f01 = {}) {
  const plainObject = getPlainObject(_0x313f01?.generationParams);
  return normalizeKlingV3OmniMode(plainObject.kling_v3_omni_mode ?? _0x313f01?.kling_v3_omni_mode);
}
function buildHappyHorseMediaPayload({
  prompt = "",
  mode = "auto",
  images = [],
  videos = [],
  videoEntries = [],
  assetVideoCount = 0,
  maxVideoSeconds = HAPPYHORSE_VIDEO_INPUT_MAX_SECONDS,
  supportsEdit = true
} = {}) {
  const _0x285726 = String(prompt || "").trim();
  if (!_0x285726) {
    return {
      ok: false,
      message: videoTaskText("validation.happyHorse.promptRequired")
    };
  }
  const _0x29a4e4 = Array.from(new Set((Array.isArray(images) ? images : []).map(_0x444721 => String(_0x444721 || "").trim()).filter(Boolean)));
  const _0x5eeb5d = Array.from(new Set((Array.isArray(videos) ? videos : []).map(_0x57992f => String(_0x57992f || "").trim()).filter(Boolean)));
  const happyHorseMode = normalizeHappyHorseMode(mode);
  const _0x25ded1 = _0x29a4e4.length > 0 || _0x5eeb5d.length > 0;
  const _0x15b244 = {
    ok: true,
    images: [],
    videos: [],
    inputUrls: [],
    mode: "auto"
  };
  const _0x63401b = assetVideoCount > 0 ? videoTaskText("validation.removePromptVideoRefs") : "";
  if (happyHorseMode === "auto") {
    if (_0x25ded1) {
      return {
        ok: false,
        message: videoTaskText("validation.happyHorse.chooseMode")
      };
    }
    return _0x15b244;
  }
  if (happyHorseMode === "image") {
    if (_0x5eeb5d.length > 0) {
      return {
        ok: false,
        message: videoTaskText("validation.imageModeRejectsVideo", {
          hint: _0x63401b
        })
      };
    }
    if (!_0x29a4e4[0]) {
      if (!_0x25ded1) {
        return _0x15b244;
      }
      return {
        ok: false,
        message: videoTaskText("validation.imageModeNeedsFirstFrame")
      };
    }
    return {
      ok: true,
      images: _0x29a4e4.slice(0, 1),
      videos: [],
      inputUrls: _0x29a4e4.slice(0, 1),
      mode: "image"
    };
  }
  if (happyHorseMode === "reference") {
    if (_0x5eeb5d.length > 0) {
      return {
        ok: false,
        message: videoTaskText("validation.referenceImageModeRejectsVideo", {
          hint: _0x63401b
        })
      };
    }
    if (_0x29a4e4.length <= 0) {
      if (!_0x25ded1) {
        return _0x15b244;
      }
      return {
        ok: false,
        message: videoTaskText("validation.referenceImageModeNeedsReference")
      };
    }
    const _0x3d3d33 = _0x29a4e4.slice(0, 9);
    return {
      ok: true,
      images: _0x3d3d33,
      videos: [],
      inputUrls: _0x3d3d33,
      mode: "reference"
    };
  }
  if (supportsEdit === false) {
    return {
      ok: false,
      message: videoTaskText("validation.happyHorse.editUnsupported")
    };
  }
  if (!_0x5eeb5d[0]) {
    if (!_0x25ded1) {
      return _0x15b244;
    }
    return {
      ok: false,
      message: videoTaskText("validation.videoEditNeedsVideo")
    };
  }
  const _0xbea94d = _0x5eeb5d[0];
  const _0x4c500a = (Array.isArray(videoEntries) ? videoEntries : []).find(_0xedcc1e => String(_0xedcc1e?.url || "").trim() === _0xbea94d) || {};
  const _0x1e0a0e = Number.isFinite(Number(maxVideoSeconds)) && Number(maxVideoSeconds) > 0 ? Number(maxVideoSeconds) : HAPPYHORSE_VIDEO_INPUT_MAX_SECONDS;
  if (normalizePositiveNumber(_0x4c500a.duration) > _0x1e0a0e) {
    return {
      ok: false,
      message: videoTaskText("validation.happyHorse.editVideoMaxSeconds", {
        seconds: _0x1e0a0e
      })
    };
  }
  return {
    ok: true,
    images: _0x29a4e4.slice(0, 5),
    videos: [_0xbea94d],
    inputUrls: _0x29a4e4.slice(0, 5),
    mode: "edit"
  };
}
function orderHappyHorseImageUrls({
  mode = "auto",
  images = [],
  slotUrls = {}
} = {}) {
  const _0x330c25 = [];
  const _0x4835ff = _0x1e0729 => {
    const _0x5044c2 = String(_0x1e0729 || "").trim();
    if (_0x5044c2 && !_0x330c25.includes(_0x5044c2)) {
      _0x330c25.push(_0x5044c2);
    }
  };
  const happyHorseMode = normalizeHappyHorseMode(mode);
  if (happyHorseMode === "image") {
    _0x4835ff(slotUrls.firstFrame);
  }
  if (happyHorseMode === "reference") {
    _0x4835ff(slotUrls.referenceImage);
  }
  if (happyHorseMode === "edit") {
    _0x4835ff(slotUrls.editRefImage);
  }
  (Array.isArray(images) ? images : []).forEach(_0x4835ff);
  return _0x330c25;
}
function buildWan27MediaPayload({
  mode = "image",
  images = [],
  videos = [],
  audios = [],
  videoEntries = [],
  audioEntries = [],
  assetVideoCount = 0
} = {}) {
  const _0x537d52 = _0x5d82bf => Array.from(new Set((Array.isArray(_0x5d82bf) ? _0x5d82bf : []).map(_0x35ec92 => String(_0x35ec92 || "").trim()).filter(Boolean)));
  const wan27Mode = normalizeWan27Mode(mode);
  const _0x3c35d0 = _0x537d52(images);
  const _0x5684d3 = _0x537d52(videos);
  const _0x4eeb06 = _0x537d52(audios);
  const _0x52131b = assetVideoCount > 0 ? videoTaskText("validation.removePromptVideoRefs") : "";
  const _0x5403c1 = (_0x41080d, _0x46df56) => (Array.isArray(_0x41080d) ? _0x41080d : []).find(_0x47133c => String(_0x47133c?.url || "").trim() === _0x46df56) || {};
  const _0x36a6fe = _0x53ea34 => {
    if (!_0x53ea34) {
      return null;
    }
    const _0x572ef3 = _0x5403c1(audioEntries, _0x53ea34);
    const positiveNumber = normalizePositiveNumber(_0x572ef3.duration);
    if (positiveNumber > 0 && (positiveNumber < WAN27_AUDIO_INPUT_MIN_SECONDS || positiveNumber > WAN27_AUDIO_INPUT_MAX_SECONDS)) {
      return videoTaskText("validation.wan27.audioDuration");
    }
    if (normalizePositiveNumber(_0x572ef3.sizeBytes) > WAN27_AUDIO_INPUT_MAX_BYTES) {
      return videoTaskText("validation.wan27.audioSize");
    }
    return null;
  };
  const _0x26b202 = _0x156e63 => normalizePositiveNumber(_0x5403c1(videoEntries, _0x156e63).duration);
  if (wan27Mode === "video") {
    if (_0x3c35d0.length > 0) {
      return {
        ok: false,
        message: videoTaskText("validation.videoExtendRejectsImage", {
          hint: _0x52131b
        })
      };
    }
    if (_0x4eeb06.length > 0) {
      return {
        ok: false,
        message: videoTaskText("validation.videoExtendRejectsAudio")
      };
    }
    if (!_0x5684d3[0]) {
      return {
        ok: true,
        images: [],
        videos: [],
        audios: [],
        inputUrls: []
      };
    }
    if (_0x26b202(_0x5684d3[0]) > WAN27_VIDEO_EXTEND_MAX_SECONDS) {
      return {
        ok: false,
        message: videoTaskText("validation.wan27.extendMaxSeconds")
      };
    }
    return {
      ok: true,
      images: [],
      videos: _0x5684d3.slice(0, 1),
      audios: [],
      inputUrls: []
    };
  }
  if (wan27Mode === "reference") {
    const _0x185507 = _0x3c35d0.slice(0, 1);
    const _0x2ab0cf = _0x5684d3.slice(0, 1);
    if (_0x185507.length <= 0 && _0x2ab0cf.length <= 0) {
      return {
        ok: false,
        message: videoTaskText("validation.referenceVideoNeedsMedia")
      };
    }
    if (_0x2ab0cf[0] && _0x26b202(_0x2ab0cf[0]) > WAN27_REFERENCE_VIDEO_MAX_SECONDS) {
      return {
        ok: false,
        message: videoTaskText("validation.wan27.referenceVideoMaxSeconds")
      };
    }
    const _0x2c98c7 = _0x4eeb06[0] || "";
    const _0x3b5148 = _0x36a6fe(_0x2c98c7);
    if (_0x3b5148) {
      return {
        ok: false,
        message: _0x3b5148
      };
    }
    if (_0x2c98c7 && _0x185507.length <= 0) {
      return {
        ok: false,
        message: videoTaskText("validation.referenceAudioNeedsImage")
      };
    }
    return {
      ok: true,
      images: _0x185507,
      videos: _0x2ab0cf,
      audios: _0x2c98c7 ? [_0x2c98c7] : [],
      inputUrls: _0x185507
    };
  }
  if (wan27Mode === "edit") {
    if (!_0x5684d3[0]) {
      return {
        ok: false,
        message: videoTaskText("validation.videoEditNeedsSourceVideo")
      };
    }
    if (_0x3c35d0.length > 0) {
      return {
        ok: false,
        message: videoTaskText("validation.videoEditRejectsImageUseReferenceVideo")
      };
    }
    if (_0x4eeb06.length > 0) {
      return {
        ok: false,
        message: videoTaskText("validation.videoEditRejectsAudio")
      };
    }
    const _0x22733e = _0x26b202(_0x5684d3[0]);
    if (_0x22733e > 0 && (_0x22733e < WAN27_EDIT_VIDEO_MIN_SECONDS || _0x22733e > WAN27_EDIT_VIDEO_MAX_SECONDS)) {
      return {
        ok: false,
        message: videoTaskText("validation.wan27.editVideoDuration")
      };
    }
    return {
      ok: true,
      images: [],
      videos: _0x5684d3.slice(0, 2),
      audios: [],
      inputUrls: []
    };
  }
  if (_0x5684d3.length > 0) {
    return {
      ok: false,
      message: videoTaskText("validation.imageModeRejectsVideo", {
        hint: _0x52131b
      })
    };
  }
  const _0x4b795b = _0x4eeb06[0] || "";
  const _0x49df94 = _0x36a6fe(_0x4b795b);
  if (_0x49df94) {
    return {
      ok: false,
      message: _0x49df94
    };
  }
  const _0x2eea02 = _0x3c35d0.slice(0, 2);
  return {
    ok: true,
    images: _0x2eea02,
    videos: [],
    audios: _0x4b795b ? [_0x4b795b] : [],
    inputUrls: _0x2eea02
  };
}
function buildKlingV3OmniMediaPayload({
  mode = "image",
  images = [],
  videos = [],
  videoEntries = [],
  assetVideoCount = 0
} = {}) {
  const _0xecdade = _0x371f79 => Array.from(new Set((Array.isArray(_0x371f79) ? _0x371f79 : []).map(_0x19a084 => String(_0x19a084 || "").trim()).filter(Boolean)));
  const klingV3OmniMode = normalizeKlingV3OmniMode(mode);
  const _0x1823a5 = _0xecdade(images);
  const _0x331f1e = _0xecdade(videos);
  const _0x30336a = assetVideoCount > 0 ? videoTaskText("validation.removePromptVideoRefs") : "";
  const _0x2ef8f7 = _0x44c599 => normalizePositiveNumber((Array.isArray(videoEntries) ? videoEntries : []).find(_0x71ee77 => String(_0x71ee77?.url || "").trim() === _0x44c599)?.duration);
  if (klingV3OmniMode === "reference") {
    const _0x3f2a39 = _0x1823a5.slice(0, 1);
    const _0x4cb639 = _0x331f1e.slice(0, 1);
    if (_0x3f2a39.length <= 0 && _0x4cb639.length <= 0) {
      return {
        ok: false,
        message: videoTaskText("validation.referenceVideoNeedsMedia")
      };
    }
    return {
      ok: true,
      images: _0x3f2a39,
      videos: _0x4cb639,
      audios: [],
      inputUrls: _0x3f2a39
    };
  }
  if (klingV3OmniMode === "edit") {
    if (!_0x331f1e[0]) {
      return {
        ok: false,
        message: videoTaskText("validation.videoEditNeedsSourceVideo")
      };
    }
    if (_0x1823a5.length > 0) {
      return {
        ok: false,
        message: videoTaskText("validation.videoEditRejectsImage")
      };
    }
    const _0x5e14fb = _0x2ef8f7(_0x331f1e[0]);
    if (_0x5e14fb > 0 && (_0x5e14fb < KLING_V3_OMNI_VIDEO_MIN_SECONDS || _0x5e14fb > KLING_V3_OMNI_EDIT_VIDEO_MAX_SECONDS)) {
      return {
        ok: false,
        message: videoTaskText("validation.klingV3Omni.editVideoDuration")
      };
    }
    return {
      ok: true,
      images: [],
      videos: _0x331f1e.slice(0, 1),
      audios: [],
      inputUrls: []
    };
  }
  if (_0x331f1e.length > 0) {
    return {
      ok: false,
      message: videoTaskText("validation.imageModeRejectsVideo", {
        hint: _0x30336a
      })
    };
  }
  return {
    ok: true,
    images: _0x1823a5.slice(0, 2),
    videos: [],
    audios: [],
    inputUrls: _0x1823a5.slice(0, 2)
  };
}
function replaceKlingO1PromptImageReferences(_0x556158, _0x10e449) {
  const _0x1a299b = Math.max(0, Math.trunc(Number(_0x10e449) || 0));
  if (_0x1a299b <= 0) {
    return String(_0x556158 || "");
  }
  return String(_0x556158 || "").replace(/@?图片\s*([1-9]\d*)/g, (_0x14f358, _0x171638) => {
    const int = Number.parseInt(String(_0x171638 || ""), 10);
    if (!Number.isFinite(int) || int < 1 || int > _0x1a299b) {
      return _0x14f358;
    }
    return "<<<image_" + int + ">>>";
  });
}
function buildKlingO1MediaPayload({
  prompt = "",
  images = [],
  videos = [],
  videoEntries = [],
  videoRole = "",
  hasEditVideo = false,
  hasFeatureVideo = false
} = {}) {
  const _0x591ea8 = _0x2e29c8 => Array.from(new Set((Array.isArray(_0x2e29c8) ? _0x2e29c8 : []).map(_0x375724 => String(_0x375724 || "").trim()).filter(Boolean)));
  const _0x4f1563 = _0x591ea8(images);
  const _0x2d0e96 = _0x591ea8(videos);
  const _0x569b4c = String(videoRole || "").trim() === "feature" ? "feature" : "base";
  const _0x269ec5 = _0x2f680f => normalizePositiveNumber((Array.isArray(videoEntries) ? videoEntries : []).find(_0x2d888e => String(_0x2d888e?.url || "").trim() === _0x2f680f)?.duration);
  if (hasEditVideo && hasFeatureVideo) {
    return {
      ok: false,
      message: videoTaskText("validation.klingO1.editAndFeatureExclusive")
    };
  }
  if (_0x2d0e96.length > 1) {
    return {
      ok: false,
      message: videoTaskText("validation.klingO1.onlyOneVideo")
    };
  }
  const _0x8ac1eb = _0x2d0e96[0] || "";
  if (_0x8ac1eb) {
    const _0x631d03 = _0x269ec5(_0x8ac1eb);
    if (_0x631d03 > 0 && (_0x631d03 < KLING_O1_VIDEO_MIN_SECONDS || _0x631d03 > KLING_O1_VIDEO_MAX_SECONDS)) {
      return {
        ok: false,
        message: videoTaskText("validation.klingO1.referenceVideoDuration")
      };
    }
    if (_0x569b4c === "base") {
      if (_0x4f1563.length > 0) {
        return {
          ok: false,
          message: videoTaskText("validation.klingO1.editVideoRejectsImage")
        };
      }
      return {
        ok: true,
        prompt: replaceKlingO1PromptImageReferences(prompt, 0),
        images: [],
        videos: [_0x8ac1eb],
        inputUrls: [],
        videoRole: "base"
      };
    }
    if (_0x4f1563.length > 1) {
      return {
        ok: false,
        message: videoTaskText("validation.klingO1.featureVideoMaxOneImage")
      };
    }
    const _0x274d1a = _0x4f1563.slice(0, 1);
    return {
      ok: true,
      prompt: replaceKlingO1PromptImageReferences(prompt, _0x274d1a.length),
      images: _0x274d1a,
      videos: [_0x8ac1eb],
      inputUrls: _0x274d1a,
      videoRole: "feature"
    };
  }
  const _0x2d1476 = _0x4f1563.slice(0, 2);
  return {
    ok: true,
    prompt: replaceKlingO1PromptImageReferences(prompt, _0x2d1476.length),
    images: _0x2d1476,
    videos: [],
    inputUrls: _0x2d1476,
    videoRole: ""
  };
}
function failure(_0x1b6e17) {
  return {
    ok: false,
    message: String(_0x1b6e17 || "").trim(),
    payload: null
  };
}
function success(_0x3d12b5) {
  return {
    ok: true,
    message: "",
    payload: _0x3d12b5
  };
}
export function validateModelApiVideoPrompt({
  model = "",
  provider = "",
  prompt = ""
} = {}) {
  if (isHappyHorseModelApiVideo(model, provider) && !String(prompt || "").trim()) {
    return failure(videoTaskText("validation.happyHorse.promptRequired"));
  }
  return {
    ok: true,
    message: ""
  };
}
export function compileModelApiVideoSubmit({
  payload = {},
  model = "",
  provider = "",
  nodeData = {},
  modelExecution = null,
  inputMaterials = {},
  assetInputRefs = [],
  assetVideoCount = 0,
  inEdges = [],
  nodes = {}
} = {}) {
  const modelManifest = modelExecution?.modelManifest || null;
  const {
    images: images,
    imageRefs: imageRefs,
    imageEntries: imageEntries,
    videos: videos,
    videoRefs: videoRefs,
    videoEntries: videoEntries,
    audios: audios,
    audioEntries: audioEntries,
    providerAssetRefs: providerAssetRefs
  } = resolveModelApiVideoInputMaterials({
    inputMaterials: inputMaterials,
    modelManifest: modelManifest,
    nodeData: nodeData
  });
  const response_3338b6 = validateModelMediaInputLimits({
    inputSlots: modelManifest?.inputSlots || null,
    outputDurationSeconds: payload.generationParams?.duration ?? nodeData.generationParams?.duration ?? 0,
    images: images,
    imageEntries: imageEntries,
    videos: videos,
    audios: audios,
    videoEntries: videoEntries,
    audioEntries: audioEntries
  });
  if (!response_3338b6.ok) {
    const _0x120ead = String(response_3338b6?.code || "").trim();
    return failure(_0x120ead ? videoTaskText("validation.mediaInputLimits." + _0x120ead, {
      min: response_3338b6.min,
      max: response_3338b6.max,
      actual: response_3338b6.actual,
      allowed: response_3338b6.allowed
    }) : "");
  }
  applyVideoNodeAdaptiveAspectRatio(payload, {
    inEdges: inEdges,
    nodes: nodes,
    nodeData: nodeData,
    provider: provider,
    model: model,
    modelManifest: modelManifest
  });
  const fixedInputSlotConfigFromManifest = getFixedInputSlotConfigFromManifest(nodeData || {});
  if (isHappyHorseModelApiVideo(model, provider)) {
    const happyHorseMode = getHappyHorseMode(nodeData);
    const videoInputUrlsByFixedImageSlot = buildVideoInputUrlsByFixedImageSlot({
      fixedInputConfig: fixedInputSlotConfigFromManifest,
      imageRefs: imageRefs,
      assetInputRefs: assetInputRefs
    });
    const happyHorseMediaPayload = buildHappyHorseMediaPayload({
      prompt: payload.prompt,
      mode: happyHorseMode,
      images: orderHappyHorseImageUrls({
        mode: happyHorseMode,
        images: images,
        slotUrls: videoInputUrlsByFixedImageSlot
      }),
      videos: videos,
      videoEntries: videoEntries,
      assetVideoCount: assetVideoCount,
      maxVideoSeconds: getModelApiVideoMaxInputVideoSeconds(model, provider, HAPPYHORSE_VIDEO_INPUT_MAX_SECONDS),
      supportsEdit: supportsHappyHorseModelApiVideoEdit(model, provider)
    });
    if (!happyHorseMediaPayload.ok) {
      return failure(happyHorseMediaPayload.message);
    }
    payload.generationParams = {
      ...payload.generationParams,
      happyhorse_mode: happyHorseMediaPayload.mode || happyHorseMode
    };
    payload.images = happyHorseMediaPayload.images;
    payload.videos = happyHorseMediaPayload.videos;
    payload.audios = [];
    payload.inputUrls = happyHorseMediaPayload.inputUrls;
    return success(payload);
  }
  if (isWan27ModelApiVideo(model, provider)) {
    const wan27Mode = getWan27Mode(nodeData);
    const videoInputUrlsByFixedKindSlot = buildVideoInputUrlsByFixedKindSlot({
      fixedInputConfig: fixedInputSlotConfigFromManifest,
      refs: videoRefs,
      assetInputRefs: assetInputRefs,
      kind: "video"
    });
    const _0xbe1ba0 = [];
    const _0x47af04 = _0x456979 => {
      const _0x3ec6fb = String(_0x456979 || "").trim();
      if (_0x3ec6fb && !_0xbe1ba0.includes(_0x3ec6fb)) {
        _0xbe1ba0.push(_0x3ec6fb);
      }
    };
    if (wan27Mode === "video") {
      _0x47af04(videoInputUrlsByFixedKindSlot.sourceVideo);
    }
    if (wan27Mode === "reference") {
      _0x47af04(videoInputUrlsByFixedKindSlot.referenceVideo);
    }
    if (wan27Mode === "edit") {
      _0x47af04(videoInputUrlsByFixedKindSlot.originalVideo);
      _0x47af04(videoInputUrlsByFixedKindSlot.referenceVideo);
    }
    videos.forEach(_0x47af04);
    const wan27MediaPayload = buildWan27MediaPayload({
      mode: wan27Mode,
      images: images,
      videos: _0xbe1ba0,
      audios: audios,
      videoEntries: videoEntries,
      audioEntries: audioEntries,
      assetVideoCount: assetVideoCount
    });
    if (!wan27MediaPayload.ok) {
      return failure(wan27MediaPayload.message);
    }
    payload.generationParams = {
      ...payload.generationParams,
      wan27_mode: wan27Mode
    };
    payload.images = wan27MediaPayload.images;
    payload.videos = wan27MediaPayload.videos;
    payload.audios = wan27MediaPayload.audios;
    payload.inputUrls = wan27MediaPayload.inputUrls;
    if (wan27Mode === "image" || wan27Mode === "reference") {
      const videoInputUrlsByFixedImageSlot = buildVideoInputUrlsByFixedImageSlot({
        fixedInputConfig: fixedInputSlotConfigFromManifest,
        imageRefs: imageRefs,
        assetInputRefs: assetInputRefs
      });
      if (Object.keys(videoInputUrlsByFixedImageSlot).length > 0) {
        payload.inputUrlsBySlot = videoInputUrlsByFixedImageSlot;
      }
    }
    return success(payload);
  }
  if (isCanonicalProviderModel(model, provider, APIMART_KLING_V3_OMNI_MODEL_ID)) {
    const klingV3OmniMode = getKlingV3OmniMode(nodeData);
    const videoInputUrlsByFixedImageSlot = buildVideoInputUrlsByFixedImageSlot({
      fixedInputConfig: fixedInputSlotConfigFromManifest,
      imageRefs: imageRefs,
      assetInputRefs: assetInputRefs
    });
    const _0x500283 = [];
    const _0x5b4b49 = _0x52592f => {
      const _0xb1017f = String(_0x52592f || "").trim();
      if (_0xb1017f && !_0x500283.includes(_0xb1017f)) {
        _0x500283.push(_0xb1017f);
      }
    };
    if (klingV3OmniMode === "image") {
      _0x5b4b49(videoInputUrlsByFixedImageSlot.firstFrame);
      _0x5b4b49(videoInputUrlsByFixedImageSlot.lastFrame);
    }
    if (klingV3OmniMode === "reference") {
      _0x5b4b49(videoInputUrlsByFixedImageSlot.referenceImage);
    }
    images.forEach(_0x5b4b49);
    const videoInputUrlsByFixedKindSlot = buildVideoInputUrlsByFixedKindSlot({
      fixedInputConfig: fixedInputSlotConfigFromManifest,
      refs: videoRefs,
      assetInputRefs: assetInputRefs,
      kind: "video"
    });
    const _0x15fffa = [];
    const _0x590ab4 = _0x1b2996 => {
      const _0x36c31a = String(_0x1b2996 || "").trim();
      if (_0x36c31a && !_0x15fffa.includes(_0x36c31a)) {
        _0x15fffa.push(_0x36c31a);
      }
    };
    if (klingV3OmniMode === "reference") {
      _0x590ab4(videoInputUrlsByFixedKindSlot.referenceVideo);
    }
    if (klingV3OmniMode === "edit") {
      _0x590ab4(videoInputUrlsByFixedKindSlot.editVideo);
    }
    videos.forEach(_0x590ab4);
    const klingV3OmniMediaPayload = buildKlingV3OmniMediaPayload({
      mode: klingV3OmniMode,
      images: _0x500283,
      videos: _0x15fffa,
      videoEntries: videoEntries,
      assetVideoCount: assetVideoCount
    });
    if (!klingV3OmniMediaPayload.ok) {
      return failure(klingV3OmniMediaPayload.message);
    }
    payload.generationParams = {
      ...payload.generationParams,
      kling_v3_omni_mode: klingV3OmniMode
    };
    payload.images = klingV3OmniMediaPayload.images;
    payload.videos = klingV3OmniMediaPayload.videos;
    payload.audios = [];
    payload.inputUrls = klingV3OmniMediaPayload.inputUrls;
    if (klingV3OmniMode === "image" || klingV3OmniMode === "reference") {
      const _0x277ed6 = {};
      if (klingV3OmniMode === "image") {
        if (videoInputUrlsByFixedImageSlot.firstFrame) {
          _0x277ed6.firstFrame = videoInputUrlsByFixedImageSlot.firstFrame;
        }
        if (videoInputUrlsByFixedImageSlot.lastFrame) {
          _0x277ed6.lastFrame = videoInputUrlsByFixedImageSlot.lastFrame;
        }
      } else if (videoInputUrlsByFixedImageSlot.referenceImage) {
        _0x277ed6.referenceImage = videoInputUrlsByFixedImageSlot.referenceImage;
      }
      if (Object.keys(_0x277ed6).length > 0) {
        payload.inputUrlsBySlot = _0x277ed6;
      }
    }
    return success(payload);
  }
  if (isCanonicalProviderModel(model, provider, APIMART_KLING_O1_MODEL_ID)) {
    const videoInputUrlsByFixedImageSlot = buildVideoInputUrlsByFixedImageSlot({
      fixedInputConfig: fixedInputSlotConfigFromManifest,
      imageRefs: imageRefs,
      assetInputRefs: assetInputRefs
    });
    const _0x54239b = [];
    const _0x348a14 = _0x361901 => {
      const _0x12499c = String(_0x361901 || "").trim();
      if (_0x12499c && !_0x54239b.includes(_0x12499c)) {
        _0x54239b.push(_0x12499c);
      }
    };
    _0x348a14(videoInputUrlsByFixedImageSlot.referenceImage);
    images.forEach(_0x348a14);
    const videoInputUrlsByFixedKindSlot = buildVideoInputUrlsByFixedKindSlot({
      fixedInputConfig: fixedInputSlotConfigFromManifest,
      refs: videoRefs,
      assetInputRefs: assetInputRefs,
      kind: "video"
    });
    const _0x51317d = Boolean(videoInputUrlsByFixedKindSlot.editVideo);
    const _0x18f3b3 = Boolean(videoInputUrlsByFixedKindSlot.featureReferenceVideo);
    const _0x3f835a = [];
    const _0x38926c = _0x235543 => {
      const _0x21bbd3 = String(_0x235543 || "").trim();
      if (_0x21bbd3 && !_0x3f835a.includes(_0x21bbd3)) {
        _0x3f835a.push(_0x21bbd3);
      }
    };
    _0x38926c(videoInputUrlsByFixedKindSlot.editVideo);
    _0x38926c(videoInputUrlsByFixedKindSlot.featureReferenceVideo);
    videos.forEach(_0x38926c);
    const klingO1MediaPayload = buildKlingO1MediaPayload({
      prompt: payload.prompt,
      images: _0x54239b,
      videos: _0x3f835a,
      videoEntries: videoEntries,
      videoRole: _0x18f3b3 ? "feature" : "base",
      hasEditVideo: _0x51317d,
      hasFeatureVideo: _0x18f3b3
    });
    if (!klingO1MediaPayload.ok) {
      return failure(klingO1MediaPayload.message);
    }
    payload.prompt = klingO1MediaPayload.prompt;
    payload.images = klingO1MediaPayload.images;
    payload.videos = klingO1MediaPayload.videos;
    payload.audios = [];
    payload.inputUrls = klingO1MediaPayload.inputUrls;
    if (klingO1MediaPayload.videoRole) {
      payload.klingO1VideoRole = klingO1MediaPayload.videoRole;
    } else {
      delete payload.klingO1VideoRole;
    }
    return success(payload);
  }
  payload.images = images;
  payload.videos = videos;
  payload.audios = audios;
  payload.inputUrls = images;
  if (providerAssetRefs.length > 0) {
    payload.providerAssetRefs = providerAssetRefs;
  }
  const videoInputUrlsByFixedImageSlot = buildVideoInputUrlsByFixedImageSlot({
    fixedInputConfig: fixedInputSlotConfigFromManifest,
    imageRefs: imageRefs,
    assetInputRefs: assetInputRefs
  });
  if (Object.keys(videoInputUrlsByFixedImageSlot).length > 0) {
    payload.inputUrlsBySlot = videoInputUrlsByFixedImageSlot;
  }
  const missingManifestInputRequirement = getMissingManifestInputRequirement({
    inputSlots: modelManifest?.inputSlots || null,
    inputCounts: {
      text: String(payload.prompt || "").trim() ? 1 : 0,
      image: payload.images.length,
      video: payload.videos.length,
      audio: payload.audios.length
    }
  });
  if (missingManifestInputRequirement) {
    return failure(t("modelInputPolicy.required", {
      min: missingManifestInputRequirement.required,
      type: t("modelInputPolicy.inputKinds." + missingManifestInputRequirement.kind)
    }));
  }
  return success(payload);
}
