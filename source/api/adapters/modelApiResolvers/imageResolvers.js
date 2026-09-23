import { normalizeRatioLabelText, parseRatioLabel, resolveProviderRatioPayload } from "../../imageRatioPolicy.js";
import { isRunningHubModelWithoutImageSizeParam, normalizeImageSizeForProviderModel, shouldOmitImageSizeParam } from "../../../src/modules/imageModelCapabilities.js";
import { NANO_BANANA_FAMILIES, getNanoBananaAllowedRatioLabels, normalizeNanoBananaRatioForFamily, resolveNanoBananaSelectionFromModel } from "../../../src/modules/nanoBananaModeRules.js";
import { resolveModelExecution } from "../../../src/manifests/index.js";
import { normalizeInputUrlsBySlot, normalizeInputUrlsBySlot as normalizeInputUrlsBySlot2, stripPrefix } from "./sharedResolverUtils.js";
const PPIO_MIN_PIXELS = 3686400;
const PPIO_MAX_PIXELS = 10404496;
const PPIO_MIN_RATIO = 1 / 16;
const PPIO_MAX_RATIO = 16;
const PPIO_ALIGN_STEP = 64;
const PPIO_DEFAULT_SIZE = "2048x2048";
const PPIO_DEFAULT_QUALITY = "2K";
const PPIO_DEFAULT_RATIO = "1:1";
const PPIO_QUALITY_PIXEL_MAP = Object.freeze({
  "1K": 1048576,
  "2K": 4194304,
  "3K": 6553600,
  "4K": 8294400
});
const PPIO_RATIO_OPTIONS = Object.freeze([Object.freeze({
  label: "1:1",
  w: 1,
  h: 1
}), Object.freeze({
  label: "9:16",
  w: 9,
  h: 16
}), Object.freeze({
  label: "16:9",
  w: 16,
  h: 9
}), Object.freeze({
  label: "3:4",
  w: 3,
  h: 4
}), Object.freeze({
  label: "4:3",
  w: 4,
  h: 3
}), Object.freeze({
  label: "3:2",
  w: 3,
  h: 2
}), Object.freeze({
  label: "2:3",
  w: 2,
  h: 3
}), Object.freeze({
  label: "5:4",
  w: 5,
  h: 4
}), Object.freeze({
  label: "4:5",
  w: 4,
  h: 5
}), Object.freeze({
  label: "21:9",
  w: 21,
  h: 9
})]);
const PPIO_RATIO_LABEL_SET = new Set(PPIO_RATIO_OPTIONS.map(_0x3a29cc => _0x3a29cc.label));
const RUNNINGHUB_MODEL_DIMENSION_MIN = 512;
const RUNNINGHUB_MODEL_DIMENSION_MAX = 8192;
const RUNNINGHUB_MODEL_DIMENSION_ALIGN = 8;
const RUNNINGHUB_MODEL_DEFAULT_QUALITY = "2K";
const RUNNINGHUB_MODEL_DEFAULT_RATIO = "1:1";
const RUNNINGHUB_MODEL_QUALITY_PIXEL_MAP = Object.freeze({
  "1K": 1048576,
  "2K": 4194304,
  "3K": 6553600,
  "4K": 8294400
});
const RUNNINGHUB_MODEL_RATIO_LIST = Object.freeze(["1:1", "9:16", "16:9", "3:4", "4:3", "3:2", "2:3", "5:4", "4:5", "21:9"]);
const RUNNINGHUB_MODEL_RATIO_SET = new Set(RUNNINGHUB_MODEL_RATIO_LIST);
export function normalizeApimartGptImage2Resolution(_0x53e526) {
  const _0x336467 = String(_0x53e526 || "").trim().toUpperCase();
  if (_0x336467 === "1K" || _0x336467 === "2K" || _0x336467 === "4K") {
    return _0x336467.toLowerCase();
  }
  return "2k";
}
export function normalizeApimartNanoBanana2Resolution(_0x47d7f3) {
  const _0x3bda88 = String(_0x47d7f3 || "").trim().toUpperCase();
  if (_0x3bda88 === "1K" || _0x3bda88 === "2K" || _0x3bda88 === "4K") {
    return _0x3bda88;
  }
  return "2K";
}
export function apimartGptImage2Image({
  currentBody: _0x41aafb,
  payload: _0x1afbf4
}) {
  return {
    ..._0x41aafb,
    resolution: normalizeApimartGptImage2Resolution(_0x41aafb.resolution || _0x1afbf4.imageSize)
  };
}
function hasApimartGrokImagineImageInput(_0x35f20c = []) {
  return Array.isArray(_0x35f20c) && _0x35f20c.some(_0x69ad06 => String(_0x69ad06 || "").trim());
}
export function apimartGrokImagineImage({
  currentBody = {},
  finalUrls = []
}) {
  const _0x8b2cd7 = Array.isArray(finalUrls) ? String(finalUrls[0] || "").trim() : "";
  const _0x3826a9 = {
    ...currentBody,
    model: _0x8b2cd7 ? "grok-imagine-1.5-edit-apimart" : "grok-imagine-1.5-apimart"
  };
  delete _0x3826a9.image_urls;
  if (_0x8b2cd7) {
    _0x3826a9.image_url = _0x8b2cd7;
  } else {
    delete _0x3826a9.image_url;
  }
  return _0x3826a9;
}
export function apimartGrokImagineImageEndpoint({
  cfg: _0x3fb302,
  executionManifest: _0x214991,
  finalUrls = []
}) {
  const _0x1be383 = String(_0x3fb302?.apiUrl || "").replace(/\/+$/, "");
  const _0x1b12cb = hasApimartGrokImagineImageInput(finalUrls) ? "/v1/images/edits" : String(_0x214991?.endpoint || "/v1/images/generations").trim();
  return "" + _0x1be383 + (_0x1b12cb || "/v1/images/generations");
}
function inferGeminiImageMimeType(_0x5455b0) {
  let _0xe475a0 = "";
  try {
    const uRL = new URL(String(_0x5455b0 || ""));
    if (uRL.protocol !== "https:" && uRL.protocol !== "http:") {
      throw new Error("unsupported protocol");
    }
    _0xe475a0 = uRL.pathname.toLowerCase();
  } catch {
    throw new Error("Gemini image input upload did not return a public URL");
  }
  if (/\.jpe?g$/.test(_0xe475a0)) {
    return "image/jpeg";
  }
  if (/\.webp$/.test(_0xe475a0)) {
    return "image/webp";
  }
  if (/\.gif$/.test(_0xe475a0)) {
    return "image/gif";
  }
  if (/\.avif$/.test(_0xe475a0)) {
    return "image/avif";
  }
  return "image/png";
}
export async function customProviderGeminiImage({
  currentBody = {},
  finalPrompt = "",
  finalUrls = []
}) {
  const _0x1121e3 = String(currentBody.prompt || finalPrompt || "").trim();
  const _0x13e817 = currentBody.generationConfig && typeof currentBody.generationConfig === "object" && !Array.isArray(currentBody.generationConfig) ? currentBody.generationConfig : {};
  const _0x49eefb = {
    ...currentBody
  };
  delete _0x49eefb.model;
  delete _0x49eefb.prompt;
  const _0x3b9817 = [{
    text: _0x1121e3
  }];
  const _0x33ce4d = Array.isArray(finalUrls) ? finalUrls.map(_0x30278b => String(_0x30278b || "").trim()).filter(Boolean) : [];
  for (const _0x5560de of _0x33ce4d) {
    _0x3b9817.push({
      file_data: {
        mime_type: inferGeminiImageMimeType(_0x5560de),
        file_uri: _0x5560de
      }
    });
  }
  _0x49eefb.contents = [{
    role: "user",
    parts: _0x3b9817
  }];
  _0x49eefb.generationConfig = {
    ..._0x13e817,
    responseModalities: ["IMAGE"]
  };
  return _0x49eefb;
}
export function customProviderGeminiImageEndpoint({
  cfg: _0x2f65fb,
  executionManifest: _0x5460e3,
  modelToken: _0x1bd637
}) {
  const _0x6cdac1 = String(_0x5460e3?.endpoint || "").trim();
  if (!/^\/v1(?:alpha|beta)?\/models\/\{model\}:generateContent$/.test(_0x6cdac1)) {
    throw new Error("Invalid custom provider Gemini image endpoint template");
  }
  const _0x2a5d9b = String(_0x1bd637 || "").trim();
  if (!_0x2a5d9b) {
    throw new Error("Missing custom provider Gemini image model");
  }
  let _0x2800a2;
  try {
    _0x2800a2 = new URL(String(_0x2f65fb?.apiUrl || ""));
  } catch {
    throw new Error("Invalid custom provider Gemini image base URL");
  }
  if (_0x2800a2.protocol !== "https:" && _0x2800a2.protocol !== "http:") {
    throw new Error("Invalid custom provider Gemini image base URL protocol");
  }
  const _0x5bf0fb = _0x6cdac1.replace("{model}", encodeURIComponent(_0x2a5d9b));
  return new URL(_0x5bf0fb, _0x2800a2.origin).toString();
}
const APIMART_MIDJOURNEY_MODEL_OPTIONS = Object.freeze({
  "v8.2": Object.freeze({
    version: "8.2",
    niji: false
  }),
  "8.2": Object.freeze({
    version: "8.2",
    niji: false
  }),
  "v8.1": Object.freeze({
    version: "8.1",
    niji: false
  }),
  "8.1": Object.freeze({
    version: "8.1",
    niji: false
  }),
  v7: Object.freeze({
    version: "7",
    niji: false
  }),
  "7": Object.freeze({
    version: "7",
    niji: false
  }),
  "v6.1": Object.freeze({
    version: "6.1",
    niji: false
  }),
  "6.1": Object.freeze({
    version: "6.1",
    niji: false
  }),
  "v5.2": Object.freeze({
    version: "5.2",
    niji: false
  }),
  "5.2": Object.freeze({
    version: "5.2",
    niji: false
  }),
  "v5.1": Object.freeze({
    version: "5.1",
    niji: false
  }),
  "5.1": Object.freeze({
    version: "5.1",
    niji: false
  }),
  niji7: Object.freeze({
    version: "7",
    niji: true
  }),
  "niji-7": Object.freeze({
    version: "7",
    niji: true
  }),
  "niji 7": Object.freeze({
    version: "7",
    niji: true
  }),
  niji6: Object.freeze({
    version: "6",
    niji: true
  }),
  "niji-6": Object.freeze({
    version: "6",
    niji: true
  }),
  "niji 6": Object.freeze({
    version: "6",
    niji: true
  })
});
function resolveApimartMidjourneyModel(_0x81c5a0 = {}) {
  const mjModel = _0x81c5a0.mjModel || _0x81c5a0.midjourneyModel || _0x81c5a0.version || _0x81c5a0.generationParams?.mjModel || "v8.2";
  const _0x5d3aff = String(mjModel || "").trim().toLowerCase();
  return APIMART_MIDJOURNEY_MODEL_OPTIONS[_0x5d3aff] || APIMART_MIDJOURNEY_MODEL_OPTIONS["v8.2"];
}
function normalizeApimartMidjourneyNumber(_0x81954f, {
  integer = false
} = {}) {
  const _0x389161 = String(_0x81954f ?? "").trim();
  if (!_0x389161 || _0x389161.toLowerCase() === "auto" || _0x389161.toLowerCase() === "none") {
    return undefined;
  }
  const _0x4b28ba = Number(_0x389161);
  if (!Number.isFinite(_0x4b28ba)) {
    return undefined;
  }
  if (integer) {
    return Math.trunc(_0x4b28ba);
  } else {
    return _0x4b28ba;
  }
}
function normalizeApimartMidjourneyBoolean(_0x1b1646) {
  if (_0x1b1646 === true || _0x1b1646 === false) {
    return _0x1b1646;
  }
  const _0x2a4249 = String(_0x1b1646 ?? "").trim().toLowerCase();
  if (!_0x2a4249) {
    return false;
  }
  return _0x2a4249 === "true" || _0x2a4249 === "1" || _0x2a4249 === "yes";
}
function omitApimartMidjourneyAdaptiveSize(_0x3de861) {
  const _0x5ad63e = String(_0x3de861 || "").trim();
  const _0x596ce6 = _0x5ad63e.toLowerCase();
  return !_0x5ad63e || _0x5ad63e === "自适应" || _0x596ce6 === "auto" || _0x596ce6 === "adaptive" || _0x596ce6 === "default";
}
function assignApimartMidjourneyNumber(_0x5aed17, _0x30e6a9, _0x305b3c, _0x4d58cd = {}) {
  const apimartMidjourneyNumber = normalizeApimartMidjourneyNumber(_0x305b3c, _0x4d58cd);
  if (apimartMidjourneyNumber !== undefined) {
    _0x5aed17[_0x30e6a9] = apimartMidjourneyNumber;
  }
}
function assignApimartMidjourneyBoolean(_0x508528, _0x3c96b8, _0x509ea7) {
  if (normalizeApimartMidjourneyBoolean(_0x509ea7)) {
    _0x508528[_0x3c96b8] = true;
  }
}
export function apimartMidjourneyImage({
  currentBody = {},
  payload = {},
  finalPrompt: _0x7fdd8c,
  finalUrls = [],
  finalUrlsBySlot = {}
}) {
  const apimartMidjourneyModel = resolveApimartMidjourneyModel(payload);
  const inputUrlsBySlot = normalizeInputUrlsBySlot(finalUrlsBySlot);
  const _0x10f2cc = Object.keys(inputUrlsBySlot).length > 0;
  const _0x442feb = [];
  if (inputUrlsBySlot.imageUrl) {
    _0x442feb.push(inputUrlsBySlot.imageUrl);
  } else if (!_0x10f2cc && Array.isArray(finalUrls)) {
    finalUrls.map(_0x3e3c55 => String(_0x3e3c55 || "").trim()).filter(Boolean).forEach(_0x594867 => {
      if (!_0x442feb.includes(_0x594867)) {
        _0x442feb.push(_0x594867);
      }
    });
  }
  const _0x45bfc9 = {
    prompt: _0x7fdd8c || currentBody.prompt || "",
    version: apimartMidjourneyModel.version,
    ...(apimartMidjourneyModel.niji ? {
      niji: true
    } : {})
  };
  if (!omitApimartMidjourneyAdaptiveSize(currentBody.size)) {
    _0x45bfc9.size = currentBody.size;
  }
  const _0x5924a7 = String(currentBody.speed || payload.speed || "").trim().toLowerCase();
  if (_0x5924a7 === "relax" || _0x5924a7 === "fast" || _0x5924a7 === "turbo") {
    _0x45bfc9.speed = _0x5924a7;
  }
  const _0x36118a = String(currentBody.quality || payload.quality || "1").trim();
  if (_0x36118a) {
    _0x45bfc9.quality = _0x36118a;
  }
  if (_0x442feb.length > 0) {
    _0x45bfc9.image_urls = _0x442feb;
  }
  if (inputUrlsBySlot.cref) {
    _0x45bfc9.cref = inputUrlsBySlot.cref;
  }
  if (inputUrlsBySlot.sref) {
    _0x45bfc9.sref = inputUrlsBySlot.sref;
  }
  if (inputUrlsBySlot.dref) {
    _0x45bfc9.dref = inputUrlsBySlot.dref;
  }
  assignApimartMidjourneyNumber(_0x45bfc9, "seed", currentBody.seed, {
    integer: true
  });
  if (currentBody.negative_prompt) {
    _0x45bfc9.negative_prompt = String(currentBody.negative_prompt).trim();
  }
  assignApimartMidjourneyNumber(_0x45bfc9, "stylize", currentBody.stylize, {
    integer: true
  });
  assignApimartMidjourneyNumber(_0x45bfc9, "chaos", currentBody.chaos, {
    integer: true
  });
  assignApimartMidjourneyNumber(_0x45bfc9, "weird", currentBody.weird, {
    integer: true
  });
  if (_0x442feb.length > 0) {
    assignApimartMidjourneyNumber(_0x45bfc9, "iw", currentBody.iw);
  }
  if (inputUrlsBySlot.cref) {
    assignApimartMidjourneyNumber(_0x45bfc9, "cw", currentBody.cw, {
      integer: true
    });
  }
  if (inputUrlsBySlot.sref) {
    assignApimartMidjourneyNumber(_0x45bfc9, "sw", currentBody.sw, {
      integer: true
    });
  }
  if (inputUrlsBySlot.dref) {
    assignApimartMidjourneyNumber(_0x45bfc9, "dw", currentBody.dw);
  }
  const niji = !apimartMidjourneyModel.niji && (apimartMidjourneyModel.version === "6.1" || apimartMidjourneyModel.version === "5.2" || apimartMidjourneyModel.version === "5.1") || apimartMidjourneyModel.niji && apimartMidjourneyModel.version === "6";
  if (niji) {
    assignApimartMidjourneyNumber(_0x45bfc9, "stop", currentBody.stop, {
      integer: true
    });
  }
  assignApimartMidjourneyBoolean(_0x45bfc9, "tile", currentBody.tile);
  assignApimartMidjourneyBoolean(_0x45bfc9, "raw", currentBody.raw);
  if (apimartMidjourneyModel.version === "8.2" || apimartMidjourneyModel.version === "8.1" || apimartMidjourneyModel.version === "7") {
    assignApimartMidjourneyBoolean(_0x45bfc9, "draft", currentBody.draft);
  }
  if (apimartMidjourneyModel.version === "8.2" || apimartMidjourneyModel.version === "8.1") {
    assignApimartMidjourneyBoolean(_0x45bfc9, "hd", currentBody.hd);
  }
  if (currentBody.extra) {
    _0x45bfc9.extra = String(currentBody.extra).trim();
  }
  return _0x45bfc9;
}
function pickClosestPpioRatio(_0x7b59b5, _0x42d435) {
  const _0x46ad21 = Number(_0x7b59b5 || 1) / Number(_0x42d435 || 1);
  let _0x5cf5da = PPIO_RATIO_OPTIONS[0];
  let POSITIVE_INFINITY = Number.POSITIVE_INFINITY;
  for (const _0x25e523 of PPIO_RATIO_OPTIONS) {
    const _0x2020fe = Math.abs(_0x25e523.w / _0x25e523.h - _0x46ad21);
    if (_0x2020fe < POSITIVE_INFINITY) {
      POSITIVE_INFINITY = _0x2020fe;
      _0x5cf5da = _0x25e523;
    }
  }
  return _0x5cf5da.label;
}
function normalizePpioQuality(_0x3b079f) {
  const _0x301b8b = String(_0x3b079f || "").trim().toUpperCase();
  if (PPIO_QUALITY_PIXEL_MAP[_0x301b8b]) {
    return _0x301b8b;
  } else {
    return PPIO_DEFAULT_QUALITY;
  }
}
function normalizePpioAspectRatioLabel(_0x1d3bad) {
  const _0x439768 = String(_0x1d3bad || "").trim();
  if (!_0x439768) {
    return PPIO_DEFAULT_RATIO;
  }
  const ratioLabelText = normalizeRatioLabelText(_0x439768);
  const _0x416b5b = ratioLabelText.toLowerCase();
  if (_0x416b5b === "auto" || _0x416b5b === "adaptive" || ratioLabelText === "自适应" || ratioLabelText === "默认") {
    return PPIO_DEFAULT_RATIO;
  }
  if (!ratioLabelText.includes(":")) {
    return PPIO_DEFAULT_RATIO;
  }
  const [_0x156dcc, _0x44082a] = ratioLabelText.split(":");
  const float = Number.parseFloat(_0x156dcc);
  const float2 = Number.parseFloat(_0x44082a);
  if (!(float > 0) || !(float2 > 0)) {
    return PPIO_DEFAULT_RATIO;
  }
  const closestPpioRatio = pickClosestPpioRatio(float, float2);
  if (PPIO_RATIO_LABEL_SET.has(closestPpioRatio)) {
    return closestPpioRatio;
  } else {
    return PPIO_DEFAULT_RATIO;
  }
}
function calculatePpioSizeFromTargetPixels(_0x506bac, _0x40cd8c) {
  const [_0x159411, _0x17b74d] = String(_0x40cd8c || PPIO_DEFAULT_RATIO).split(":");
  const float = Number.parseFloat(_0x159411) || 1;
  const float2 = Number.parseFloat(_0x17b74d) || 1;
  const _0x24168d = Math.max(PPIO_MIN_RATIO, Math.min(PPIO_MAX_RATIO, float / float2));
  const _0x5d031f = Math.max(PPIO_MIN_PIXELS, Math.min(Number(_0x506bac) || PPIO_QUALITY_PIXEL_MAP["2K"], PPIO_MAX_PIXELS));
  let _0x2294d1 = Math.round(Math.sqrt(_0x5d031f / _0x24168d));
  let _0x58f6fa = Math.round(_0x2294d1 * _0x24168d);
  _0x58f6fa = Math.max(PPIO_ALIGN_STEP, Math.round(_0x58f6fa / PPIO_ALIGN_STEP) * PPIO_ALIGN_STEP);
  _0x2294d1 = Math.max(PPIO_ALIGN_STEP, Math.round(_0x2294d1 / PPIO_ALIGN_STEP) * PPIO_ALIGN_STEP);
  return _0x58f6fa + "x" + _0x2294d1;
}
function resolvePpioSize(_0x366b1a, _0x3400a2) {
  const ppioQuality = normalizePpioQuality(_0x366b1a);
  const ppioAspectRatioLabel = normalizePpioAspectRatioLabel(_0x3400a2);
  const _0x322294 = PPIO_QUALITY_PIXEL_MAP[ppioQuality] || PPIO_QUALITY_PIXEL_MAP["2K"];
  return calculatePpioSizeFromTargetPixels(_0x322294, ppioAspectRatioLabel) || PPIO_DEFAULT_SIZE;
}
export function ppioImageSize({
  currentBody: _0xf5f0f5,
  payload: _0x333172,
  modelToken: _0x4aacf4,
  finalUrls: _0x1d64d0,
  executionManifest: _0x5624ee,
  modelManifest: _0x1debf2
}) {
  const _0x220336 = _0x4aacf4 || stripPrefix(_0x333172.model, "ppio/");
  const _0x3ad202 = {
    ..._0xf5f0f5
  };
  const ppioImage = _0x5624ee?.extensions?.ppioImage || _0x1debf2?.extensions?.ppioImage || {};
  if (!_0x333172.suppressImageSize) {
    _0x3ad202.size = resolvePpioSize(_0x333172.imageSize, _0x333172.resolvedRatioLabel || _0x333172.aspectRatio);
  }
  if (ppioImage.optimizePromptOptions) {
    _0x3ad202.optimize_prompt_options = {
      ...ppioImage.optimizePromptOptions
    };
  }
  if (ppioImage.batchSizeField && _0x333172.batchSize && _0x333172.batchSize > 1) {
    _0x3ad202[ppioImage.batchSizeField] = _0x333172.batchSize;
  }
  if (_0x1d64d0.length > 0) {
    _0x3ad202[ppioImage.imageInputField || "image"] = _0x1d64d0;
  }
  return _0x3ad202;
}
function normalizeGrsaiImageModel(_0x31c63b) {
  const _0xa44982 = String(_0x31c63b || "").trim();
  if (!_0xa44982) {
    return "nano-banana-pro-vt";
  }
  return _0xa44982.replace(/^grsai\//i, "");
}
const GRSAI_NANO_BANANA_IMAGE_SIZE_SET = new Set(["1K", "2K"]);
const GRSAI_NANO_BANANA_4K_IMAGE_SIZE_SET = new Set(["1K", "2K", "4K"]);
function getGrsaiNanoBananaSelection(_0x25d904) {
  const nanoBananaSelectionFromModel = resolveNanoBananaSelectionFromModel(_0x25d904, "2K", "grsai");
  if (!nanoBananaSelectionFromModel || nanoBananaSelectionFromModel.family === NANO_BANANA_FAMILIES.GPT_IMAGE_2) {
    return null;
  }
  return nanoBananaSelectionFromModel;
}
function getGrsaiImageSizePolicy(_0x44569d) {
  const modelExecution = resolveModelExecution(_0x44569d, {
    providerHint: "grsai"
  });
  const imageSizePolicy = modelExecution?.modelManifest?.extensions?.imageSizePolicy;
  if (imageSizePolicy && typeof imageSizePolicy === "object") {
    return imageSizePolicy;
  } else {
    return null;
  }
}
function normalizeGrsaiNanoBananaImageSize(_0x2475be, _0x55eabc = "") {
  const grsaiImageSizePolicy = getGrsaiImageSizePolicy(_0x55eabc);
  const _0x56463a = String(grsaiImageSizePolicy?.fixedSize || "").trim().toUpperCase();
  if (_0x56463a) {
    return _0x56463a;
  }
  const _0x156b57 = String(_0x2475be || "").trim().toUpperCase();
  const _0x2a93de = grsaiImageSizePolicy?.allow4KSelection ? GRSAI_NANO_BANANA_4K_IMAGE_SIZE_SET : GRSAI_NANO_BANANA_IMAGE_SIZE_SET;
  if (_0x2a93de.has(_0x156b57)) {
    return _0x156b57;
  } else {
    return "2K";
  }
}
function getGrsaiGptImage2Policy(_0x5381b5) {
  if (_0x5381b5 && typeof _0x5381b5 === "object" && !Array.isArray(_0x5381b5)) {
    return _0x5381b5;
  }
  const modelExecution = resolveModelExecution(_0x5381b5, {
    providerHint: "grsai"
  });
  const gptImage2 = modelExecution?.modelManifest?.extensions?.gptImage2;
  if (gptImage2 && typeof gptImage2 === "object" && !Array.isArray(gptImage2)) {
    return gptImage2;
  } else {
    return null;
  }
}
function getGrsaiGptImage2PixelSizesByRatio(_0x31262b) {
  const pixelSizesByRatio = getGrsaiGptImage2Policy(_0x31262b)?.pixelSizesByRatio;
  if (pixelSizesByRatio && typeof pixelSizesByRatio === "object" && !Array.isArray(pixelSizesByRatio)) {
    return pixelSizesByRatio;
  } else {
    return {};
  }
}
function normalizeGrsaiNanoBananaAspectRatio(_0x31d3e1, _0x34b29e) {
  const ratioLabelText = normalizeRatioLabelText(_0x31d3e1);
  const _0x3a5176 = ratioLabelText.toLowerCase();
  if (!ratioLabelText || _0x3a5176 === "auto" || _0x3a5176 === "adaptive" || _0x3a5176 === "default" || ratioLabelText === "自适应" || ratioLabelText === "默认") {
    return "auto";
  }
  const ratioLabel = parseRatioLabel(ratioLabelText);
  if (!ratioLabel) {
    return "auto";
  }
  const label = ratioLabel.label;
  const set = new Set(getNanoBananaAllowedRatioLabels(_0x34b29e));
  if (set.has(label)) {
    return label;
  } else {
    return normalizeNanoBananaRatioForFamily(label, _0x34b29e);
  }
}
function normalizeGrsaiGptImage2ImageSize(_0x39e239, _0x8c81ba) {
  const grsaiGptImage2Policy = getGrsaiGptImage2Policy(_0x8c81ba);
  const set = new Set((Array.isArray(grsaiGptImage2Policy?.allowedSizes) ? grsaiGptImage2Policy.allowedSizes : ["1K"]).map(_0x22e81d => String(_0x22e81d || "").trim().toUpperCase()));
  const _0x729d60 = String(grsaiGptImage2Policy?.defaultSize || "1K").trim().toUpperCase();
  const _0x3815d0 = String(_0x39e239 || "").trim().toUpperCase();
  if (set.has(_0x3815d0)) {
    return _0x3815d0;
  }
  if (set.has(_0x729d60)) {
    return _0x729d60;
  } else {
    return "1K";
  }
}
function normalizePixelSize(_0x54eab8) {
  const _0x8997d1 = String(_0x54eab8 || "").trim().match(/^(\d{2,5})\s*[xX]\s*(\d{2,5})$/);
  if (!_0x8997d1) {
    return "";
  }
  return _0x8997d1[1] + "x" + _0x8997d1[2];
}
function getGrsaiGptImage2RatioOptionsForSize(_0x5f2d62, _0x3aae98) {
  const grsaiGptImage2PixelSizesByRatio = getGrsaiGptImage2PixelSizesByRatio(_0x3aae98);
  return Object.keys(grsaiGptImage2PixelSizesByRatio).filter(_0x21c76f => grsaiGptImage2PixelSizesByRatio[_0x21c76f]?.[_0x5f2d62]).map(_0x49dfb2 => {
    const ratioLabel = parseRatioLabel(_0x49dfb2) || {
      w: 1,
      h: 1
    };
    return Object.freeze({
      label: _0x49dfb2,
      value: ratioLabel.w / ratioLabel.h
    });
  });
}
function getDefaultGrsaiGptImage2PixelSize(_0x3c8ecc, _0x5ed4b3) {
  return _0x3c8ecc["1:1"]?.[_0x5ed4b3] || _0x3c8ecc["1:1"]?.["1K"] || "1024x1024";
}
function pickClosestGrsaiGptImage2RatioLabel(_0x5ec1aa, _0x1179a9, _0x5b6257) {
  const ratioLabel = parseRatioLabel(_0x5ec1aa);
  const _0x44765e = ratioLabel ? ratioLabel.w / ratioLabel.h : 1;
  const grsaiGptImage2RatioOptionsForSize = getGrsaiGptImage2RatioOptionsForSize(_0x1179a9, _0x5b6257);
  let _0x2f8bdc = grsaiGptImage2RatioOptionsForSize[0] || {
    label: "1:1",
    value: 1
  };
  let POSITIVE_INFINITY = Number.POSITIVE_INFINITY;
  for (const _0x3d050b of grsaiGptImage2RatioOptionsForSize) {
    const _0x25bec5 = Math.abs(_0x44765e - _0x3d050b.value);
    if (_0x25bec5 < POSITIVE_INFINITY) {
      _0x2f8bdc = _0x3d050b;
      POSITIVE_INFINITY = _0x25bec5;
    }
  }
  return _0x2f8bdc?.label || "1:1";
}
function normalizeGrsaiGptImage2AspectRatio(_0x2c3b9b, _0xefcb91, _0x171d7c) {
  const grsaiGptImage2PixelSizesByRatio = getGrsaiGptImage2PixelSizesByRatio(_0x171d7c);
  const pixelSize = normalizePixelSize(_0x2c3b9b);
  if (pixelSize) {
    return pixelSize;
  }
  const ratioLabelText = normalizeRatioLabelText(_0x2c3b9b);
  const _0x1a9482 = ratioLabelText.toLowerCase();
  if (!ratioLabelText || _0x1a9482 === "auto" || _0x1a9482 === "adaptive" || _0x1a9482 === "default" || ratioLabelText === "自适应" || ratioLabelText === "默认") {
    return getDefaultGrsaiGptImage2PixelSize(grsaiGptImage2PixelSizesByRatio, _0xefcb91);
  }
  const ratioLabel = parseRatioLabel(ratioLabelText);
  const label = ratioLabel?.label || "1:1";
  const _0xf159b1 = grsaiGptImage2PixelSizesByRatio[label]?.[_0xefcb91];
  if (_0xf159b1) {
    return _0xf159b1;
  }
  const closestGrsaiGptImage2RatioLabel = pickClosestGrsaiGptImage2RatioLabel(label, _0xefcb91, _0x171d7c);
  return grsaiGptImage2PixelSizesByRatio[closestGrsaiGptImage2RatioLabel]?.[_0xefcb91] || getDefaultGrsaiGptImage2PixelSize(grsaiGptImage2PixelSizesByRatio, _0xefcb91);
}
export function grsaiImage({
  payload: _0x2aae6c,
  finalPrompt: _0x4dacec,
  modelToken: _0x1c0043,
  finalUrls: _0x1df776
}) {
  const grsaiImageModel = normalizeGrsaiImageModel(_0x1c0043 || _0x2aae6c.model || "nano-banana-pro-vt");
  const grsaiNanoBananaSelection = getGrsaiNanoBananaSelection(grsaiImageModel);
  const resolvedRatioLabel = _0x2aae6c.resolvedRatioLabel || _0x2aae6c.aspectRatio;
  const _0x1aff97 = grsaiNanoBananaSelection ? normalizeGrsaiNanoBananaAspectRatio(resolvedRatioLabel, grsaiNanoBananaSelection.family) : resolvedRatioLabel;
  const _0x4151f3 = grsaiNanoBananaSelection ? normalizeGrsaiNanoBananaImageSize(_0x2aae6c.imageSize, grsaiImageModel) : _0x2aae6c.imageSize || "2K";
  return {
    model: grsaiImageModel,
    prompt: _0x4dacec,
    images: _0x1df776,
    replyType: "json",
    ...(!_0x2aae6c.suppressImageSize && !shouldOmitImageSizeParam(grsaiImageModel) && {
      imageSize: _0x4151f3
    }),
    ...(!_0x2aae6c.suppressAspectRatio && _0x1aff97 && {
      aspectRatio: _0x1aff97
    })
  };
}
export function grsaiGptImage2Image({
  payload: _0x5d59b1,
  finalPrompt: _0xba996c,
  modelToken: _0x33d36d,
  finalUrls: _0xfb75bb,
  currentBody = {},
  executionManifest: _0x50cfe4
}) {
  const grsaiImageModel = normalizeGrsaiImageModel(_0x33d36d || _0x5d59b1.model || "gpt-image-2");
  const mode = _0x5d59b1.generationParams?.mode ?? _0x5d59b1.mode;
  const gptImage2 = _0x50cfe4?.extensions?.gptImage2ByMode?.[mode] || _0x50cfe4?.extensions?.gptImage2 || grsaiImageModel;
  const aspectRatio = _0x5d59b1.generationParams?.aspectRatio;
  const grsaiGptImage2ImageSize = normalizeGrsaiGptImage2ImageSize(_0x5d59b1.generationParams?.imageSize ?? _0x5d59b1.imageSize, gptImage2);
  const grsaiGptImage2AspectRatio = normalizeGrsaiGptImage2AspectRatio((!isAdaptiveRatioInput(aspectRatio) ? aspectRatio : _0x5d59b1.resolvedRatioLabel) || _0x5d59b1.aspectRatio, grsaiGptImage2ImageSize, gptImage2);
  return {
    ...currentBody,
    model: grsaiImageModel,
    prompt: _0xba996c,
    images: _0xfb75bb,
    replyType: currentBody.replyType || "json",
    ...(!_0x5d59b1.suppressAspectRatio && grsaiGptImage2AspectRatio && {
      aspectRatio: grsaiGptImage2AspectRatio
    })
  };
}
function normalizeRunningHubModelId(_0x468d53) {
  return stripPrefix(_0x468d53, "runninghub-model/");
}
function getRunningHubImageExecutionPolicy({
  executionManifest: _0x56e7e7,
  modelManifest: _0x59ea7c
} = {}) {
  const runningHubImage = _0x56e7e7?.extensions?.runningHubImage || _0x59ea7c?.extensions?.runningHubImage;
  if (runningHubImage && typeof runningHubImage === "object" && !Array.isArray(runningHubImage)) {
    return runningHubImage;
  } else {
    return {};
  }
}
function normalizeRunningHubImageRoute(_0x106e50 = {}) {
  const _0x26ac01 = String(_0x106e50?.rhModelRoute ?? _0x106e50?.generationParams?.rhModelRoute ?? "").trim().toLowerCase();
  return _0x26ac01 || "low";
}
function isPlainRunningHubPolicyObject(_0x1f9742) {
  return _0x1f9742 && typeof _0x1f9742 === "object" && !Array.isArray(_0x1f9742);
}
function pickRunningHubRouteValue(_0x1e121c, _0x175bc5) {
  if (!isPlainRunningHubPolicyObject(_0x1e121c)) {
    return undefined;
  }
  if (Object.prototype.hasOwnProperty.call(_0x1e121c, _0x175bc5)) {
    return _0x1e121c[_0x175bc5];
  }
  if (Object.prototype.hasOwnProperty.call(_0x1e121c, "default")) {
    return _0x1e121c.default;
  }
  return undefined;
}
function pickRunningHubPolicyValue(_0x504d86, _0x275b10, _0xc13175) {
  const runningHubRouteValue = pickRunningHubRouteValue(_0x504d86?.[_0x275b10 + "ByRoute"], _0xc13175);
  if (runningHubRouteValue !== undefined) {
    return runningHubRouteValue;
  } else {
    return _0x504d86?.[_0x275b10];
  }
}
function mergeRunningHubRoutePolicyObject(_0x320c03, _0x2f0f12, _0x571e31) {
  const _0x465039 = isPlainRunningHubPolicyObject(_0x320c03?.[_0x2f0f12]) ? _0x320c03[_0x2f0f12] : {};
  const runningHubRouteValue = pickRunningHubRouteValue(_0x320c03?.[_0x2f0f12 + "ByRoute"], _0x571e31);
  if (!isPlainRunningHubPolicyObject(runningHubRouteValue)) {
    return _0x465039;
  }
  return {
    ..._0x465039,
    ...runningHubRouteValue
  };
}
function resolveRunningHubImageRoutePolicy(_0x34415b, _0x4276c3 = {}) {
  const runningHubImageRoute = normalizeRunningHubImageRoute(_0x4276c3);
  return {
    ..._0x34415b,
    route: runningHubImageRoute,
    textEndpoint: pickRunningHubPolicyValue(_0x34415b, "textEndpoint", runningHubImageRoute),
    inputEndpoint: pickRunningHubPolicyValue(_0x34415b, "inputEndpoint", runningHubImageRoute),
    omitResolution: pickRunningHubPolicyValue(_0x34415b, "omitResolution", runningHubImageRoute),
    quality: pickRunningHubPolicyValue(_0x34415b, "quality", runningHubImageRoute),
    omitAspectRatio: pickRunningHubPolicyValue(_0x34415b, "omitAspectRatio", runningHubImageRoute),
    aspectRatioValueMap: pickRunningHubPolicyValue(_0x34415b, "aspectRatioValueMap", runningHubImageRoute),
    omitAspectRatioWhenInput: pickRunningHubPolicyValue(_0x34415b, "omitAspectRatioWhenInput", runningHubImageRoute),
    inputSlotBodyFields: pickRunningHubPolicyValue(_0x34415b, "inputSlotBodyFields", runningHubImageRoute),
    constantParams: mergeRunningHubRoutePolicyObject(_0x34415b, "constantParams", runningHubImageRoute),
    defaultParams: mergeRunningHubRoutePolicyObject(_0x34415b, "defaultParams", runningHubImageRoute),
    bodyParamTypes: mergeRunningHubRoutePolicyObject(_0x34415b, "bodyParamTypes", runningHubImageRoute),
    bodyParamInputModes: mergeRunningHubRoutePolicyObject(_0x34415b, "bodyParamInputModes", runningHubImageRoute)
  };
}
function resolveRunningHubModelEndpoint({
  hasInputImages: _0x2ea774,
  executionManifest: _0x41341a,
  modelManifest: _0x5bf998,
  payload: _0x3f01c9
}) {
  const runningHubImageRoutePolicy = resolveRunningHubImageRoutePolicy(getRunningHubImageExecutionPolicy({
    executionManifest: _0x41341a,
    modelManifest: _0x5bf998
  }), _0x3f01c9);
  if (!_0x2ea774) {
    return runningHubImageRoutePolicy.textEndpoint || "text-to-image";
  }
  return runningHubImageRoutePolicy.inputEndpoint || "image-to-image";
}
function normalizeRunningHubBodyParamValue(_0x166c30, _0x56a8a9) {
  const _0x5b32f9 = String(_0x56a8a9 || "string").trim().toLowerCase();
  if (_0x5b32f9 === "boolean") {
    if (_0x166c30 === true || _0x166c30 === false) {
      return _0x166c30;
    }
    const _0x4ffee3 = String(_0x166c30 ?? "").trim().toLowerCase();
    if (["true", "1", "yes", "on"].includes(_0x4ffee3)) {
      return true;
    }
    if (["false", "0", "no", "off", ""].includes(_0x4ffee3)) {
      return false;
    }
    return Boolean(_0x166c30);
  }
  if (_0x5b32f9 === "integer") {
    const int = Number.parseInt(String(_0x166c30 ?? "").trim(), 10);
    if (Number.isFinite(int)) {
      return int;
    } else {
      return null;
    }
  }
  if (_0x5b32f9 === "number") {
    const _0x1259a3 = Number(_0x166c30);
    if (Number.isFinite(_0x1259a3)) {
      return _0x1259a3;
    } else {
      return null;
    }
  }
  return String(_0x166c30 ?? "").trim();
}
function normalizeRunningHubAspectRatioValueMap(_0x19b8f3) {
  if (_0x19b8f3 && typeof _0x19b8f3 === "object" && !Array.isArray(_0x19b8f3)) {
    return _0x19b8f3;
  } else {
    return {};
  }
}
function hasRunningHubAspectRatioValueMap(_0xa6c3de) {
  return Object.keys(normalizeRunningHubAspectRatioValueMap(_0xa6c3de?.aspectRatioValueMap)).length > 0;
}
function resolveRunningHubMappedAspectRatio(_0x1c4c0f, _0x2cbff2) {
  const _0x4cd959 = String(_0x1c4c0f || "").trim();
  if (!_0x4cd959) {
    return "";
  }
  const runningHubAspectRatioValueMap = normalizeRunningHubAspectRatioValueMap(_0x2cbff2?.aspectRatioValueMap);
  const _0x99ee8d = Object.entries(runningHubAspectRatioValueMap).map(([_0x3cdac2, _0x34f461]) => [normalizeRatioLabelText(_0x3cdac2), String(_0x34f461 || "").trim()]).filter(([_0x5cb657, _0x58c038]) => _0x5cb657 && _0x58c038);
  if (_0x99ee8d.length === 0) {
    return _0x4cd959;
  }
  const ratioLabelText = normalizeRatioLabelText(_0x4cd959);
  const _0xae0dd1 = _0x99ee8d.find(([_0x1741fc]) => _0x1741fc === ratioLabelText);
  if (_0xae0dd1) {
    return _0xae0dd1[1];
  }
  const _0x1e6fdc = ratioLabelText.toLowerCase();
  const _0x86c7c0 = _0x99ee8d.find(([, _0x2110b8]) => _0x2110b8.toLowerCase() === _0x1e6fdc);
  if (_0x86c7c0) {
    return _0x86c7c0[1];
  }
  const ratioLabel = parseRatioLabel(ratioLabelText);
  if (!ratioLabel) {
    return _0x4cd959;
  }
  const _0x12dea0 = ratioLabel.w / ratioLabel.h;
  let _0x5148d7 = null;
  let POSITIVE_INFINITY = Number.POSITIVE_INFINITY;
  _0x99ee8d.forEach(([_0x273991, _0x499ee3]) => {
    const ratioLabel2 = parseRatioLabel(_0x273991);
    if (!ratioLabel2) {
      return;
    }
    const _0x1237dc = Math.abs(ratioLabel2.w / ratioLabel2.h - _0x12dea0);
    if (_0x1237dc < POSITIVE_INFINITY) {
      _0x5148d7 = _0x499ee3;
      POSITIVE_INFINITY = _0x1237dc;
    }
  });
  return _0x5148d7 || _0x4cd959;
}
function assignRunningHubInputSlotFields(_0x51da63, _0x5a0df5, _0x319c3a) {
  const _0x67ccb4 = _0x5a0df5?.inputSlotBodyFields && typeof _0x5a0df5.inputSlotBodyFields === "object" && !Array.isArray(_0x5a0df5.inputSlotBodyFields) ? _0x5a0df5.inputSlotBodyFields : null;
  if (!_0x67ccb4) {
    return {};
  }
  const inputUrlsBySlot2 = normalizeInputUrlsBySlot2(_0x319c3a);
  Object.entries(_0x67ccb4).forEach(([_0x4194e3, _0xa7de1f]) => {
    const _0x52da42 = String(_0xa7de1f || "").trim();
    const _0xcf29d1 = inputUrlsBySlot2[String(_0x4194e3 || "").trim()];
    if (_0x52da42 && _0xcf29d1) {
      _0x51da63[_0x52da42] = _0xcf29d1;
    }
  });
  return inputUrlsBySlot2;
}
function shouldIncludeRunningHubPolicyParam(_0x41c311, _0x7c30df, _0x4f251c) {
  const _0x91eec = _0x7c30df?.conditionalParams && typeof _0x7c30df.conditionalParams === "object" && !Array.isArray(_0x7c30df.conditionalParams) ? _0x7c30df.conditionalParams : {};
  const _0x87489f = String(_0x91eec[_0x41c311] || "").trim();
  if (!_0x87489f) {
    return true;
  }
  return !!_0x4f251c?.[_0x87489f];
}
function shouldIncludeRunningHubParamForInputMode(_0x3ba51d, _0xb8f9be, _0x15e131) {
  const _0x225982 = _0xb8f9be?.bodyParamInputModes && typeof _0xb8f9be.bodyParamInputModes === "object" && !Array.isArray(_0xb8f9be.bodyParamInputModes) ? _0xb8f9be.bodyParamInputModes : {};
  const _0x57f73 = String(_0x225982[_0x3ba51d] || "").trim().toLowerCase();
  if (!_0x57f73) {
    return true;
  }
  if (_0x57f73 === "textonly" || _0x57f73 === "text-only") {
    return !_0x15e131;
  }
  if (_0x57f73 === "inputonly" || _0x57f73 === "input-only") {
    return _0x15e131;
  }
  return true;
}
function assignRunningHubPolicyParams(_0x2f6de3, _0x53812a, _0x3471d7, _0x4d1f09, {
  hasInputImages = false
} = {}) {
  const _0x223cb3 = _0x3471d7?.constantParams && typeof _0x3471d7.constantParams === "object" && !Array.isArray(_0x3471d7.constantParams) ? _0x3471d7.constantParams : {};
  Object.entries(_0x223cb3).forEach(([_0x8455d9, _0x16ec0c]) => {
    if (!shouldIncludeRunningHubPolicyParam(_0x8455d9, _0x3471d7, _0x4d1f09)) {
      return;
    }
    if (!shouldIncludeRunningHubParamForInputMode(_0x8455d9, _0x3471d7, hasInputImages)) {
      return;
    }
    _0x2f6de3[_0x8455d9] = _0x16ec0c;
  });
  const _0x59143c = _0x3471d7?.bodyParamTypes && typeof _0x3471d7.bodyParamTypes === "object" && !Array.isArray(_0x3471d7.bodyParamTypes) ? _0x3471d7.bodyParamTypes : {};
  Object.entries(_0x59143c).forEach(([_0x23cd9c, _0x19822c]) => {
    if (Object.prototype.hasOwnProperty.call(_0x2f6de3, _0x23cd9c)) {
      return;
    }
    if (!Object.prototype.hasOwnProperty.call(_0x53812a || {}, _0x23cd9c)) {
      return;
    }
    if (!shouldIncludeRunningHubPolicyParam(_0x23cd9c, _0x3471d7, _0x4d1f09)) {
      return;
    }
    if (!shouldIncludeRunningHubParamForInputMode(_0x23cd9c, _0x3471d7, hasInputImages)) {
      return;
    }
    const _0x58f8bf = _0x53812a[_0x23cd9c];
    if (_0x58f8bf === undefined || _0x58f8bf === null) {
      return;
    }
    if (typeof _0x58f8bf === "string" && _0x58f8bf.trim() === "") {
      return;
    }
    const runningHubBodyParamValue = normalizeRunningHubBodyParamValue(_0x58f8bf, _0x19822c);
    if (runningHubBodyParamValue === null || runningHubBodyParamValue === "") {
      return;
    }
    _0x2f6de3[_0x23cd9c] = runningHubBodyParamValue;
  });
  const _0x343215 = _0x3471d7?.defaultParams && typeof _0x3471d7.defaultParams === "object" && !Array.isArray(_0x3471d7.defaultParams) ? _0x3471d7.defaultParams : {};
  Object.entries(_0x343215).forEach(([_0x234bb8, _0x1bd506]) => {
    if (Object.prototype.hasOwnProperty.call(_0x2f6de3, _0x234bb8)) {
      return;
    }
    if (!shouldIncludeRunningHubPolicyParam(_0x234bb8, _0x3471d7, _0x4d1f09)) {
      return;
    }
    if (!shouldIncludeRunningHubParamForInputMode(_0x234bb8, _0x3471d7, hasInputImages)) {
      return;
    }
    _0x2f6de3[_0x234bb8] = _0x1bd506;
  });
}
function normalizeRunningHubModelQuality(_0x51a939) {
  const _0x345e8f = String(_0x51a939 || "").trim().toUpperCase();
  if (RUNNINGHUB_MODEL_QUALITY_PIXEL_MAP[_0x345e8f]) {
    return _0x345e8f;
  } else {
    return RUNNINGHUB_MODEL_DEFAULT_QUALITY;
  }
}
function normalizeRunningHubModelRatio(_0x5562e6) {
  const _0x301b45 = String(_0x5562e6 || "").trim();
  if (!_0x301b45) {
    return RUNNINGHUB_MODEL_DEFAULT_RATIO;
  }
  const ratioLabelText = normalizeRatioLabelText(_0x301b45);
  const _0x3fb82b = ratioLabelText.toLowerCase();
  if (_0x3fb82b === "auto" || _0x3fb82b === "default" || _0x3fb82b === "original" || _0x3fb82b === "adaptive") {
    return RUNNINGHUB_MODEL_DEFAULT_RATIO;
  }
  if (!ratioLabelText.includes(":")) {
    return RUNNINGHUB_MODEL_DEFAULT_RATIO;
  }
  const [_0x351710, _0x303826] = ratioLabelText.split(":");
  const float = Number.parseFloat(_0x351710);
  const float2 = Number.parseFloat(_0x303826);
  if (!(float > 0) || !(float2 > 0)) {
    return RUNNINGHUB_MODEL_DEFAULT_RATIO;
  }
  const _0x569d67 = float + ":" + float2;
  if (RUNNINGHUB_MODEL_RATIO_SET.has(_0x569d67)) {
    return _0x569d67;
  } else {
    return RUNNINGHUB_MODEL_DEFAULT_RATIO;
  }
}
function alignRunningHubDimension(_0x4a0ecf) {
  const _0x4b5583 = Math.round(Number(_0x4a0ecf || 0) / RUNNINGHUB_MODEL_DIMENSION_ALIGN) * RUNNINGHUB_MODEL_DIMENSION_ALIGN;
  return Math.max(RUNNINGHUB_MODEL_DIMENSION_MIN, Math.min(RUNNINGHUB_MODEL_DIMENSION_MAX, _0x4b5583));
}
function resolveRunningHubModelDimensions(_0x5a24da, _0x13d0d6) {
  const runningHubModelQuality = normalizeRunningHubModelQuality(_0x5a24da);
  const runningHubModelRatio = normalizeRunningHubModelRatio(_0x13d0d6);
  const [_0x254ad6, _0x2343f9] = runningHubModelRatio.split(":");
  const float = Number.parseFloat(_0x254ad6) || 1;
  const float2 = Number.parseFloat(_0x2343f9) || 1;
  const _0x344481 = RUNNINGHUB_MODEL_QUALITY_PIXEL_MAP[runningHubModelQuality] || RUNNINGHUB_MODEL_QUALITY_PIXEL_MAP[RUNNINGHUB_MODEL_DEFAULT_QUALITY];
  const _0x5a57a2 = float / float2;
  const _0x1e2c7d = Math.sqrt(_0x344481 / _0x5a57a2);
  const _0x131144 = _0x1e2c7d * _0x5a57a2;
  return {
    width: alignRunningHubDimension(_0x131144),
    height: alignRunningHubDimension(_0x1e2c7d)
  };
}
function isAdaptiveRatioInput(_0x139fb3) {
  const _0x47e699 = String(_0x139fb3 || "").trim();
  if (!_0x47e699) {
    return true;
  }
  const ratioLabelText = normalizeRatioLabelText(_0x47e699);
  const _0x232eb9 = ratioLabelText.toLowerCase();
  if (/^\d+x\d+$/i.test(ratioLabelText)) {
    return false;
  }
  return _0x232eb9 === "auto" || _0x232eb9 === "default" || _0x232eb9 === "adaptive" || _0x232eb9 === "original" || !ratioLabelText.includes(":");
}
export function runninghubImage({
  payload: _0x4ab582,
  finalPrompt: _0x513e75,
  modelToken: _0x3547de,
  finalUrls: _0x577586,
  finalUrlsBySlot = {},
  executionManifest: _0x4dde92,
  modelManifest: _0x447409
}) {
  const runningHubModelId = normalizeRunningHubModelId(_0x3547de);
  const runningHubImageRoutePolicy = resolveRunningHubImageRoutePolicy(getRunningHubImageExecutionPolicy({
    executionManifest: _0x4dde92,
    modelManifest: _0x447409
  }), _0x4ab582);
  const modelId = _0x447409?.modelId || "runninghub-model/" + runningHubModelId;
  const isRunningHubModelWithoutImageSizeParam2 = runningHubImageRoutePolicy.omitResolution === true || isRunningHubModelWithoutImageSizeParam(_0x4ab582.model);
  const imageSizeForProviderModel = normalizeImageSizeForProviderModel({
    model: modelId,
    provider: "runninghub",
    imageSize: _0x4ab582.imageSize
  }) || _0x4ab582.imageSize;
  const _0x33b731 = {
    "1K": "1k",
    "2K": "2k",
    "4K": "4k"
  };
  const _0x4a380a = _0x33b731[imageSizeForProviderModel] || "2k";
  const providerRatioPayload = resolveProviderRatioPayload({
    provider: "runninghub",
    model: "runninghub-model/" + runningHubModelId,
    ratioLabel: _0x4ab582.resolvedRatioLabel || _0x4ab582.aspectRatio,
    imageSize: imageSizeForProviderModel,
    suppressAspectRatio: _0x4ab582.suppressAspectRatio
  });
  const _0x307983 = String(providerRatioPayload?.params?.aspectRatio || "").trim();
  const resolvedRatioLabel = _0x4ab582.resolvedRatioLabel || _0x4ab582.aspectRatio;
  const runningHubMappedAspectRatio = resolveRunningHubMappedAspectRatio(hasRunningHubAspectRatioValueMap(runningHubImageRoutePolicy) ? resolvedRatioLabel || _0x307983 : _0x307983, runningHubImageRoutePolicy);
  const _0x4cc3de = runningHubMappedAspectRatio.toLowerCase();
  const _0x5095a0 = runningHubImageRoutePolicy.aspectRatioMode === "dimensions" || _0x447409?.extensions?.ratioPolicy?.capability === "dimensions";
  const _0x4c4023 = _0x5095a0 ? providerRatioPayload?.ratioCapability === "dimensions" ? {
    width: Number(providerRatioPayload?.params?.width) || 2048,
    height: Number(providerRatioPayload?.params?.height) || 2048
  } : resolveRunningHubModelDimensions(imageSizeForProviderModel, _0x4ab582.aspectRatio) : null;
  const suppressAspectRatio = _0x5095a0 || runningHubImageRoutePolicy.omitAspectRatio === true || runningHubImageRoutePolicy.omitAspectRatioWhenInput === true && _0x577586.length > 0 || _0x4ab582.suppressAspectRatio || isAdaptiveRatioInput(resolvedRatioLabel) || !runningHubMappedAspectRatio || _0x4cc3de === "auto" || _0x4cc3de === "default" || _0x4cc3de === "adaptive" || _0x4cc3de === "original";
  const _0x475aac = {
    prompt: _0x513e75 || "",
    ...(_0x5095a0 ? {
      width: _0x4c4023?.width || 2048,
      height: _0x4c4023?.height || 2048
    } : !isRunningHubModelWithoutImageSizeParam2 ? {
      resolution: _0x4a380a
    } : {}),
    ...(runningHubImageRoutePolicy.quality ? {
      quality: runningHubImageRoutePolicy.quality
    } : {}),
    ...(!suppressAspectRatio && {
      aspectRatio: runningHubMappedAspectRatio
    }),
    ...(_0x4ab582.negativePrompt && {
      negativePrompt: _0x4ab582.negativePrompt
    }),
    ...(_0x4ab582.seed && {
      seed: _0x4ab582.seed
    })
  };
  const _0x323667 = assignRunningHubInputSlotFields(_0x475aac, runningHubImageRoutePolicy, finalUrlsBySlot);
  assignRunningHubPolicyParams(_0x475aac, _0x4ab582, runningHubImageRoutePolicy, _0x323667, {
    hasInputImages: _0x577586.length > 0
  });
  if (_0x577586.length > 0 && !runningHubImageRoutePolicy.inputSlotBodyFields) {
    _0x475aac.imageUrls = _0x577586;
  }
  return _0x475aac;
}
export function runninghubImageEndpoint({
  modelToken: _0xcb8e7a,
  finalUrls: _0x587987,
  executionManifest: _0xc22d94,
  modelManifest: _0x2e6792,
  payload: _0x1715c6
}) {
  const runningHubModelId = normalizeRunningHubModelId(_0xcb8e7a);
  const runningHubModelEndpoint = resolveRunningHubModelEndpoint({
    hasInputImages: _0x587987.length > 0,
    executionManifest: _0xc22d94,
    modelManifest: _0x2e6792,
    payload: _0x1715c6
  });
  return "https://www.runninghub.cn/openapi/v2/" + runningHubModelId + "/" + runningHubModelEndpoint;
}
