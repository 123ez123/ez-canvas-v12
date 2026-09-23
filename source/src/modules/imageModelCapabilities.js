import { QWEN_IMAGE_EDIT_MODEL_ID, getModelsByKind, isWorkflowModel, normalizeProviderId as normalizeProviderId2, resolveModelExecution } from "../manifests/index.js";
import { NANO_BANANA_FAMILIES, resolveNanoBananaSelectionFromModel } from "./nanoBananaModeRules.js";
const RH_QWEN_IMAGE_EDIT_MODEL = QWEN_IMAGE_EDIT_MODEL_ID;
function normalizeModelId(_0xd466d4) {
  return String(_0xd466d4 || "").trim().toLowerCase();
}
function normalizeProviderId(_0x1baf1e) {
  return normalizeProviderId2(_0x1baf1e);
}
function inferProviderHintFromModelId(_0x314762) {
  const modelId = normalizeModelId(_0x314762);
  if (!modelId.includes("/")) {
    return "";
  }
  return normalizeProviderId(modelId.split("/")[0]);
}
function normalizeImageSizeValue(_0x500684) {
  return String(_0x500684 || "").trim().toUpperCase();
}
function collectStringValues(_0x25ecb4, _0x31e58e = []) {
  if (typeof _0x25ecb4 === "string") {
    const modelId = normalizeModelId(_0x25ecb4);
    if (modelId) {
      _0x31e58e.push(modelId);
    }
    return _0x31e58e;
  }
  if (Array.isArray(_0x25ecb4)) {
    _0x25ecb4.forEach(_0xdc66e1 => collectStringValues(_0xdc66e1, _0x31e58e));
    return _0x31e58e;
  }
  if (_0x25ecb4 && typeof _0x25ecb4 === "object") {
    Object.values(_0x25ecb4).forEach(_0x46b17a => collectStringValues(_0x46b17a, _0x31e58e));
  }
  return _0x31e58e;
}
function getExecutionModelTokens(_0x203711) {
  return collectStringValues([_0x203711?.model, _0x203711?.routeModels, _0x203711?.modeModels, _0x203711?.imageSizeModels]);
}
function resolveImageModelFromExecutionToken(_0x5b0807, _0x39b3d0 = "") {
  const modelId = normalizeModelId(_0x5b0807);
  if (!modelId || modelId.includes("/")) {
    return null;
  }
  const providerId = normalizeProviderId(_0x39b3d0);
  const _0x1f9f62 = getModelsByKind("image").filter(_0x2b396e => {
    return !providerId || normalizeProviderId(_0x2b396e?.provider) === providerId;
  });
  const _0x2f59e4 = _0x1f9f62.map(_0x2eaf7c => ({
    modelManifest: _0x2eaf7c,
    executionManifest: resolveModelExecution(_0x2eaf7c?.modelId)?.executionManifest
  })).filter(execution => execution.executionManifest);
  const _0x1df69d = _0x2f59e4.find(({
    executionManifest: _0x4f6ffc
  }) => normalizeModelId(_0x4f6ffc?.model) === modelId);
  const _0xccd7b0 = _0x1df69d || _0x2f59e4.find(({
    executionManifest: _0x313794
  }) => getExecutionModelTokens(_0x313794).includes(modelId));
  if (!_0xccd7b0) {
    return null;
  }
  return {
    modelManifest: _0xccd7b0.modelManifest,
    executionManifest: _0xccd7b0.executionManifest,
    canonicalModelId: _0xccd7b0.modelManifest.modelId,
    source: "execution-model-token"
  };
}
function resolveImageModelContext(_0xf7c190, _0x2726a3 = "") {
  const providerId = normalizeProviderId(_0x2726a3) || inferProviderHintFromModelId(_0xf7c190);
  const modelExecution = resolveModelExecution(_0xf7c190, {
    providerHint: providerId
  }) || resolveImageModelFromExecutionToken(_0xf7c190, providerId) || (providerId ? null : resolveModelExecution(_0xf7c190));
  const modelManifest = modelExecution?.modelManifest || null;
  const executionManifest = modelExecution?.executionManifest || null;
  return {
    modelManifest: modelManifest,
    executionManifest: executionManifest,
    provider: normalizeProviderId(modelManifest?.provider || providerId),
    modelId: normalizeModelId(modelExecution?.canonicalModelId || modelManifest?.modelId || _0xf7c190)
  };
}
function getImageSizePolicy(_0x1c33aa, _0xc40bb3 = "") {
  const imageModelContext = resolveImageModelContext(_0x1c33aa, _0xc40bb3);
  const imageSizePolicy = imageModelContext.modelManifest?.extensions?.imageSizePolicy;
  if (imageSizePolicy && typeof imageSizePolicy === "object") {
    return {
      context: imageModelContext,
      policy: imageSizePolicy
    };
  } else {
    return {
      context: imageModelContext,
      policy: null
    };
  }
}
function normalizePolicySizes(_0x551eea) {
  if (Array.isArray(_0x551eea)) {
    return _0x551eea.map(normalizeImageSizeValue).filter(Boolean);
  } else {
    return [];
  }
}
function getGrsaiNanoBananaSelection(_0x5735ad, _0x1fea4f = "", _0x3523e9 = "2K") {
  const nanoBananaSelectionFromModel = resolveNanoBananaSelectionFromModel(_0x5735ad, _0x3523e9, _0x1fea4f);
  if (!nanoBananaSelectionFromModel || nanoBananaSelectionFromModel.provider !== "grsai") {
    return null;
  }
  if (nanoBananaSelectionFromModel.family === NANO_BANANA_FAMILIES.GPT_IMAGE_2) {
    return null;
  }
  return nanoBananaSelectionFromModel;
}
export function isRunningHubModelWithoutImageSizeParam(_0x78f8ed) {
  const {
    context: context,
    policy: policy
  } = getImageSizePolicy(_0x78f8ed);
  return context.provider === "runninghub" && policy?.omitRequestParam === true;
}
export function isRunningHubGptImage2OfficialModel(_0x457001, _0x4e07bb = "") {
  const {
    context: context,
    policy: policy
  } = getImageSizePolicy(_0x457001, _0x4e07bb);
  return context.provider === "runninghub" && policy?.officialVariant === true;
}
export function isRhQwenImageEditModel(_0x2b0eda) {
  return normalizeModelId(_0x2b0eda) === normalizeModelId(RH_QWEN_IMAGE_EDIT_MODEL);
}
export function normalizeImageSizeForProviderModel({
  model: _0x3cdc56,
  provider = "",
  imageSize = ""
} = {}) {
  const imageSizeValue = normalizeImageSizeValue(imageSize);
  const {
    policy: policy
  } = getImageSizePolicy(_0x3cdc56, provider);
  const grsaiNanoBananaSelection = getGrsaiNanoBananaSelection(_0x3cdc56, provider, imageSizeValue || "2K");
  if (grsaiNanoBananaSelection) {
    const imageSizeValue2 = normalizeImageSizeValue(policy?.fixedSize);
    if (imageSizeValue2) {
      return imageSizeValue2;
    }
    if (imageSizeValue === "4K" && policy?.allow4KSelection === true) {
      return "4K";
    }
    if (imageSizeValue === "1K") {
      return "1K";
    } else {
      return "2K";
    }
  }
  if (isRunningHubGptImage2OfficialModel(_0x3cdc56, provider)) {
    const policySizes = normalizePolicySizes(policy?.allowedSizes);
    if (policySizes.includes(imageSizeValue)) {
      return imageSizeValue;
    }
    return normalizeImageSizeValue(policy?.defaultSize) || "2K";
  }
  return "";
}
export function isImageSizeOptionDisabledForProviderModel({
  model: _0x457362,
  provider = "",
  imageSize = ""
} = {}) {
  const imageSizeValue = normalizeImageSizeValue(imageSize);
  const {
    policy: policy
  } = getImageSizePolicy(_0x457362, provider);
  const grsaiNanoBananaSelection = getGrsaiNanoBananaSelection(_0x457362, provider, imageSizeValue || "2K");
  if (grsaiNanoBananaSelection) {
    const imageSizeValue2 = normalizeImageSizeValue(policy?.fixedSize);
    if (imageSizeValue2) {
      return imageSizeValue !== imageSizeValue2;
    }
    return imageSizeValue === "4K" && policy?.allow4KSelection !== true;
  }
  if (isRhQwenImageEditModel(_0x457362) && imageSizeValue === "4K") {
    return true;
  }
  const policySizes = normalizePolicySizes(policy?.disabledSizes);
  return policySizes.includes(imageSizeValue);
}
export function isGrsaiModelWithoutImageSizeParam(_0xbabf07) {
  const {
    context: context,
    policy: policy
  } = getImageSizePolicy(_0xbabf07);
  return context.provider === "grsai" && policy?.omitRequestParam === true;
}
export function shouldOmitImageSizeParam(_0x242ac1) {
  return getImageSizePolicy(_0x242ac1).policy?.omitRequestParam === true;
}
export function shouldDisableImageSizeControl(_0x32ce1e, _0x47a977 = "") {
  const providerId = normalizeProviderId(_0x47a977);
  if (providerId === "grsai" && isGrsaiModelWithoutImageSizeParam(_0x32ce1e)) {
    return false;
  }
  return shouldOmitImageSizeParam(_0x32ce1e);
}
export function shouldHideImageSizeInMainRatioLabel(_0x21709c, _0x4b3eb3 = "") {
  if (isRhQwenImageEditModel(_0x21709c)) {
    return false;
  }
  const providerId = normalizeProviderId(_0x4b3eb3);
  const {
    context: context,
    policy: policy
  } = getImageSizePolicy(_0x21709c, _0x4b3eb3);
  const isWorkflowModel2 = providerId === "runninghubwf" || context.executionManifest?.adapterType === "workflow" || isWorkflowModel(_0x21709c, providerId);
  const _0x415341 = providerId === "grsai" && context.provider === "grsai" && policy?.omitRequestParam === true;
  if (isWorkflowModel2) {
    return true;
  }
  if (_0x415341) {
    return false;
  }
  return policy?.hideInMainRatioLabel === true || policy?.omitRequestParam === true;
}
export function buildMainImageRatioLabel({
  model: _0x3a19fd,
  provider = "",
  aspectRatio = "自适应",
  imageSize = ""
} = {}) {
  const _0x34206b = String(aspectRatio || "自适应").trim() || "自适应";
  const {
    context: context,
    policy: policy
  } = getImageSizePolicy(_0x3a19fd, provider);
  const _0xc68fd1 = context.provider === "grsai" && policy?.omitRequestParam === true ? normalizeImageSizeValue(policy?.defaultLabelSize) || "1K" : "2K";
  const imageSizeForProviderModel = normalizeImageSizeForProviderModel({
    model: _0x3a19fd,
    provider: provider,
    imageSize: imageSize
  });
  const _0xdd91e2 = imageSizeForProviderModel || String(imageSize || _0xc68fd1).trim().toUpperCase() || _0xc68fd1;
  if (shouldHideImageSizeInMainRatioLabel(_0x3a19fd, provider)) {
    return _0x34206b;
  }
  return _0x34206b + " · " + _0xdd91e2;
}
