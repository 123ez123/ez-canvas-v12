import { resolveModelExecution, sanitizeModelUiSchemaParams } from "../../src/manifests/index.js";
import { isAdaptiveRatioLabel, parseRatioLabel, resolveProviderRatioPayload } from "../imageRatioPolicy.js";
import { ApiError } from "../errors/index.js";
import { buildBodyFromMapping } from "./modelApiMappingEngine.js";
import { buildChatCompletionsStructuredOutput, buildTextStructuredOutputSystemPrompt, getTextStructuredOutputRequestMeta, normalizeTextStructuredOutput } from "./textStructuredOutput.js";
import { uploadModelApiMediaInputs } from "../mediaInputUploadRouter.js";
import { isConfiguredObjectStorageEnabled } from "../objectStorageApi.js";
import { getModelApiBodyResolver, getModelApiEndpointResolver, normalizeApimartNanoBanana2Resolution, normalizeApimartGptImage2Resolution } from "./modelApiResolvers/index.js";
import { buildRunningHubModelApiUrl, getRunningHubProviderProfileId, remapRunningHubModelApiUrl, resolveRunningHubModelApiProfileId, resolveRunningHubModelApiBaseUrl } from "../../src/modules/runningHubProviderProfiles.js";
import { normalizeModelProviderProfileId } from "../../src/modules/modelProviderProfileSelection.js";
import { buildRunningHubCatalogRequest } from "./RunningHubAudioModelApiAdapter.js";
import { buildTextResponsesBody, selectTextMediaExecution } from "./textResponsesRequest.js";
function normalizeManifestOptionKey(_0x563806) {
  return String(_0x563806 || "").trim().toLowerCase();
}
function findVideoAspectRatioField(_0x3b0534) {
  return (Array.isArray(_0x3b0534?.uiSchema?.fields) ? _0x3b0534.uiSchema.fields : []).find(_0x2639d8 => String(_0x2639d8?.id || "").trim() === "aspectRatio");
}
function pickDefaultConcreteVideoAspectRatio(_0xd91dd7) {
  const videoAspectRatioField = findVideoAspectRatioField(_0xd91dd7);
  const _0x30bf6c = Array.isArray(videoAspectRatioField?.options) ? videoAspectRatioField.options : [];
  let _0x2a3749 = "";
  for (const _0x596910 of _0x30bf6c) {
    const _0x1b7ca4 = String(_0x596910?.value ?? _0x596910 ?? "").trim();
    if (_0x1b7ca4 && _0x1b7ca4.includes(":") && !isAdaptiveRatioLabel(_0x1b7ca4)) {
      if (_0x1b7ca4 === "1:1") {
        return _0x1b7ca4;
      }
      if (!_0x2a3749) {
        _0x2a3749 = _0x1b7ca4;
      }
    }
  }
  return _0x2a3749;
}
function resolvePayloadAspectRatioInput(_0x1eb704 = {}, _0x316a98 = null) {
  const _0x3007f9 = _0x1eb704?.generationParams && typeof _0x1eb704.generationParams === "object" && !Array.isArray(_0x1eb704.generationParams) ? _0x1eb704.generationParams : {};
  if (Object.prototype.hasOwnProperty.call(_0x3007f9, "aspectRatio")) {
    return _0x3007f9.aspectRatio;
  }
  for (const _0x5c8d5a of ["aspectRatio", "aspect_ratio", "size"]) {
    if (Object.prototype.hasOwnProperty.call(_0x1eb704 || {}, _0x5c8d5a)) {
      return _0x1eb704[_0x5c8d5a];
    }
  }
  return findVideoAspectRatioField(_0x316a98)?.defaultValue ?? "";
}
function applyVideoAspectRatioExecutionFallback(_0x377619 = {}, _0x14067d = null) {
  if (!findVideoAspectRatioField(_0x14067d)) {
    return _0x377619;
  }
  const ratioPolicy = _0x14067d?.extensions?.ratioPolicy || _0x14067d?.ratioPolicy || {};
  if (ratioPolicy?.preserveAdaptive === true) {
    return _0x377619;
  }
  const payloadAspectRatioInput = resolvePayloadAspectRatioInput(_0x377619, _0x14067d);
  if (!isAdaptiveRatioLabel(payloadAspectRatioInput)) {
    return _0x377619;
  }
  const _0x5bbed8 = String(_0x377619?.resolvedRatioLabel || "").trim();
  const _0x235881 = _0x5bbed8 && !isAdaptiveRatioLabel(_0x5bbed8) ? _0x5bbed8 : pickDefaultConcreteVideoAspectRatio(_0x14067d);
  if (!_0x235881) {
    return _0x377619;
  }
  return {
    ..._0x377619,
    aspectRatio: _0x235881,
    resolvedRatioLabel: _0x235881,
    generationParams: {
      ...(_0x377619.generationParams || {}),
      aspectRatio: _0x235881
    }
  };
}
function mergeRootAspectRatioIntoGenerationParams(_0x9f3977 = {}, _0x358cd0 = {}) {
  const _0x26228f = _0x358cd0 && typeof _0x358cd0 === "object" && !Array.isArray(_0x358cd0) ? {
    ..._0x358cd0
  } : {};
  const _0x2aa9c0 = _0x9f3977?.generationParams && typeof _0x9f3977.generationParams === "object" && !Array.isArray(_0x9f3977.generationParams) ? _0x9f3977.generationParams : {};
  if (Object.prototype.hasOwnProperty.call(_0x2aa9c0, "aspectRatio")) {
    return _0x26228f;
  }
  if (String(_0x9f3977?.resolvedRatioLabel || "").trim()) {
    return _0x26228f;
  }
  if (Object.prototype.hasOwnProperty.call(_0x9f3977 || {}, "aspectRatio") && !isAdaptiveRatioLabel(_0x9f3977.aspectRatio)) {
    _0x26228f.aspectRatio = _0x9f3977.aspectRatio;
  }
  return _0x26228f;
}
function mergeUiSchemaDefaultsIntoPayload(_0x17f77b = {}, _0x45fc8d = null) {
  const _0x4a655a = Array.isArray(_0x45fc8d?.uiSchema?.fields) ? _0x45fc8d.uiSchema.fields : [];
  if (_0x4a655a.length === 0) {
    return _0x17f77b;
  }
  const _0x14deb8 = _0x17f77b?.generationParams && typeof _0x17f77b.generationParams === "object" && !Array.isArray(_0x17f77b.generationParams) ? {
    ..._0x17f77b.generationParams
  } : {};
  _0x4a655a.forEach(_0x51a8ca => {
    const _0x41b999 = String(_0x51a8ca?.id || "").trim();
    if (!_0x41b999 || Object.prototype.hasOwnProperty.call(_0x14deb8, _0x41b999)) {
      return;
    }
    if (_0x41b999 === "aspectRatio" && String(_0x17f77b?.resolvedRatioLabel || "").trim()) {
      _0x14deb8[_0x41b999] = _0x17f77b.resolvedRatioLabel;
      return;
    }
    if (Object.prototype.hasOwnProperty.call(_0x17f77b || {}, _0x41b999)) {
      _0x14deb8[_0x41b999] = _0x17f77b[_0x41b999];
    }
  });
  const _0x551d36 = sanitizeModelUiSchemaParams(_0x45fc8d.modelId, _0x14deb8, {
    includeDefaults: true
  });
  const _0x94754b = {
    ..._0x17f77b,
    generationParams: _0x551d36
  };
  _0x4a655a.forEach(_0x260dae => {
    const _0x3bdca0 = String(_0x260dae?.id || "").trim();
    if (!_0x3bdca0 || Object.prototype.hasOwnProperty.call(_0x94754b, _0x3bdca0)) {
      return;
    }
    if (Object.prototype.hasOwnProperty.call(_0x551d36, _0x3bdca0)) {
      _0x94754b[_0x3bdca0] = _0x551d36[_0x3bdca0];
    }
  });
  return _0x94754b;
}
function resolveMappedModelValue(_0x5e7b71, _0x2c35a6) {
  if (!_0x5e7b71) {
    return "";
  }
  if (typeof _0x5e7b71 === "string") {
    return _0x5e7b71;
  }
  if (typeof _0x5e7b71 !== "object" || Array.isArray(_0x5e7b71)) {
    return "";
  }
  const _0x247458 = String(_0x2c35a6?.imageSize || "").trim().toUpperCase();
  const byImageSize = _0x5e7b71.byImageSize || {};
  return _0x247458 && byImageSize[_0x247458] || _0x5e7b71.default || _0x5e7b71.model || "";
}
function resolveExecutionModelToken(_0x4a06f4, _0x4d0818) {
  let model = _0x4a06f4.model || _0x4d0818.model || "";
  const manifestOptionKey = normalizeManifestOptionKey(_0x4d0818.generationParams?.mode ?? _0x4d0818.mode);
  let _0x23693d = false;
  if (manifestOptionKey && _0x4a06f4.modeModels) {
    const mappedModelValue = resolveMappedModelValue(_0x4a06f4.modeModels[manifestOptionKey], _0x4d0818);
    if (mappedModelValue) {
      model = mappedModelValue;
      _0x23693d = true;
    }
  }
  const manifestOptionKey2 = normalizeManifestOptionKey(_0x4d0818.generationParams?.rhModelRoute ?? _0x4d0818.rhModelRoute);
  if (manifestOptionKey2 && _0x4a06f4.routeModels) {
    const mappedModelValue = resolveMappedModelValue(_0x4a06f4.routeModels[manifestOptionKey2], _0x4d0818);
    if (mappedModelValue) {
      model = mappedModelValue;
      _0x23693d = true;
    }
  }
  if (_0x4a06f4.imageSizeModels && !_0x23693d) {
    const _0x442ce2 = String(_0x4d0818.imageSize || "").trim().toUpperCase();
    model = _0x4a06f4.imageSizeModels[_0x442ce2] || _0x4a06f4.imageSizeModels.default || model;
  }
  return model;
}
function resolveProviderConfig(_0xb04503, _0x9164d, _0x21a7c6) {
  const runningHubProviderProfileId = getRunningHubProviderProfileId(_0x9164d);
  const modelProviderProfileId = normalizeModelProviderProfileId(_0x9164d?.model, runningHubProviderProfileId);
  const _0x31167d = modelProviderProfileId || (_0xb04503 === "runninghub" ? resolveRunningHubModelApiProfileId(_0x9164d?.model, runningHubProviderProfileId) : _0xb04503);
  const providerConfig = _0x21a7c6.getProviderConfig(_0x31167d);
  if (_0xb04503 !== "runninghub") {
    return providerConfig;
  }
  return {
    ...providerConfig,
    apiUrl: resolveRunningHubModelApiBaseUrl(_0x31167d)
  };
}
function resolveApiKey(_0x359225, _0x156b81, _0x15a9e1, _0x92dc0d = null) {
  const providerConfig = _0x92dc0d || resolveProviderConfig(_0x359225, _0x156b81, _0x15a9e1);
  if (_0x359225 === "runninghub") {
    return providerConfig.modelApiKey || _0x156b81.apiKey;
  }
  return providerConfig.apiKey || _0x156b81.apiKey;
}
function isCustomProviderId(_0x15d593) {
  return /^custom_[a-z0-9_-]+$/i.test(String(_0x15d593 || "").trim());
}
const AIC_IMAGE_TASK_PROBE_CONTROL_KEY = "__aicAllowTaskProbe";
const AIC_MODEL_CATALOG_ID_KEY = "__aicModelCatalogId";
function buildModelCatalogIdentity(_0x1fa0d8, _0x137dc3) {
  const _0x5c1d2d = String(_0x137dc3?.modelId || "").trim();
  if (_0x1fa0d8 === "binghuo" && _0x5c1d2d) {
    return {
      [AIC_MODEL_CATALOG_ID_KEY]: _0x5c1d2d
    };
  } else {
    return {};
  }
}
function supportsManifestImageTaskPolling(_0x133453) {
  return Boolean(_0x133453 && (String(_0x133453.urlTemplate || "").trim() || String(_0x133453.mode || "").trim() === "comfyui-history"));
}
function isCustomProviderModelManifest(_0x3ad227) {
  const customProvider = _0x3ad227?.extensions?.customProvider;
  return Boolean(customProvider && typeof customProvider === "object" && !Array.isArray(customProvider));
}
function isSupportedModelApiProvider(_0x344d9c, _0x3d0437 = new Set()) {
  const _0x4d19c9 = String(_0x344d9c || "").trim().toLowerCase();
  return _0x3d0437.has(_0x4d19c9) || isCustomProviderId(_0x4d19c9);
}
function throwMissingApiKey(_0x5545a7) {
  throw ApiError.authError(_0x5545a7, null, "API Key 未配置（厂商：" + (_0x5545a7 || "unknown") + "）");
}
function getManifestMaxInputCount(_0x1fa31f, _0x5a05b1) {
  const _0x5a0a86 = Number(_0x1fa31f?.inputSlots?.maxByKind?.[_0x5a05b1]);
  if (Number.isFinite(_0x5a0a86)) {
    return Math.max(0, _0x5a0a86);
  } else {
    return null;
  }
}
function collectRawImageInputUrls(_0x55d763 = {}, _0x3dfd63 = null) {
  const orderedInputSlotEntries = getOrderedInputSlotEntries(_0x55d763?.inputUrlsBySlot, _0x3dfd63);
  const _0x1caf35 = orderedInputSlotEntries.length > 0 ? orderedInputSlotEntries.map(_0xad5700 => _0xad5700.url) : Array.isArray(_0x55d763?.inputUrls) ? _0x55d763.inputUrls : [];
  return Array.from(new Set(_0x1caf35.map(_0x21f34c => String(_0x21f34c || "").trim()).filter(Boolean)));
}
function collectResolverOwnedImageInputUrls(_0x509177 = {}, _0x512923 = null) {
  const rawImageInputUrls = collectRawImageInputUrls(_0x509177, _0x512923);
  const manifestMaxInputCount = getManifestMaxInputCount(_0x512923, "image");
  if (manifestMaxInputCount === null) {
    return rawImageInputUrls;
  } else {
    return rawImageInputUrls.slice(0, Math.max(0, manifestMaxInputCount));
  }
}
function resolveInputRouteExecutionManifest(_0x256085, _0x2160d2, _0x532e97) {
  const inputRoutes = _0x256085?.extensions?.inputRoutes;
  const _0x3a204e = inputRoutes && typeof inputRoutes === "object" && !Array.isArray(inputRoutes) ? inputRoutes.image : null;
  if (!_0x3a204e || typeof _0x3a204e !== "object" || Array.isArray(_0x3a204e) || collectRawImageInputUrls(_0x2160d2, _0x532e97).length === 0) {
    return _0x256085;
  }
  return {
    ..._0x256085,
    ..._0x3a204e,
    extensions: {
      ...(_0x256085?.extensions || {}),
      ...(_0x3a204e.extensions || {})
    }
  };
}
function isMultipartFormExecution(_0xae4055) {
  return String(_0xae4055?.requestEncoding || "").trim().toLowerCase() === "multipart/form-data";
}
async function resolveMultipartInputImages(_0x44a034, _0x1c53cc, _0x3791ca) {
  if (typeof _0x3791ca.loadInputImageBlob !== "function") {
    throw new Error("Model API multipart image input loader is not available");
  }
  const rawImageInputUrls = collectRawImageInputUrls(_0x44a034, _0x1c53cc);
  const manifestMaxInputCount = getManifestMaxInputCount(_0x1c53cc, "image");
  const _0x76b42d = manifestMaxInputCount === null ? rawImageInputUrls : rawImageInputUrls.slice(0, manifestMaxInputCount);
  const _0x94fab8 = [];
  for (const _0x50d13e of _0x76b42d) {
    const inputImageBlob = await _0x3791ca.loadInputImageBlob(_0x50d13e);
    if (typeof Blob === "undefined" || !(inputImageBlob instanceof Blob)) {
      throw new Error("Model API multipart image input did not resolve to a file");
    }
    _0x94fab8.push(inputImageBlob);
  }
  return _0x94fab8;
}
function multipartFileName(_0x228302, _0x2972d6) {
  const _0x313f72 = String(_0x228302?.type || "").trim().toLowerCase();
  const _0x291946 = _0x313f72 === "image/jpeg" ? "jpg" : _0x313f72 === "image/webp" ? "webp" : _0x313f72 === "image/gif" ? "gif" : "png";
  return "image-" + (_0x2972d6 + 1) + "." + _0x291946;
}
function appendMultipartValue(_0x32cc25, _0x2915af, _0x3ba210, _0x22fc63 = 0) {
  if (_0x3ba210 === undefined || _0x3ba210 === null || _0x3ba210 === "") {
    return;
  }
  if (typeof Blob !== "undefined" && _0x3ba210 instanceof Blob) {
    _0x32cc25.append(_0x2915af, _0x3ba210, multipartFileName(_0x3ba210, _0x22fc63));
    return;
  }
  if (Array.isArray(_0x3ba210)) {
    _0x3ba210.forEach((_0x51be35, _0x2c8257) => appendMultipartValue(_0x32cc25, _0x2915af, _0x51be35, _0x2c8257));
    return;
  }
  if (typeof _0x3ba210 === "object") {
    _0x32cc25.append(_0x2915af, JSON.stringify(_0x3ba210));
    return;
  }
  _0x32cc25.append(_0x2915af, String(_0x3ba210));
}
function buildMultipartFormData(_0x40ab3f = {}) {
  const formData = new FormData();
  Object.entries(_0x40ab3f || {}).forEach(([_0x4580ff, _0x32c607]) => {
    appendMultipartValue(formData, _0x4580ff, _0x32c607);
  });
  return formData;
}
function getImageInputUploadPolicy(execution = {}) {
  if (execution.forceCustomProviderFreeImageHost === true || isCustomProviderModelManifest(execution.modelManifest)) {
    return {
      provider: "freeImageHost",
      inputKinds: ["image"],
      applyInputQualityProfile: true,
      strictUpload: true
    };
  }
  const imageInputUpload = execution.executionManifest?.extensions?.imageInputUpload;
  if (imageInputUpload && typeof imageInputUpload === "object" && !Array.isArray(imageInputUpload)) {
    return imageInputUpload;
  } else {
    return null;
  }
}
function shouldApplyImageInputUploadPolicy(_0x294e9d) {
  if (!_0x294e9d) {
    return false;
  }
  const _0x3c9d88 = Array.isArray(_0x294e9d.inputKinds) ? _0x294e9d.inputKinds.map(_0x546d77 => String(_0x546d77 || "").trim().toLowerCase()) : ["image"];
  return _0x3c9d88.includes("image");
}
function resolveCustomProviderAssetUploadApiUrl(_0x1e26f5, _0x20ceee) {
  const _0xa57939 = String(_0x1e26f5 || "").trim();
  const _0x562117 = String(_0x20ceee || "").trim();
  if (!_0xa57939 || !_0x562117.startsWith("/")) {
    throw new Error("Custom provider asset upload manifest is missing a relative endpoint");
  }
  let _0x51e847;
  let _0x5e530a;
  try {
    _0x51e847 = new URL(_0xa57939);
    _0x5e530a = new URL(_0x562117, _0x51e847.origin);
  } catch {
    throw new Error("Custom provider asset upload manifest has an invalid endpoint");
  }
  if (_0x5e530a.origin !== _0x51e847.origin || _0x5e530a.search || _0x5e530a.hash) {
    throw new Error("Custom provider asset upload endpoint must remain on the provider origin");
  }
  return _0x5e530a.toString();
}
function getCustomProviderAssetUploadOptions(_0x4c55ab, _0x56243) {
  return {
    provider: "customProviderAsset",
    apiUrl: resolveCustomProviderAssetUploadApiUrl(_0x56243, _0x4c55ab.endpoint),
    multipartField: String(_0x4c55ab.multipartField || "file").trim() || "file",
    responsePath: String(_0x4c55ab.responsePath || "url").trim() || "url",
    ...(_0x4c55ab.formFields ? {
      formFields: _0x4c55ab.formFields
    } : {}),
    forceProviderUpload: _0x4c55ab.forceProviderUpload === true,
    allowedExtensions: Array.isArray(_0x4c55ab.allowedExtensions) ? _0x4c55ab.allowedExtensions : [],
    maxBytes: _0x4c55ab.maxBytes,
    uploadTimeout: _0x4c55ab.uploadTimeout,
    compress: _0x4c55ab.compress === true,
    applyInputQualityProfile: _0x4c55ab.applyInputQualityProfile === true,
    strictUpload: _0x4c55ab.strictUpload !== false
  };
}
async function resolveConfiguredImageInputUpload(_0x334443, _0x1bb363, _0x514c10, _0x567ac0, execution = {}) {
  const imageInputUploadPolicy = getImageInputUploadPolicy(execution);
  if (!shouldApplyImageInputUploadPolicy(imageInputUploadPolicy)) {
    return {
      handled: false,
      urls: []
    };
  }
  const _0x5b2340 = String(imageInputUploadPolicy.provider || "").trim();
  const _0x4f6525 = _0x5b2340.toLowerCase().replace(/[\s_-]+/g, "");
  if (_0x4f6525 === "freeimagehost") {
    if (typeof _0x567ac0.processInputImages !== "function") {
      throw new Error((_0x334443 || "modelApi") + " image input upload is not available");
    }
    const _0x524d1d = await uploadModelApiMediaInputs("image", _0x1bb363, _0x567ac0, {
      fallbackProvider: "freeImageHost",
      strictUpload: imageInputUploadPolicy.strictUpload !== false,
      uploadOptions: {
        applyInputQualityProfile: imageInputUploadPolicy.applyInputQualityProfile !== false
      }
    });
    return {
      handled: true,
      urls: _0x524d1d
    };
  }
  if (_0x4f6525 === "apimart") {
    if (typeof _0x567ac0.processInputImages !== "function") {
      throw new Error((_0x334443 || "modelApi") + " image input upload is not available");
    }
    const uploadProviderConfig = getUploadProviderConfig(_0x567ac0, "apimart");
    const _0x4108b2 = await uploadModelApiMediaInputs("image", _0x1bb363, _0x567ac0, {
      apiKey: uploadProviderConfig.apiKey || "",
      apiUrl: uploadProviderConfig.apiUrl,
      fallbackProvider: "apimart",
      strictUpload: imageInputUploadPolicy.strictUpload !== false,
      uploadOptions: {
        applyInputQualityProfile: imageInputUploadPolicy.applyInputQualityProfile !== false,
        permanent: imageInputUploadPolicy.permanent === true,
        uploadTimeout: imageInputUploadPolicy.uploadTimeout
      }
    });
    return {
      handled: true,
      urls: _0x4108b2
    };
  }
  if (_0x4f6525 === "grsai") {
    if (typeof _0x567ac0.processInputImages !== "function") {
      throw new Error((_0x334443 || "modelApi") + " image input upload is not available");
    }
    const uploadProviderConfig = getUploadProviderConfig(_0x567ac0, "grsai");
    const _0x4ca9ec = await uploadModelApiMediaInputs("image", _0x1bb363, _0x567ac0, {
      apiKey: uploadProviderConfig.apiKey || "",
      fallbackProvider: "grsai",
      strictUpload: imageInputUploadPolicy.strictUpload !== false,
      uploadOptions: {
        applyInputQualityProfile: imageInputUploadPolicy.applyInputQualityProfile !== false
      }
    });
    return {
      handled: true,
      urls: _0x4ca9ec
    };
  }
  if (_0x4f6525 === "runninghub") {
    if (typeof _0x567ac0.processInputImages !== "function") {
      throw new Error((_0x334443 || "modelApi") + " image input upload is not available");
    }
    const uploadProviderConfig = getUploadProviderConfig(_0x567ac0, "runninghub");
    const _0x55db75 = await uploadModelApiMediaInputs("image", _0x1bb363, _0x567ac0, {
      apiKey: uploadProviderConfig.modelApiKey || uploadProviderConfig.apiKey || "",
      apiUrl: uploadProviderConfig.apiUrl,
      providerProfileId: "runninghub",
      fallbackProvider: "runninghub",
      strictUpload: imageInputUploadPolicy.strictUpload !== false,
      uploadOptions: {
        applyInputQualityProfile: imageInputUploadPolicy.applyInputQualityProfile !== false
      }
    });
    return {
      handled: true,
      urls: _0x55db75
    };
  }
  if (_0x4f6525 === "volcenginefiles") {
    if (typeof _0x567ac0.uploadInputsToVolcengineFiles !== "function") {
      throw new Error("Volcengine file upload is not available");
    }
    const _0x3894ec = await _0x567ac0.uploadInputsToVolcengineFiles(_0x1bb363, _0x514c10, {
      baseUrl: execution.baseUrl,
      kind: "image",
      model: execution.executionManifest?.model
    });
    return {
      handled: true,
      urls: _0x3894ec
    };
  }
  if (_0x4f6525 === "customproviderasset") {
    if (typeof _0x567ac0.processInputImages !== "function") {
      throw new Error((_0x334443 || "modelApi") + " image input upload is not available");
    }
    const customProviderAssetUploadOptions = getCustomProviderAssetUploadOptions(imageInputUploadPolicy, execution.baseUrl);
    const _0x583656 = await uploadModelApiMediaInputs("image", _0x1bb363, _0x567ac0, {
      apiKey: _0x514c10,
      fallbackProvider: "customProviderAsset",
      strictUpload: imageInputUploadPolicy.strictUpload !== false,
      uploadOptions: customProviderAssetUploadOptions
    });
    return {
      handled: true,
      urls: _0x583656
    };
  }
  throw new Error("Unsupported image input upload provider: " + _0x5b2340);
}
function getMediaInputUploadPolicy(execution = {}, _0x1d0e23) {
  const _0x18ab41 = String(_0x1d0e23 || "").trim().toLowerCase();
  const _0x3f38f9 = _0x18ab41 === "video" ? "videoInputUpload" : _0x18ab41 === "audio" ? "audioInputUpload" : "";
  const _0x5026ce = _0x3f38f9 ? execution.executionManifest?.extensions?.[_0x3f38f9] : null;
  if (_0x5026ce && typeof _0x5026ce === "object" && !Array.isArray(_0x5026ce)) {
    return _0x5026ce;
  } else {
    return null;
  }
}
function shouldApplyMediaInputUploadPolicy(_0x4ff596, _0x301134) {
  if (!_0x4ff596) {
    return false;
  }
  const _0x429db8 = String(_0x301134 || "").trim().toLowerCase();
  const _0x19d988 = Array.isArray(_0x4ff596.inputKinds) ? _0x4ff596.inputKinds.map(_0x150e27 => String(_0x150e27 || "").trim().toLowerCase()) : [_0x429db8];
  return _0x19d988.includes(_0x429db8);
}
function getUploadProviderConfig(_0x3b0aed, _0x2d17c8) {
  if (typeof _0x3b0aed.getProviderConfig === "function") {
    return _0x3b0aed.getProviderConfig(_0x2d17c8);
  } else {
    return {};
  }
}
async function resolveConfiguredMediaInputUpload(_0x29fe00, _0x37ea62, _0x4b5062, _0x87d967, _0x13723c, _0x4dbc6a = {}) {
  const mediaInputUploadPolicy = getMediaInputUploadPolicy(_0x4dbc6a, _0x37ea62);
  if (!shouldApplyMediaInputUploadPolicy(mediaInputUploadPolicy, _0x37ea62)) {
    return {
      handled: false,
      urls: []
    };
  }
  const _0x1c8362 = String(mediaInputUploadPolicy.provider || "").trim();
  const _0x589f44 = _0x1c8362.toLowerCase().replace(/[\s_-]+/g, "");
  if (_0x589f44 === "runninghub") {
    const _0x22374b = await uploadModelApiMediaInputs(_0x37ea62, _0x4b5062, _0x13723c, {
      strictUpload: mediaInputUploadPolicy.strictUpload !== false,
      ...(_0x29fe00 === "runninghub" ? {
        apiKey: _0x87d967,
        apiUrl: _0x4dbc6a.baseUrl,
        providerProfileId: _0x4dbc6a.providerProfileId
      } : {})
    });
    return {
      handled: true,
      urls: _0x22374b
    };
  }
  if (_0x589f44 === "customproviderasset") {
    if (_0x37ea62 === "video" && typeof _0x13723c.processInputVideos !== "function" || _0x37ea62 === "audio" && typeof _0x13723c.processInputAudios !== "function") {
      throw new Error((_0x29fe00 || "modelApi") + " " + _0x37ea62 + " input upload is not available");
    }
    const customProviderAssetUploadOptions = getCustomProviderAssetUploadOptions(mediaInputUploadPolicy, _0x4dbc6a.baseUrl);
    const _0x5ba6e9 = await uploadModelApiMediaInputs(_0x37ea62, _0x4b5062, _0x13723c, {
      apiKey: _0x87d967,
      fallbackProvider: "customProviderAsset",
      strictUpload: mediaInputUploadPolicy.strictUpload !== false,
      uploadOptions: customProviderAssetUploadOptions
    });
    return {
      handled: true,
      urls: _0x5ba6e9
    };
  }
  throw new Error("Unsupported " + _0x37ea62 + " input upload provider: " + _0x1c8362);
}
async function resolveInputImages(_0x1bd352, _0xd314b5, _0x19a76e, _0xdb4c53, execution = {}) {
  const manifestMaxInputCount = getManifestMaxInputCount(execution.modelManifest, "image");
  if (manifestMaxInputCount === 0) {
    return [];
  }
  const _0x42e7ae = Array.isArray(_0xd314b5.inputUrls) ? _0xd314b5.inputUrls : [];
  if (_0x42e7ae.length === 0) {
    return [];
  }
  const _0x460509 = manifestMaxInputCount === null ? _0x42e7ae : _0x42e7ae.slice(0, manifestMaxInputCount);
  assertNoUnsupportedApimartAssetUrls(_0x1bd352, _0x460509, execution, "image");
  const configuredImageInputUpload = await resolveConfiguredImageInputUpload(_0x1bd352, _0x460509, _0x19a76e, _0xdb4c53, execution);
  if (configuredImageInputUpload.handled) {
    return configuredImageInputUpload.urls;
  }
  if (_0x1bd352 === "ppio") {
    const _0x381c55 = await uploadModelApiMediaInputs("image", _0x460509, _0xdb4c53, {
      strictUpload: true,
      uploadOptions: {
        applyInputQualityProfile: true
      }
    });
    if (_0x381c55.length === 0) {
      throw new Error("参考图片上传失败：未返回有效图片地址，已停止生成，请重试或重新选择图片");
    }
    return _0x381c55;
  }
  if (_0x1bd352 === "volcengine") {
    if (typeof _0xdb4c53.uploadInputsToVolcengineFiles !== "function") {
      throw new Error("Volcengine file upload is not available");
    }
    return _0xdb4c53.uploadInputsToVolcengineFiles(_0x460509, _0x19a76e, {
      baseUrl: execution.baseUrl,
      kind: "image",
      model: execution.executionManifest?.model
    });
  }
  const _0x56a4a3 = _0x1bd352 === "apimart" || _0x1bd352 === "grsai" || _0x1bd352 === "runninghub";
  const _0x211781 = _0x1bd352 === "apimart" || _0x1bd352 === "runninghub";
  return uploadModelApiMediaInputs("image", _0x460509, _0xdb4c53, {
    ...(_0x56a4a3 ? {
      apiKey: _0x19a76e,
      fallbackProvider: _0x1bd352
    } : {}),
    strictUpload: true,
    ...(_0x211781 ? {
      apiUrl: execution.baseUrl,
      providerProfileId: _0xd314b5.providerProfileId
    } : {}),
    uploadOptions: {
      applyInputQualityProfile: true
    }
  });
}
function normalizeInputUrlsBySlot(_0x5a1825) {
  if (!_0x5a1825 || typeof _0x5a1825 !== "object" || Array.isArray(_0x5a1825)) {
    return {};
  }
  return Object.fromEntries(Object.entries(_0x5a1825).map(([_0x418802, _0xa5dff8]) => [String(_0x418802 || "").trim(), String(_0xa5dff8 || "").trim()]).filter(([_0x5ecf1f, _0x372a99]) => _0x5ecf1f && _0x372a99));
}
function getOrderedInputSlotEntries(_0x5a06b5 = {}, _0x4a7c54 = null) {
  const inputUrlsBySlot = normalizeInputUrlsBySlot(_0x5a06b5);
  const _0x226e1a = Array.isArray(_0x4a7c54?.inputSlots?.fixedSlots) ? _0x4a7c54.inputSlots.fixedSlots : [];
  const map = new Map(_0x226e1a.map(_0x24aede => [String(_0x24aede?.id || "").trim(), String(_0x24aede?.kind || "").trim().toLowerCase()]).filter(([_0x13f3a2]) => _0x13f3a2));
  const _0x5cc52c = _0x226e1a.filter(_0x38046b => String(_0x38046b?.kind || "").trim().toLowerCase() === "image").map(_0x3bec8a => String(_0x3bec8a?.id || "").trim()).filter(Boolean);
  const set = new Set();
  const _0x2ec4ee = [];
  _0x5cc52c.forEach(_0x1cbec2 => {
    const _0x104d4e = inputUrlsBySlot[_0x1cbec2];
    if (!_0x104d4e || set.has(_0x1cbec2)) {
      return;
    }
    _0x2ec4ee.push({
      slot: _0x1cbec2,
      url: _0x104d4e
    });
    set.add(_0x1cbec2);
  });
  Object.entries(inputUrlsBySlot).forEach(([_0x199d98, _0x1dac3d]) => {
    if (set.has(_0x199d98)) {
      return;
    }
    const _0x7b5d44 = map.get(_0x199d98);
    if (_0x7b5d44 && _0x7b5d44 !== "image") {
      return;
    }
    _0x2ec4ee.push({
      slot: _0x199d98,
      url: _0x1dac3d
    });
    set.add(_0x199d98);
  });
  return _0x2ec4ee;
}
async function resolveInputImagesBySlot(_0x217e00, _0x2ae81f, _0x2d0736, _0xaf221b, execution = {}) {
  const orderedInputSlotEntries = getOrderedInputSlotEntries(_0x2ae81f?.inputUrlsBySlot, execution.modelManifest);
  if (orderedInputSlotEntries.length === 0) {
    return {};
  }
  const manifestMaxInputCount = getManifestMaxInputCount(execution.modelManifest, "image");
  const _0x3f1f4f = manifestMaxInputCount === null ? orderedInputSlotEntries : orderedInputSlotEntries.slice(0, Math.max(0, manifestMaxInputCount));
  const inputImages = await resolveInputImages(_0x217e00, {
    ..._0x2ae81f,
    inputUrls: _0x3f1f4f.map(_0x5c0c33 => _0x5c0c33.url)
  }, _0x2d0736, _0xaf221b, execution);
  return Object.fromEntries(_0x3f1f4f.map((_0x44a285, _0x1b8974) => [_0x44a285.slot, String(inputImages[_0x1b8974] || "").trim()]).filter(([, _0x5a57fe]) => _0x5a57fe));
}
function normalizeInputList(_0x5edc57) {
  if (Array.isArray(_0x5edc57)) {
    return _0x5edc57.map(_0x2a5b3a => String(_0x2a5b3a || "").trim()).filter(Boolean);
  } else {
    return [];
  }
}
function isApimartPrivateAssetUrl(_0x50c5d0) {
  return /^asset:\/\//i.test(String(_0x50c5d0 || "").trim());
}
function assertNoUnsupportedApimartAssetUrls(_0x4ccdaf, _0x384537, execution = {}, _0x253909 = "image") {
  if (String(_0x4ccdaf || "").trim().toLowerCase() !== "apimart") {
    return;
  }
  if (execution.executionManifest?.extensions?.allowApimartAssetUrls === true) {
    return;
  }
  const _0x1aedc9 = normalizeInputList(_0x384537).find(isApimartPrivateAssetUrl);
  if (!_0x1aedc9) {
    return;
  }
  const _0x448d85 = _0x253909 === "video" ? "视频" : _0x253909 === "audio" ? "音频" : "图片";
  throw new Error("APIMart " + _0x448d85 + "输入不支持 asset:// 私有素材 URL；请连接原始素材，或使用可公网访问的 " + _0x448d85 + " URL 后重试");
}
function collectVideoInputUrls(_0x2d6517) {
  return Array.from(new Set([String(_0x2d6517.videoUrl || "").trim(), ...normalizeInputList(_0x2d6517.videos), ...normalizeInputList(_0x2d6517.videoUrls)].filter(Boolean)));
}
function collectAudioInputUrls(_0x13e4d3) {
  return Array.from(new Set([String(_0x13e4d3.audioUrl || "").trim(), ...normalizeInputList(_0x13e4d3.audios), ...normalizeInputList(_0x13e4d3.audioUrls)].filter(Boolean)));
}
function collectVideoImageInputUrls(_0x12cb51) {
  const _0x57e672 = Array.isArray(_0x12cb51.images) ? _0x12cb51.images : Array.isArray(_0x12cb51.inputUrls) ? _0x12cb51.inputUrls : [];
  return Array.from(new Set(_0x57e672.map(_0x2278a4 => String(_0x2278a4 || "").trim()).filter(Boolean)));
}
function validateStrictVideoInputCounts(_0x36a3b9, _0x22368b, _0x131211) {
  if (_0x131211?.extensions?.strictInputCounts !== true) {
    return;
  }
  const _0x5724d1 = {
    image: Array.from(new Set([...collectRawImageInputUrls(_0x36a3b9, _0x22368b), ...collectVideoImageInputUrls(_0x36a3b9)])),
    video: collectVideoInputUrls(_0x36a3b9),
    audio: collectAudioInputUrls(_0x36a3b9)
  };
  const _0x1cc04f = {
    image: "参考图",
    video: "参考视频",
    audio: "参考音频"
  };
  for (const [_0x4de780, _0x2b6611] of Object.entries(_0x5724d1)) {
    const manifestMaxInputCount = getManifestMaxInputCount(_0x22368b, _0x4de780);
    const allowedKinds = _0x22368b?.inputSlots?.allowedKinds;
    const _0x3bc903 = manifestMaxInputCount === null && Array.isArray(allowedKinds) && !allowedKinds.map(_0x1afbb9 => String(_0x1afbb9 || "").trim()).includes(_0x4de780) ? 0 : manifestMaxInputCount;
    if (_0x3bc903 !== null && _0x2b6611.length > _0x3bc903) {
      throw new Error((_0x22368b.displayName || "当前模型") + "最多支持 " + _0x3bc903 + " 个" + _0x1cc04f[_0x4de780] + "，当前传入 " + _0x2b6611.length + " 个，请删减后重试");
    }
  }
}
function resolveStrictUiSchemaFieldLabel(_0x230cf5) {
  const _0x5bf7bd = String(_0x230cf5?.id || "").trim();
  const _0x4bab2e = {
    aspectRatio: "比例",
    batchSize: "生成数量",
    imageSize: "图片分辨率",
    qualityLevel: "质量"
  };
  return _0x4bab2e[_0x5bf7bd] || String(_0x230cf5?.label || _0x5bf7bd || "参数").trim();
}
function readExplicitUiSchemaValue(_0x33901f, _0x30a579) {
  const _0x1ca446 = _0x33901f?.generationParams && typeof _0x33901f.generationParams === "object" && !Array.isArray(_0x33901f.generationParams) ? _0x33901f.generationParams : {};
  if (Object.prototype.hasOwnProperty.call(_0x1ca446, _0x30a579)) {
    return {
      provided: true,
      value: _0x1ca446[_0x30a579]
    };
  }
  if (Object.prototype.hasOwnProperty.call(_0x33901f || {}, _0x30a579)) {
    return {
      provided: true,
      value: _0x33901f[_0x30a579]
    };
  }
  return {
    provided: false,
    value: undefined
  };
}
function isSameStrictUiSchemaOption(_0x2c955d, _0x5c6af6) {
  const _0x16d814 = Number(_0x2c955d);
  const _0x5e0e84 = Number(_0x5c6af6);
  if (String(_0x2c955d ?? "").trim() !== "" && String(_0x5c6af6 ?? "").trim() !== "" && Number.isFinite(_0x16d814) && Number.isFinite(_0x5e0e84)) {
    return _0x16d814 === _0x5e0e84;
  }
  return String(_0x2c955d ?? "").trim().toLowerCase() === String(_0x5c6af6 ?? "").trim().toLowerCase();
}
function validateStrictModelUiSchemaParams(_0x3019c1, _0x4736fe, _0x2bda52) {
  if (_0x2bda52?.extensions?.strictUiSchemaParams !== true) {
    return;
  }
  const _0x362c44 = Array.isArray(_0x4736fe?.uiSchema?.fields) ? _0x4736fe.uiSchema.fields : [];
  const _0x34e12e = String(_0x4736fe?.displayName || _0x4736fe?.modelId || "当前模型").trim();
  for (const _0x29ced9 of _0x362c44) {
    const _0x268103 = String(_0x29ced9?.id || "").trim();
    if (!_0x268103) {
      continue;
    }
    const explicitUiSchemaValue = readExplicitUiSchemaValue(_0x3019c1, _0x268103);
    if (!explicitUiSchemaValue.provided || explicitUiSchemaValue.value === undefined || explicitUiSchemaValue.value === null || String(explicitUiSchemaValue.value).trim() === "") {
      continue;
    }
    const _0x5b8ae7 = (Array.isArray(_0x29ced9?.options) ? _0x29ced9.options : []).map(_0x1cc859 => _0x1cc859 && typeof _0x1cc859 === "object" && !Array.isArray(_0x1cc859) ? _0x1cc859.value : _0x1cc859);
    const strictUiSchemaFieldLabel = resolveStrictUiSchemaFieldLabel(_0x29ced9);
    if (_0x5b8ae7.length > 0 && !_0x5b8ae7.some(_0x81a406 => isSameStrictUiSchemaOption(_0x81a406, explicitUiSchemaValue.value))) {
      throw new Error("便宜渠道 " + _0x34e12e + " 的" + strictUiSchemaFieldLabel + "不支持“" + explicitUiSchemaValue.value + "”，可选：" + _0x5b8ae7.join(" / "));
    }
    const _0x2b9d48 = String(_0x29ced9?.type || "").trim().toLowerCase();
    if (_0x2b9d48 === "toggle") {
      const _0x17f921 = String(explicitUiSchemaValue.value).trim().toLowerCase();
      if (explicitUiSchemaValue.value !== true && explicitUiSchemaValue.value !== false && !["true", "false", "1", "0", "yes", "no", "on", "off"].includes(_0x17f921)) {
        throw new Error("便宜渠道 " + _0x34e12e + " 的" + strictUiSchemaFieldLabel + "只能开启或关闭");
      }
      continue;
    }
    if (!["slider", "stepper"].includes(_0x2b9d48) || _0x5b8ae7.length > 0) {
      continue;
    }
    const _0x183e36 = Number(explicitUiSchemaValue.value);
    const _0x2716e8 = Number(_0x29ced9?.min);
    const _0x44cecf = Number(_0x29ced9?.max);
    const _0x59968b = Number(_0x29ced9?.step);
    if (!Number.isFinite(_0x183e36)) {
      throw new Error("便宜渠道 " + _0x34e12e + " 的" + strictUiSchemaFieldLabel + "必须是数字");
    }
    if (Number.isFinite(_0x2716e8) && _0x183e36 < _0x2716e8) {
      throw new Error("便宜渠道 " + _0x34e12e + " 的" + strictUiSchemaFieldLabel + "不能小于 " + _0x2716e8);
    }
    if (Number.isFinite(_0x44cecf) && _0x183e36 > _0x44cecf) {
      throw new Error("便宜渠道 " + _0x34e12e + " 的" + strictUiSchemaFieldLabel + "不能大于 " + _0x44cecf);
    }
    if (Number.isFinite(_0x59968b) && _0x59968b > 0 && Number.isFinite(_0x2716e8) && Math.abs((_0x183e36 - _0x2716e8) / _0x59968b - Math.round((_0x183e36 - _0x2716e8) / _0x59968b)) > 1e-9) {
      throw new Error("便宜渠道 " + _0x34e12e + " 的" + strictUiSchemaFieldLabel + "必须按 " + _0x59968b + " 递增");
    }
  }
}
function validateStrictImageInputCounts(_0x349e48, _0x5e4431, _0x3dd8f8) {
  if (_0x3dd8f8?.extensions?.strictInputCounts !== true) {
    return;
  }
  const manifestMaxInputCount = getManifestMaxInputCount(_0x5e4431, "image");
  if (manifestMaxInputCount === null) {
    return;
  }
  const _0x48f2be = Array.from(new Set([...collectRawImageInputUrls(_0x349e48, _0x5e4431), ...(Array.isArray(_0x349e48?.images) ? _0x349e48.images : [])].map(_0x503f88 => String(_0x503f88 || "").trim()).filter(Boolean)));
  if (_0x48f2be.length <= manifestMaxInputCount) {
    return;
  }
  throw new Error((_0x5e4431.displayName || "当前模型") + "最多支持 " + manifestMaxInputCount + " 张参考图，当前传入 " + _0x48f2be.length + " 张，请删减后重试");
}
function omitSlotImageUrlsFromVideoInputs(_0x3c96b1 = {}) {
  const set = new Set(Object.values(normalizeInputUrlsBySlot(_0x3c96b1.inputUrlsBySlot)).map(_0x13995d => String(_0x13995d || "").trim()).filter(Boolean));
  if (set.size === 0) {
    return _0x3c96b1;
  }
  const _0x1b0af8 = _0x181881 => Array.isArray(_0x181881) ? _0x181881.filter(_0x5eccc2 => !set.has(String(_0x5eccc2 || "").trim())) : _0x181881;
  return {
    ..._0x3c96b1,
    images: _0x1b0af8(_0x3c96b1.images),
    inputUrls: _0x1b0af8(_0x3c96b1.inputUrls)
  };
}
const VIDEO_MODEL_API_PROVIDERS = new Set(["bailian", "agnes", "apimart", "binghuo", "grsai", "minimax", "runninghub", "volcengine"]);
const IMAGE_MODEL_API_PROVIDERS = new Set(["bailian", "agnes", "apimart", "binghuo", "ppio", "grsai", "runninghub", "volcengine"]);
const AUDIO_MODEL_API_PROVIDERS = new Set(["volcengine-speech"]);
function getProviderUploadLabel(_0x9cac7e) {
  const _0x4b7d29 = String(_0x9cac7e || "").trim().toLowerCase();
  if (_0x4b7d29 === "agnes") {
    return "Agnes AI";
  }
  if (_0x4b7d29 === "runninghub") {
    return "RunningHub";
  }
  if (_0x4b7d29 === "apimart") {
    return "APIMART";
  }
  if (_0x4b7d29 === "volcengine") {
    return "Volcengine";
  }
  return _0x4b7d29 || "Model API";
}
function isVolcengineContentGenerationMediaUrl(_0x50d315) {
  return /^(?:https?:|asset:\/\/)/i.test(String(_0x50d315 || "").trim());
}
function getVolcengineContentGenerationMediaLabel(_0x59d806) {
  if (_0x59d806 === "image") {
    return "图片";
  }
  if (_0x59d806 === "video") {
    return "视频";
  }
  if (_0x59d806 === "audio") {
    return "音频";
  }
  return "素材";
}
function isVolcengineFileId(_0x49a58c) {
  return /^file-[A-Za-z0-9_-]+/.test(String(_0x49a58c || "").trim());
}
function throwVolcengineFilesApiInputError(_0x4c8506) {
  const volcengineContentGenerationMediaLabel = getVolcengineContentGenerationMediaLabel(_0x4c8506);
  throw new Error("Volcengine Seedance " + volcengineContentGenerationMediaLabel + " input cannot use Files API file_id directly; use a public URL or asset:// asset ID");
}
function assertNoVolcengineFileIds(_0x29d955, _0x5b8839) {
  for (const _0x426a53 of normalizeInputList(_0x29d955)) {
    if (isVolcengineFileId(_0x426a53)) {
      throwVolcengineFilesApiInputError(_0x5b8839);
    }
  }
}
function resolveVolcengineContentGenerationMediaUrls(_0x3b6509, _0x2393d4) {
  const volcengineContentGenerationMediaLabel = getVolcengineContentGenerationMediaLabel(_0x2393d4);
  const _0xefb603 = [];
  for (const _0x53058a of normalizeInputList(_0x3b6509)) {
    if (isVolcengineContentGenerationMediaUrl(_0x53058a)) {
      _0xefb603.push(_0x53058a);
      continue;
    }
    if (isVolcengineFileId(_0x53058a)) {
      throwVolcengineFilesApiInputError(_0x2393d4);
    }
    throw new Error("Volcengine Seedance " + volcengineContentGenerationMediaLabel + " input needs a public URL or asset:// asset ID; local files require an upload channel that returns a model-usable URL");
  }
  return _0xefb603;
}
async function resolveVideoInputImages(_0xeea64c, _0x8343cc, _0x59a8cb, execution = {}) {
  const _0x59383d = String(execution.provider || "apimart").trim().toLowerCase();
  const providerUploadLabel = getProviderUploadLabel(_0x59383d);
  const manifestMaxInputCount = getManifestMaxInputCount(execution.modelManifest, "image");
  if (manifestMaxInputCount === 0) {
    return [];
  }
  const videoImageInputUrls = collectVideoImageInputUrls(_0xeea64c);
  if (videoImageInputUrls.length === 0) {
    return [];
  }
  const _0x941a1f = manifestMaxInputCount === null ? videoImageInputUrls : videoImageInputUrls.slice(0, Math.max(0, manifestMaxInputCount));
  if (_0x59383d === "volcengine") {
    assertNoVolcengineFileIds(_0x941a1f, "image");
  }
  assertNoUnsupportedApimartAssetUrls(_0x59383d, _0x941a1f, execution, "image");
  const configuredImageInputUpload = await resolveConfiguredImageInputUpload(_0x59383d, _0x941a1f, _0x8343cc, _0x59a8cb, execution);
  if (configuredImageInputUpload.handled) {
    if (Array.isArray(configuredImageInputUpload.urls)) {
      return configuredImageInputUpload.urls.map(_0x146aec => String(_0x146aec || "").trim()).filter(Boolean);
    } else {
      return [];
    }
  }
  if (_0x59383d === "volcengine") {
    if (isConfiguredObjectStorageEnabled()) {
      return await uploadModelApiMediaInputs("image", _0x941a1f, _0x59a8cb, {
        strictUpload: true
      });
    }
    return resolveVolcengineContentGenerationMediaUrls(_0x941a1f, "image");
  }
  if (typeof _0x59a8cb.processInputImages !== "function") {
    throw new Error(providerUploadLabel + " image input upload is not available");
  }
  const _0x7e10e0 = _0x59383d === "apimart" || _0x59383d === "grsai" || _0x59383d === "runninghub";
  const _0xce8c23 = _0x59383d === "apimart" || _0x59383d === "runninghub";
  const _0x3dd682 = await uploadModelApiMediaInputs("image", _0x941a1f, _0x59a8cb, {
    ...(_0x7e10e0 ? {
      apiKey: _0x8343cc,
      fallbackProvider: _0x59383d
    } : {}),
    ...(_0xce8c23 ? {
      apiUrl: execution.baseUrl,
      providerProfileId: _0xeea64c.providerProfileId
    } : {}),
    uploadOptions: {
      applyInputQualityProfile: true
    },
    strictUpload: true
  });
  if (Array.isArray(_0x3dd682)) {
    return _0x3dd682.map(_0x518bbd => String(_0x518bbd || "").trim()).filter(Boolean);
  } else {
    return [];
  }
}
async function resolveInputVideos(_0x3a612d, _0x34df9a, _0x1ca515, execution = {}) {
  const _0x137e9d = String(execution.provider || "apimart").trim().toLowerCase();
  const providerUploadLabel = getProviderUploadLabel(_0x137e9d);
  const manifestMaxInputCount = getManifestMaxInputCount(execution.modelManifest, "video");
  if (manifestMaxInputCount === 0) {
    return [];
  }
  const videoInputUrls = collectVideoInputUrls(_0x3a612d);
  if (videoInputUrls.length === 0) {
    return [];
  }
  const _0x9f2069 = manifestMaxInputCount === null ? videoInputUrls : videoInputUrls.slice(0, manifestMaxInputCount);
  if (_0x137e9d === "volcengine") {
    assertNoVolcengineFileIds(_0x9f2069, "video");
  }
  assertNoUnsupportedApimartAssetUrls(_0x137e9d, _0x9f2069, execution, "video");
  const configuredMediaInputUpload = await resolveConfiguredMediaInputUpload(_0x137e9d, "video", _0x9f2069, _0x34df9a, _0x1ca515, execution);
  if (configuredMediaInputUpload.handled) {
    if (Array.isArray(configuredMediaInputUpload.urls)) {
      return configuredMediaInputUpload.urls.map(_0x185950 => String(_0x185950 || "").trim()).filter(Boolean);
    } else {
      return [];
    }
  }
  if (_0x137e9d === "volcengine") {
    if (isConfiguredObjectStorageEnabled()) {
      return await uploadModelApiMediaInputs("video", _0x9f2069, _0x1ca515, {
        strictUpload: true
      });
    }
    return resolveVolcengineContentGenerationMediaUrls(_0x9f2069, "video");
  }
  if (typeof _0x1ca515.processInputVideos !== "function") {
    throw new Error(providerUploadLabel + "：缺少视频上传能力，请更新应用后重试");
  }
  const _0x391e34 = await uploadModelApiMediaInputs("video", _0x9f2069, _0x1ca515, {
    strictUpload: true,
    ...(_0x137e9d === "runninghub" ? {
      apiKey: _0x34df9a,
      apiUrl: execution.baseUrl,
      providerProfileId: _0x3a612d.providerProfileId
    } : {})
  });
  if (!Array.isArray(_0x391e34) || _0x391e34.length === 0) {
    throw new Error(providerUploadLabel + " 视频上传失败：未返回有效视频地址，请重试或重新选择视频");
  }
  return _0x391e34.map(_0x94d332 => String(_0x94d332 || "").trim()).filter(Boolean);
}
async function resolveInputAudios(_0x48bba0, _0x423ada, _0x420495, execution = {}) {
  const _0x2c6b12 = String(execution.provider || "apimart").trim().toLowerCase();
  const providerUploadLabel = getProviderUploadLabel(_0x2c6b12);
  const manifestMaxInputCount = getManifestMaxInputCount(execution.modelManifest, "audio");
  if (manifestMaxInputCount === 0) {
    return [];
  }
  const audioInputUrls = collectAudioInputUrls(_0x48bba0);
  if (audioInputUrls.length === 0) {
    return [];
  }
  const _0x25b967 = manifestMaxInputCount === null ? audioInputUrls : audioInputUrls.slice(0, manifestMaxInputCount);
  if (_0x2c6b12 === "volcengine") {
    assertNoVolcengineFileIds(_0x25b967, "audio");
  }
  assertNoUnsupportedApimartAssetUrls(_0x2c6b12, _0x25b967, execution, "audio");
  const configuredMediaInputUpload = await resolveConfiguredMediaInputUpload(_0x2c6b12, "audio", _0x25b967, _0x423ada, _0x420495, execution);
  if (configuredMediaInputUpload.handled) {
    if (Array.isArray(configuredMediaInputUpload.urls)) {
      return configuredMediaInputUpload.urls.map(_0x41c79d => String(_0x41c79d || "").trim()).filter(Boolean);
    } else {
      return [];
    }
  }
  if (_0x2c6b12 === "volcengine") {
    if (isConfiguredObjectStorageEnabled()) {
      return await uploadModelApiMediaInputs("audio", _0x25b967, _0x420495, {
        strictUpload: true
      });
    }
    return resolveVolcengineContentGenerationMediaUrls(_0x25b967, "audio");
  }
  if (typeof _0x420495.processInputAudios !== "function") {
    throw new Error(providerUploadLabel + "：缺少音频上传能力，请更新应用后重试");
  }
  const _0x399ff1 = await uploadModelApiMediaInputs("audio", _0x25b967, _0x420495, {
    strictUpload: true,
    ...(_0x2c6b12 === "runninghub" ? {
      apiKey: _0x423ada,
      apiUrl: execution.baseUrl,
      providerProfileId: _0x48bba0.providerProfileId
    } : {})
  });
  if (!Array.isArray(_0x399ff1) || _0x399ff1.length === 0) {
    throw new Error(providerUploadLabel + " 音频上传失败：未返回有效音频地址，请重试或重新选择音频");
  }
  return _0x399ff1.map(_0x121985 => String(_0x121985 || "").trim()).filter(Boolean);
}
function resolveProviderRatioSize(_0x28b212, {
  context: _0x824cf
}) {
  const payload = _0x824cf.payload || {};
  if (payload.suppressAspectRatio) {
    return undefined;
  }
  const _0x3699d4 = String(_0x28b212 || payload.resolvedRatioLabel || payload.aspectRatio || "").trim().toLowerCase();
  const _0x1f3e2f = _0x3699d4 === "auto" || _0x3699d4 === "adaptive" || _0x3699d4 === "default" || _0x3699d4 === "自适应";
  const apimartSeedreamPolicy = getApimartSeedreamPolicy(_0x824cf);
  if (apimartSeedreamPolicy.preserveAdaptiveInputRatio === true && _0x1f3e2f && hasSeedreamInputImages(_0x824cf)) {
    return "auto";
  }
  const resolution = _0x824cf.body?.resolution || payload.imageSize || "2K";
  const providerRatioPayload = resolveProviderRatioPayload({
    provider: _0x824cf.provider,
    model: payload.model,
    ratioLabel: _0x28b212 || payload.resolvedRatioLabel || payload.aspectRatio,
    imageSize: resolution,
    suppressAspectRatio: payload.suppressAspectRatio
  });
  return providerRatioPayload?.params?.size || undefined;
}
function normalizeCustomProviderOpenAiImageSize(_0x200a6e, {
  context: _0x397e69
} = {}) {
  const payload = _0x397e69?.payload || {};
  const _0x44bf09 = String(_0x200a6e || payload?.generationParams?.imageSize || payload?.imageSize || "1024x1024").trim();
  const _0x1f14a9 = _0x44bf09.match(/^(\d{2,5})\s*[xX×]\s*(\d{2,5})$/);
  if (_0x1f14a9) {
    return Number(_0x1f14a9[1]) + "x" + Number(_0x1f14a9[2]);
  }
  const _0x43e875 = String(payload?.generationParams?.aspectRatio || payload?.resolvedRatioLabel || payload?.aspectRatio || "").trim();
  if (!_0x43e875 || isAdaptiveRatioLabel(_0x43e875)) {
    return "1024x1024";
  }
  const ratioLabel = parseRatioLabel(_0x43e875);
  if (!ratioLabel) {
    return "1024x1024";
  }
  const _0x3dce2c = ratioLabel.w / ratioLabel.h;
  if (Math.abs(_0x3dce2c - 1) < 0.05) {
    return "1024x1024";
  }
  if (_0x3dce2c > 1) {
    return "1536x1024";
  } else {
    return "1024x1536";
  }
}
function normalizeCustomProviderDocumentedValueMap(_0x16dee3, {
  spec: _0x5f1d07
} = {}) {
  const _0xa028bb = Array.isArray(_0x5f1d07?.values) ? _0x5f1d07.values : [];
  const _0x260cb5 = _0xa028bb.find(_0x508a8a => _0x508a8a && (Object.is(_0x508a8a.uiValue, _0x16dee3) || String(_0x508a8a.uiValue) === String(_0x16dee3)));
  if (!_0x260cb5 || !Object.prototype.hasOwnProperty.call(_0x260cb5, "requestValue")) {
    throw new Error("Custom provider documented value mapping is missing for the selected option");
  }
  return _0x260cb5.requestValue;
}
function normalizeCustomProviderDimensionMap(_0x5cf34d, {
  context: _0x2cf66,
  spec: _0x48981a
} = {}) {
  const payload = _0x2cf66?.payload || {};
  const generationParams = payload.generationParams || {};
  const imageSize = generationParams.imageSize ?? payload.imageSize;
  const aspectRatio = _0x5cf34d ?? generationParams.aspectRatio ?? payload.resolvedRatioLabel ?? payload.aspectRatio;
  const _0x1cc1fc = Array.isArray(_0x48981a?.values) ? _0x48981a.values : [];
  const _0x14d307 = _0x1cc1fc.find(_0x192752 => _0x192752 && String(_0x192752.imageSize) === String(imageSize) && String(_0x192752.aspectRatio) === String(aspectRatio));
  if (!_0x14d307 || !Object.prototype.hasOwnProperty.call(_0x14d307, "requestValue")) {
    throw new Error("Custom provider documented dimension mapping is missing for the selected resolution and ratio");
  }
  return _0x14d307.requestValue;
}
function firstArrayItem(_0x56ada0) {
  if (Array.isArray(_0x56ada0)) {
    return _0x56ada0[0] || undefined;
  }
  return _0x56ada0 || undefined;
}
function secondArrayItem(_0x3f8171) {
  if (Array.isArray(_0x3f8171)) {
    return _0x3f8171[1] || undefined;
  }
  return undefined;
}
function normalizeBooleanParam(_0x9a6513) {
  if (_0x9a6513 === true || _0x9a6513 === false) {
    return _0x9a6513;
  }
  const _0xc2c615 = String(_0x9a6513 ?? "").trim().toLowerCase();
  if (["true", "1", "yes", "on"].includes(_0xc2c615)) {
    return true;
  }
  if (["false", "0", "no", "off", ""].includes(_0xc2c615)) {
    return false;
  }
  return Boolean(_0x9a6513);
}
function normalizeNumberParam(_0x1275f8) {
  if (_0x1275f8 === undefined || _0x1275f8 === null || String(_0x1275f8).trim() === "") {
    return undefined;
  }
  const _0x5509a1 = Number(_0x1275f8);
  if (Number.isFinite(_0x5509a1)) {
    return _0x5509a1;
  } else {
    return undefined;
  }
}
function normalizeIntegerParam(_0x249ab1) {
  const numberParam = normalizeNumberParam(_0x249ab1);
  if (Number.isFinite(numberParam)) {
    return Math.trunc(numberParam);
  } else {
    return undefined;
  }
}
function normalizeStringParam(_0x211ef1) {
  if (_0x211ef1 === undefined || _0x211ef1 === null) {
    return undefined;
  }
  return String(_0x211ef1);
}
function normalizeApimartImageCount(_0x1b5b4e) {
  const int = Number.parseInt(String(_0x1b5b4e ?? "").trim(), 10);
  if (!Number.isFinite(int)) {
    return 1;
  }
  return Math.max(1, Math.min(4, int));
}
function normalizeApimartQwenImageCount(_0x1d9e66) {
  const int = Number.parseInt(String(_0x1d9e66 ?? "").trim(), 10);
  if (!Number.isFinite(int)) {
    return 1;
  }
  return Math.max(1, Math.min(6, int));
}
function normalizeApimartQwenImageResolution(_0x363ae1) {
  const _0x545180 = String(_0x363ae1 || "1K").trim().toUpperCase();
  if (_0x545180 === "2K") {
    return "2K";
  } else {
    return "1K";
  }
}
function getApimartSeedreamPolicy(execution = {}) {
  const apimartSeedream = execution.executionManifest?.extensions?.apimartSeedream;
  if (apimartSeedream && typeof apimartSeedream === "object" && !Array.isArray(apimartSeedream)) {
    return apimartSeedream;
  } else {
    return {};
  }
}
function getVolcengineSeedreamPolicy(execution = {}) {
  const volcengineSeedream = execution.executionManifest?.extensions?.volcengineSeedream;
  if (volcengineSeedream && typeof volcengineSeedream === "object" && !Array.isArray(volcengineSeedream)) {
    return volcengineSeedream;
  } else {
    return {};
  }
}
function normalizeResolutionList(_0x59dc19) {
  if (Array.isArray(_0x59dc19)) {
    return _0x59dc19.map(_0x63b347 => String(_0x63b347 || "").trim().toUpperCase()).filter(Boolean);
  } else {
    return [];
  }
}
function normalizeApimartSeedreamResolution(_0x6d98eb, {
  context: _0x51b9aa
} = {}) {
  const apimartSeedreamPolicy = getApimartSeedreamPolicy(_0x51b9aa);
  const _0x2b9d34 = String(_0x6d98eb || "2K").trim().toUpperCase();
  const resolutionList = normalizeResolutionList(apimartSeedreamPolicy.allowedResolutions);
  if (resolutionList.includes(_0x2b9d34)) {
    return _0x2b9d34;
  } else {
    return "2K";
  }
}
function normalizeVolcengineSeedreamResolution(_0x4bd5c8, {
  context: _0x169ecc
} = {}) {
  const volcengineSeedreamPolicy = getVolcengineSeedreamPolicy(_0x169ecc);
  const _0x3e56d5 = String(volcengineSeedreamPolicy.defaultResolution || "2K").trim().toUpperCase();
  const _0x272db2 = String(_0x4bd5c8 || _0x3e56d5).trim().toUpperCase();
  const resolutionList = normalizeResolutionList(volcengineSeedreamPolicy.allowedResolutions);
  if (resolutionList.includes(_0x272db2)) {
    return _0x272db2;
  } else {
    return _0x3e56d5;
  }
}
function hasSeedreamInputImages(_0x50b3a9 = {}) {
  if (Array.isArray(_0x50b3a9.inputImages) && _0x50b3a9.inputImages.length > 0) {
    return true;
  }
  const payload = _0x50b3a9.payload || {};
  const _0x28a866 = [payload.inputUrls, payload.image_urls, payload.imageUrls, payload.image, payload.images];
  return _0x28a866.some(_0x5bbca3 => Array.isArray(_0x5bbca3) ? _0x5bbca3.some(_0x1b75f5 => String(_0x1b75f5 || "").trim()) : String(_0x5bbca3 || "").trim());
}
function hasManifestInputImages(_0x668209 = {}) {
  if (Array.isArray(_0x668209.inputImages) && _0x668209.inputImages.length > 0) {
    return true;
  }
  const payload = _0x668209.payload || {};
  const _0x386214 = [payload.inputUrls, payload.image_urls, payload.imageUrls, payload.image, payload.images];
  return _0x386214.some(_0x561b86 => Array.isArray(_0x561b86) ? _0x561b86.some(_0x47f59e => String(_0x47f59e || "").trim()) : String(_0x561b86 || "").trim()) || Object.values(normalizeInputUrlsBySlot(payload.inputUrlsBySlot)).some(Boolean);
}
function normalizeApimartSeedreamImageCount(_0x40699f, {
  context: _0x4408c0
} = {}) {
  const apimartSeedreamPolicy = getApimartSeedreamPolicy(_0x4408c0);
  const int = Number.parseInt(String(_0x40699f ?? "").trim(), 10);
  const _0x24fae8 = Number.isFinite(int) ? int : 1;
  const int2 = Number.parseInt(String(apimartSeedreamPolicy.maxBatchSize ?? 1).trim(), 10);
  const _0x440f8f = Number.isFinite(int2) && int2 >= 1 ? int2 : 1;
  const _0x397a56 = Math.max(1, Math.min(_0x440f8f, _0x24fae8));
  if (!hasSeedreamInputImages(_0x4408c0)) {
    const int3 = Number.parseInt(String(apimartSeedreamPolicy.textToImageBatchSize ?? "").trim(), 10);
    if (Number.isFinite(int3) && int3 >= 1) {
      return Math.min(_0x397a56, int3);
    }
  }
  return _0x397a56;
}
function normalizeVolcengineSeedreamCountValue(_0x2dd199, _0x477c7c = {}) {
  const volcengineSeedreamPolicy = getVolcengineSeedreamPolicy(_0x477c7c);
  const int = Number.parseInt(String(_0x2dd199 ?? "").trim(), 10);
  const _0x16a59c = Number.isFinite(int) ? int : 1;
  const int2 = Number.parseInt(String(volcengineSeedreamPolicy.maxBatchSize ?? 1).trim(), 10);
  const _0xa09ac9 = Number.isFinite(int2) && int2 >= 1 ? int2 : 1;
  return Math.max(1, Math.min(_0xa09ac9, _0x16a59c));
}
function normalizeVolcengineSeedreamImageCount(_0x20e3fa, {
  context: _0x110b81
} = {}) {
  const volcengineSeedreamCountValue = normalizeVolcengineSeedreamCountValue(_0x20e3fa, _0x110b81);
  if (volcengineSeedreamCountValue > 1) {
    return volcengineSeedreamCountValue;
  } else {
    return undefined;
  }
}
function resolveVolcengineSeedreamSequentialMode(_0x50749d, {
  context: _0x123054
} = {}) {
  const volcengineSeedreamCountValue = normalizeVolcengineSeedreamCountValue(_0x50749d, _0x123054);
  if (volcengineSeedreamCountValue > 1) {
    return "auto";
  } else {
    return "disabled";
  }
}
function resolveVolcengineSeedreamSize(_0x1f367c, {
  context: _0x4e25b4
} = {}) {
  const payload = _0x4e25b4?.payload || {};
  const volcengineSeedreamPolicy = getVolcengineSeedreamPolicy(_0x4e25b4);
  const volcengineSeedreamResolution = normalizeVolcengineSeedreamResolution(payload.imageSize, {
    context: _0x4e25b4
  });
  if (payload.suppressAspectRatio) {
    return volcengineSeedreamResolution;
  }
  const _0x1c9603 = String(_0x1f367c || payload.resolvedRatioLabel || payload.aspectRatio || "").trim();
  const _0x287cce = _0x1c9603.toLowerCase();
  const _0x3b225d = !_0x1c9603 || _0x287cce === "auto" || _0x287cce === "adaptive" || _0x287cce === "自适应";
  if (volcengineSeedreamPolicy.preserveAdaptiveInputRatio === true && volcengineSeedreamPolicy.supportsAdaptiveSize === true && _0x3b225d && hasSeedreamInputImages(_0x4e25b4)) {
    return "adaptive";
  }
  const providerRatioPayload = resolveProviderRatioPayload({
    provider: _0x4e25b4.provider,
    model: payload.model,
    ratioLabel: _0x1c9603 || payload.resolvedRatioLabel || payload.aspectRatio || "1:1",
    imageSize: volcengineSeedreamResolution,
    suppressAspectRatio: false
  });
  const resolvedRatioLabel = providerRatioPayload?.resolvedRatioLabel || "1:1";
  const _0xd53550 = volcengineSeedreamPolicy.dimensionMapByResolution && typeof volcengineSeedreamPolicy.dimensionMapByResolution === "object" ? volcengineSeedreamPolicy.dimensionMapByResolution[volcengineSeedreamResolution] : null;
  if (_0xd53550?.[resolvedRatioLabel]) {
    return _0xd53550[resolvedRatioLabel];
  }
  const _0x57eef0 = Number(providerRatioPayload?.params?.width);
  const _0x1790b3 = Number(providerRatioPayload?.params?.height);
  if (Number.isFinite(_0x57eef0) && _0x57eef0 > 0 && Number.isFinite(_0x1790b3) && _0x1790b3 > 0) {
    return Math.round(_0x57eef0) + "x" + Math.round(_0x1790b3);
  }
  return volcengineSeedreamResolution;
}
function normalizeApimartWanImageResolution(_0x34d609, {
  context: _0x5d1fa9
} = {}) {
  const _0x1b60f9 = String(_0x34d609 || "2K").trim().toUpperCase();
  const _0x5b444d = String(_0x5d1fa9?.modelToken || "").trim().toLowerCase();
  if (_0x1b60f9 === "1K") {
    return "1K";
  }
  if (_0x1b60f9 === "4K" && _0x5b444d === "wan2.7-image-pro" && !hasManifestInputImages(_0x5d1fa9)) {
    return "4K";
  }
  return "2K";
}
function normalizeApimartVideoResolutionUpper(_0x1c0586) {
  const _0x3c7f88 = String(_0x1c0586 || "720P").trim().toUpperCase();
  if (_0x3c7f88 === "1080P") {
    return "1080P";
  }
  if (_0x3c7f88 === "720P") {
    return "720P";
  }
  if (_0x3c7f88 === "540P") {
    return "540P";
  }
  if (_0x3c7f88 === "480P") {
    return "480P";
  }
  return "720P";
}
function normalizeApimartVideoResolutionLower(_0x4c3129) {
  const _0x5da5dd = String(_0x4c3129 || "720p").trim().toLowerCase();
  if (_0x5da5dd === "1080p") {
    return "1080p";
  }
  return "720p";
}
function normalizeApimartVeo3VideoResolution(_0x3dd2b0) {
  const _0x2e319f = String(_0x3dd2b0 || "720p").trim().toLowerCase();
  if (_0x2e319f === "4k") {
    return "4k";
  }
  if (_0x2e319f === "1080p") {
    return "1080p";
  }
  return "720p";
}
function normalizeApimartViduQ3ModelToken(_0xafa917 = {}) {
  return String(_0xafa917?.modelToken || _0xafa917?.body?.model || _0xafa917?.payload?.generationParams?.mode || _0xafa917?.payload?.mode || "viduq3-turbo").trim().toLowerCase();
}
function normalizeApimartViduVideoResolution(_0x10d749, {
  context: _0x1737e6
} = {}) {
  const _0x93aff6 = String(_0x10d749 || "720p").trim().toLowerCase();
  const apimartViduQ3ModelToken = normalizeApimartViduQ3ModelToken(_0x1737e6);
  if (apimartViduQ3ModelToken === "viduq3-mix") {
    if (_0x93aff6 === "1080p") {
      return "1080p";
    } else {
      return "720p";
    }
  }
  if (_0x93aff6 === "540p" || _0x93aff6 === "720p" || _0x93aff6 === "1080p") {
    return _0x93aff6;
  }
  return "720p";
}
function normalizeApimartViduVideoDuration(_0xa782b1, {
  context: _0x3c48da
} = {}) {
  const apimartViduQ3ModelToken = normalizeApimartViduQ3ModelToken(_0x3c48da);
  const _0x57ca8d = apimartViduQ3ModelToken === "viduq3" ? 3 : 1;
  const _0x58cb2f = 16;
  const _0x2ac086 = Number(_0xa782b1);
  const _0x581efe = 5;
  const _0x4875de = Number.isFinite(_0x2ac086) ? Math.trunc(_0x2ac086) : _0x581efe;
  return Math.min(_0x58cb2f, Math.max(_0x57ca8d, _0x4875de));
}
function normalizeApimartHailuo23VideoResolution(_0x2c0f8e) {
  const _0x593212 = String(_0x2c0f8e || "768p").trim().toLowerCase();
  if (_0x593212 === "1080p") {
    return "1080p";
  }
  return "768p";
}
function normalizeApimartHailuo23VideoDuration(_0x1a706b, {
  context: _0xb774e9
} = {}) {
  const _0x3e453a = String(_0xb774e9?.body?.resolution || _0xb774e9?.payload?.generationParams?.resolution || _0xb774e9?.payload?.resolution || "").trim().toLowerCase();
  if (_0x3e453a === "1080p") {
    return 6;
  }
  if (Number(_0x1a706b) === 10) {
    return 10;
  } else {
    return 6;
  }
}
function normalizeApimartVideoRatio(_0x4fa1ad) {
  const _0x3d8da0 = String(_0x4fa1ad ?? "").trim();
  const _0xa68e70 = _0x3d8da0.toLowerCase();
  if (!_0x3d8da0 || _0xa68e70 === "auto" || _0xa68e70 === "adaptive" || _0xa68e70 === "default" || _0x3d8da0 === "自适应" || _0x3d8da0 === "默认") {
    return undefined;
  }
  return _0x3d8da0;
}
const AGNES_IMAGE_SIZE_BY_RATIO = Object.freeze({
  "1:1": "1024x1024",
  "4:3": "1024x768",
  "3:4": "768x1024",
  "3:2": "1024x682",
  "2:3": "682x1024",
  "16:9": "1024x576",
  "9:16": "576x1024"
});
const AGNES_IMAGE_SIZE_SCALE_BY_QUALITY = Object.freeze({
  "1K": 1,
  "2K": 2,
  "3K": 3,
  "4K": 4
});
const AGNES_VIDEO_DIMENSIONS_BY_RATIO = Object.freeze({
  "1:1": Object.freeze({
    width: 1024,
    height: 1024
  }),
  "4:3": Object.freeze({
    width: 1024,
    height: 768
  }),
  "3:4": Object.freeze({
    width: 768,
    height: 1024
  }),
  "3:2": Object.freeze({
    width: 1152,
    height: 768
  }),
  "2:3": Object.freeze({
    width: 768,
    height: 1152
  }),
  "16:9": Object.freeze({
    width: 1152,
    height: 648
  }),
  "9:16": Object.freeze({
    width: 648,
    height: 1152
  })
});
function normalizeAgnesRatioLabel(_0x14cf69, _0x16122a = "4:3") {
  const _0xb66b8b = String(_0x14cf69 || "").trim();
  if (/^\d+x\d+$/i.test(_0xb66b8b)) {
    return _0xb66b8b.toLowerCase();
  }
  const _0x1aa34a = _0xb66b8b.replace(/\s+/g, "").replace("：", ":").toLowerCase();
  if (!_0x1aa34a || ["auto", "adaptive", "default"].includes(_0x1aa34a)) {
    return _0x16122a;
  }
  const _0x53245b = /^(\d+)[/:x](\d+)$/i.exec(_0x1aa34a);
  if (!_0x53245b) {
    return _0x16122a;
  }
  return Number(_0x53245b[1]) + ":" + Number(_0x53245b[2]);
}
function normalizeAgnesImageQuality(_0x56f3f7, _0x312ea3 = "1K") {
  const _0x40a022 = String(_0x56f3f7 || "").trim().toUpperCase();
  if (Object.prototype.hasOwnProperty.call(AGNES_IMAGE_SIZE_SCALE_BY_QUALITY, _0x40a022)) {
    return _0x40a022;
  } else {
    return _0x312ea3;
  }
}
function normalizeAgnesVideoResolution(_0x286171, _0x18461c = {}) {
  const _0x5db14b = String(_0x286171 || _0x18461c?.payload?.generationParams?.resolution || _0x18461c?.payload?.resolution || _0x18461c?.payload?.videoSize || "720P").trim().toUpperCase();
  if (_0x5db14b === "480P") {
    return "480P";
  }
  if (_0x5db14b === "1080P") {
    return "1080P";
  } else {
    return "720P";
  }
}
function normalizeAgnesImageSize(_0x25ea7d, {
  context: _0x57dd1d
} = {}) {
  const resolvedRatioLabel = _0x25ea7d || _0x57dd1d?.payload?.resolvedRatioLabel || _0x57dd1d?.payload?.generationParams?.aspectRatio || _0x57dd1d?.payload?.aspectRatio;
  const _0x3552ad = String(resolvedRatioLabel || "").trim();
  if (/^\d+x\d+$/i.test(_0x3552ad)) {
    return _0x3552ad.toLowerCase();
  }
  const agnesRatioLabel = normalizeAgnesRatioLabel(resolvedRatioLabel, "4:3");
  const _0x525acb = AGNES_IMAGE_SIZE_BY_RATIO[agnesRatioLabel] || AGNES_IMAGE_SIZE_BY_RATIO["4:3"];
  const agnesImageQuality = normalizeAgnesImageQuality(_0x57dd1d?.payload?.generationParams?.imageSize || _0x57dd1d?.payload?.imageSize || _0x57dd1d?.payload?.resolution);
  const _0x30c1db = AGNES_IMAGE_SIZE_SCALE_BY_QUALITY[agnesImageQuality] || 1;
  if (_0x30c1db === 1) {
    return _0x525acb;
  }
  const [_0x24bdc3, _0x47b49b] = _0x525acb.split("x").map(_0x1dc2de => Number(_0x1dc2de));
  if (!Number.isFinite(_0x24bdc3) || !Number.isFinite(_0x47b49b)) {
    return _0x525acb;
  }
  return Math.round(_0x24bdc3 * _0x30c1db) + "x" + Math.round(_0x47b49b * _0x30c1db);
}
function resolveAgnesVideoDimensions(_0x33749a, _0x5525ce = {}) {
  const resolvedRatioLabel = _0x33749a || _0x5525ce?.payload?.resolvedRatioLabel || _0x5525ce?.payload?.generationParams?.aspectRatio || _0x5525ce?.payload?.aspectRatio;
  const agnesRatioLabel = normalizeAgnesRatioLabel(resolvedRatioLabel, "3:2");
  const _0x3c3e75 = AGNES_VIDEO_DIMENSIONS_BY_RATIO[agnesRatioLabel] || AGNES_VIDEO_DIMENSIONS_BY_RATIO["3:2"];
  const agnesVideoResolution = normalizeAgnesVideoResolution("", _0x5525ce);
  if (agnesVideoResolution === "480P") {
    return Object.freeze({
      width: Math.max(8, Math.round(_0x3c3e75.width * 2 / 3 / 8) * 8),
      height: Math.max(8, Math.round(_0x3c3e75.height * 2 / 3 / 8) * 8)
    });
  }
  if (agnesVideoResolution !== "1080P") {
    return _0x3c3e75;
  }
  return Object.freeze({
    width: Math.round(_0x3c3e75.width * 1.5),
    height: Math.round(_0x3c3e75.height * 1.5)
  });
}
function normalizeAgnesVideoWidth(_0x251eba, {
  context: _0x5a696b
} = {}) {
  return resolveAgnesVideoDimensions(_0x251eba, _0x5a696b).width;
}
function normalizeAgnesVideoHeight(_0x55ae7c, {
  context: _0x50970e
} = {}) {
  return resolveAgnesVideoDimensions(_0x55ae7c, _0x50970e).height;
}
function normalizeAgnesVideoFrameRate(_0x2f89b6, {
  spec: _0x54246c
} = {}) {
  const _0x5ce318 = Number(_0x2f89b6);
  const _0x2fb836 = Number.isFinite(Number(_0x54246c?.fallback)) ? Math.trunc(Number(_0x54246c.fallback)) : 24;
  const _0x5a2bc5 = Number.isFinite(_0x5ce318) ? Math.trunc(_0x5ce318) : _0x2fb836;
  const _0x22f61d = Number.isFinite(Number(_0x54246c?.min)) ? Math.trunc(Number(_0x54246c.min)) : 1;
  const _0x523ca1 = Number.isFinite(Number(_0x54246c?.max)) ? Math.trunc(Number(_0x54246c.max)) : 60;
  return Math.min(Math.max(_0x5a2bc5, _0x22f61d), _0x523ca1);
}
function resolveAgnesVideoFrameRate(_0x2ed5f7 = {}, _0x2dfad8 = {}) {
  const _0x69e39f = [_0x2ed5f7?.body?.frame_rate, _0x2ed5f7?.payload?.generationParams?.frame_rate, _0x2ed5f7?.payload?.generationParams?.frameRate, _0x2ed5f7?.payload?.frame_rate, _0x2ed5f7?.payload?.frameRate, _0x2dfad8?.frameRate];
  for (const _0x4d3742 of _0x69e39f) {
    if (_0x4d3742 === undefined || _0x4d3742 === null || String(_0x4d3742).trim() === "") {
      continue;
    }
    return normalizeAgnesVideoFrameRate(_0x4d3742, {
      spec: {
        min: _0x2dfad8?.frameRateMin,
        max: _0x2dfad8?.frameRateMax,
        fallback: _0x2dfad8?.frameRate
      }
    });
  }
  return normalizeAgnesVideoFrameRate(undefined, {
    spec: {
      min: _0x2dfad8?.frameRateMin,
      max: _0x2dfad8?.frameRateMax,
      fallback: _0x2dfad8?.frameRate
    }
  });
}
function normalizeAgnesVideoNumFrames(_0xfca731, {
  context: _0x4ecf17,
  spec: _0x4c3853
} = {}) {
  const _0x15d3f2 = Number(_0xfca731);
  const _0x3a919c = Number.isFinite(_0x15d3f2) && _0x15d3f2 > 0 ? _0x15d3f2 : 5;
  const agnesVideoFrameRate = resolveAgnesVideoFrameRate(_0x4ecf17, _0x4c3853);
  const _0x12a2bd = Number.isFinite(Number(_0x4c3853?.min)) ? Math.trunc(Number(_0x4c3853.min)) : 49;
  const _0x5af4a6 = Number.isFinite(Number(_0x4c3853?.max)) ? Math.trunc(Number(_0x4c3853.max)) : 441;
  const _0x40a72a = Math.max(1, _0x12a2bd);
  const _0x3bdc35 = Math.max(_0x40a72a, _0x5af4a6);
  const _0xa8820b = Math.max(_0x40a72a, Math.round(_0x3a919c * agnesVideoFrameRate) + 1);
  const _0xd7c04a = Math.min(_0xa8820b, _0x3bdc35);
  const _0x7cf024 = Math.round((_0xd7c04a - 1) / 8) * 8 + 1;
  return Math.min(_0x3bdc35, Math.max(_0x40a72a, _0x7cf024));
}
function normalizeApimartOptionalText(_0x3b1854) {
  const _0x473eb7 = String(_0x3b1854 ?? "").trim();
  const _0x2e54d6 = _0x473eb7.toLowerCase();
  if (!_0x473eb7 || _0x2e54d6 === "auto" || _0x2e54d6 === "none") {
    return undefined;
  }
  return _0x473eb7;
}
function normalizeApimartOptionalInteger(_0xb0130b) {
  const _0x2fc460 = String(_0xb0130b ?? "").trim();
  const _0x24d10b = _0x2fc460.toLowerCase();
  if (!_0x2fc460 || _0x24d10b === "auto" || _0x24d10b === "none") {
    return undefined;
  }
  const _0x596639 = Number(_0x2fc460);
  if (Number.isFinite(_0x596639)) {
    return Math.trunc(_0x596639);
  } else {
    return undefined;
  }
}
function resolveSeedModeValue(_0x2ac9f0 = {}, _0x186903 = "seed_mode", _0x29720b = "fixed") {
  const _0x229705 = String(_0x186903 || "seed_mode").trim();
  const _0x483704 = _0x2ac9f0?.generationParams && typeof _0x2ac9f0.generationParams === "object" && !Array.isArray(_0x2ac9f0.generationParams) ? _0x2ac9f0.generationParams : {};
  const seedMode = _0x483704[_0x229705] ?? _0x483704.seedMode ?? _0x2ac9f0[_0x229705] ?? _0x2ac9f0.seedMode ?? _0x29720b;
  const _0x215232 = String(seedMode ?? _0x29720b).trim().toLowerCase();
  if (_0x215232 === "random") {
    return "random";
  } else {
    return "fixed";
  }
}
function generateIntegerSeed(_0x22004a, _0x2e9b28) {
  const _0x35ffae = Math.min(_0x22004a, _0x2e9b28);
  const _0x431c49 = Math.max(_0x22004a, _0x2e9b28);
  return _0x35ffae + Math.floor(Math.random() * (_0x431c49 - _0x35ffae + 1));
}
function normalizeAgnesVideoSeed(_0x30c708, {
  context: _0x31e3e6,
  spec: _0x559a12
} = {}) {
  const seedModeValue = resolveSeedModeValue(_0x31e3e6?.payload || {}, _0x559a12?.modeField, _0x559a12?.defaultMode || "random");
  if (seedModeValue === "random") {
    const _0x3c9564 = Number.isFinite(Number(_0x559a12?.min)) ? Math.trunc(Number(_0x559a12.min)) : 0;
    const _0x471804 = Number.isFinite(Number(_0x559a12?.max)) ? Math.trunc(Number(_0x559a12.max)) : 2147483647;
    return generateIntegerSeed(_0x3c9564, _0x471804);
  }
  return normalizeApimartOptionalInteger(_0x30c708);
}
function normalizeIntegerRange(_0x4766a1, {
  spec: _0x288a31
} = {}) {
  const _0x402efc = Number(_0x4766a1);
  const _0x380d4c = Number.isFinite(Number(_0x288a31?.fallback)) ? Math.trunc(Number(_0x288a31.fallback)) : 0;
  const _0x33f6b4 = Number.isFinite(_0x402efc) ? Math.trunc(_0x402efc) : _0x380d4c;
  const _0x37c5fd = Number.isFinite(Number(_0x288a31?.min)) ? Math.trunc(Number(_0x288a31.min)) : _0x33f6b4;
  const _0x467907 = Number.isFinite(Number(_0x288a31?.max)) ? Math.trunc(Number(_0x288a31.max)) : _0x33f6b4;
  return Math.min(Math.max(_0x33f6b4, _0x37c5fd), _0x467907);
}
function formatAllowedImageCounts(_0x39f2e5) {
  if (_0x39f2e5.length <= 1) {
    return String(_0x39f2e5[0] ?? "");
  }
  if (_0x39f2e5.length === 2) {
    return _0x39f2e5[0] + " or " + _0x39f2e5[1];
  }
  return _0x39f2e5.slice(0, -1).join(", ") + ", or " + _0x39f2e5.at(-1);
}
function normalizeImageCountOptions(_0x367c59, {
  spec: _0x2bf940
} = {}) {
  const _0x199426 = (Array.isArray(_0x367c59) ? _0x367c59 : []).map(_0x1fad8d => String(_0x1fad8d || "").trim()).filter(Boolean);
  if (_0x199426.length === 0) {
    return _0x199426;
  }
  const _0xb9205d = (Array.isArray(_0x2bf940?.allowedCounts) ? _0x2bf940.allowedCounts : []).map(_0x2fc813 => Number(_0x2fc813)).filter(_0x2298ec => Number.isInteger(_0x2298ec) && _0x2298ec >= 0);
  if (_0xb9205d.length === 0 || _0xb9205d.includes(_0x199426.length)) {
    return _0x199426;
  }
  const _0x130b37 = String(_0x2bf940?.label || "This model").trim() || "This model";
  throw new Error(_0x130b37 + " supports only " + formatAllowedImageCounts(_0xb9205d) + " reference images");
}
function normalizeApimartKlingVideoMode(_0x48709b) {
  const _0x7c8413 = String(_0x48709b || "").trim().toLowerCase();
  if (_0x7c8413 === "pro") {
    return "pro";
  } else {
    return "std";
  }
}
function normalizeApimartKlingVideoMode4k(_0x2b5c8a) {
  const _0x4dcd17 = String(_0x2b5c8a || "").trim().toLowerCase();
  if (_0x4dcd17 === "4k") {
    return "4k";
  }
  if (_0x4dcd17 === "pro") {
    return "pro";
  } else {
    return "std";
  }
}
function normalizeRunningHubKlingVideoMode(_0x163e21) {
  return normalizeApimartKlingVideoMode(_0x163e21);
}
function normalizeRunningHubKlingV3Model(_0x135a12) {
  const _0xcb6c4 = String(_0x135a12 || "").trim().toLowerCase();
  if (_0xcb6c4 === "4k") {
    return "4k";
  }
  if (_0xcb6c4 === "pro") {
    return "pro";
  }
  return "std";
}
function normalizeRunningHubKlingV3AspectRatio(_0xaf9e26) {
  const apimartVideoRatio = normalizeApimartVideoRatio(_0xaf9e26);
  if (["16:9", "9:16", "1:1"].includes(apimartVideoRatio)) {
    return apimartVideoRatio;
  } else {
    return undefined;
  }
}
function normalizeRunningHubKlingV3Duration(_0x1dbe2c) {
  const _0x2c3713 = Math.trunc(Number(_0x1dbe2c));
  const _0xe1da47 = Number.isFinite(_0x2c3713) ? _0x2c3713 : 5;
  return String(Math.min(15, Math.max(3, _0xe1da47)));
}
function normalizeRunningHubKlingV3CfgScale(_0x579a0a) {
  const _0x3db6b8 = Number(_0x579a0a);
  if (!Number.isFinite(_0x3db6b8)) {
    return 0.5;
  }
  return Math.min(1, Math.max(0, Math.round(_0x3db6b8 * 10) / 10));
}
function normalizeRunningHubKlingV3ShotType(_0x58d41d) {
  const _0x124c92 = String(_0x58d41d || "").trim().toLowerCase();
  if (_0x124c92 === "intelligence") {
    return "intelligence";
  } else {
    return "customize";
  }
}
function normalizeRunningHubKlingO3Model(_0x496997) {
  return normalizeRunningHubKlingV3Model(_0x496997);
}
function normalizeRunningHubKlingO3AspectRatio(_0x11a45b) {
  return normalizeRunningHubKlingV3AspectRatio(_0x11a45b);
}
function normalizeRunningHubKlingO3Duration(_0x2ff7bf) {
  return normalizeRunningHubKlingV3Duration(_0x2ff7bf);
}
function normalizeRunningHubKlingO3ShotType(_0x68923c) {
  return normalizeRunningHubKlingV3ShotType(_0x68923c);
}
function normalizeRunningHubKlingO1AspectRatio(_0x36bfb6) {
  const _0x2fa6bd = String(_0x36bfb6 || "9:16").trim();
  if (["16:9", "9:16", "1:1"].includes(_0x2fa6bd)) {
    return _0x2fa6bd;
  } else {
    return "9:16";
  }
}
function normalizeRunningHubKlingO1Duration(_0x9532af) {
  const _0x2504de = Number(_0x9532af);
  if (Number.isFinite(_0x2504de) && Math.trunc(_0x2504de) === 10) {
    return "10";
  } else {
    return "5";
  }
}
function normalizeRunningHubHailuo23Duration(_0x274288) {
  const _0x1ea903 = Number(_0x274288);
  if (Number.isFinite(_0x1ea903) && Math.trunc(_0x1ea903) === 10) {
    return "10";
  } else {
    return "6";
  }
}
function normalizeRunningHubHappyHorseResolution(_0xe3af9) {
  return normalizeApimartVideoResolutionLower(_0xe3af9);
}
function normalizeRunningHubHappyHorseAspectRatio(_0x2ee63b) {
  const apimartVideoRatio = normalizeApimartVideoRatio(_0x2ee63b);
  if (["16:9", "9:16", "1:1", "4:3", "3:4"].includes(apimartVideoRatio)) {
    return apimartVideoRatio;
  } else {
    return undefined;
  }
}
function normalizeRunningHubHappyHorseDuration(_0x3aed5d) {
  const _0x2be2e7 = Math.trunc(Number(_0x3aed5d));
  const _0x4a0098 = Number.isFinite(_0x2be2e7) ? _0x2be2e7 : 5;
  return String(Math.min(15, Math.max(3, _0x4a0098)));
}
function normalizeRunningHubHappyHorseAudioSetting(_0x2bea7e) {
  const _0x25c7be = String(_0x2bea7e || "").trim().toLowerCase();
  if (_0x25c7be === "origin") {
    return "origin";
  } else {
    return "auto";
  }
}
function normalizeRunningHubSeedance2Resolution(_0x4e72fc) {
  const _0x1ee610 = String(_0x4e72fc || "720p").trim().toLowerCase();
  if (_0x1ee610 === "native1080p") {
    return "native1080p";
  }
  if (["480p", "720p", "1080p", "2k", "4k"].includes(_0x1ee610)) {
    return _0x1ee610;
  }
  return "720p";
}
function normalizeRunningHubSeedance2Duration(_0x37a1f9) {
  const _0x222508 = Math.trunc(Number(_0x37a1f9));
  const _0x54ab72 = Number.isFinite(_0x222508) ? _0x222508 : 5;
  return String(Math.min(15, Math.max(4, _0x54ab72)));
}
function normalizeRunningHubSeedance25Duration(_0x35d8dc) {
  const _0x54e119 = Math.trunc(Number(_0x35d8dc));
  if (_0x54e119 === -1) {
    return "-1";
  }
  const _0x30a997 = Number.isFinite(_0x54e119) ? _0x54e119 : -1;
  if (_0x30a997 === -1) {
    return "-1";
  } else {
    return String(Math.min(30, Math.max(4, _0x30a997)));
  }
}
function normalizeRunningHubSeedance2Ratio(_0x2a1ede) {
  const _0xbd1538 = String(_0x2a1ede ?? "").trim();
  const _0x27e9dc = _0xbd1538.toLowerCase();
  if (!_0xbd1538 || _0x27e9dc === "auto" || _0x27e9dc === "adaptive" || _0x27e9dc === "default" || _0xbd1538 === "自适应" || _0xbd1538 === "默认") {
    return "adaptive";
  }
  if (["16:9", "4:3", "1:1", "3:4", "9:16", "21:9"].includes(_0xbd1538)) {
    return _0xbd1538;
  } else {
    return "adaptive";
  }
}
function normalizeRunningHubVeo3Resolution(_0x367732) {
  const _0x500996 = String(_0x367732 || "720p").trim().toLowerCase();
  if (_0x500996 === "4k") {
    return "4k";
  }
  if (_0x500996 === "1080p") {
    return "1080p";
  }
  return "720p";
}
function normalizeRunningHubVeo3AspectRatio(_0x4c5bb5) {
  const apimartVideoRatio = normalizeApimartVideoRatio(_0x4c5bb5);
  if (["16:9", "9:16"].includes(apimartVideoRatio)) {
    return apimartVideoRatio;
  } else {
    return undefined;
  }
}
function normalizeRunningHubVeo3Duration(_0x964b4f) {
  const _0x497e3a = Math.trunc(Number(_0x964b4f));
  if ([4, 6, 8].includes(_0x497e3a)) {
    return String(_0x497e3a);
  } else {
    return "8";
  }
}
function normalizeRunningHubWan27Mode(_0x2f5b81 = {}) {
  const _0x49c4ad = String(_0x2f5b81?.payload?.generationParams?.wan27_mode || _0x2f5b81?.payload?.wan27_mode || _0x2f5b81?.body?.wan27_mode || "image").trim().toLowerCase();
  if (_0x49c4ad === "video" || _0x49c4ad === "reference" || _0x49c4ad === "edit") {
    return _0x49c4ad;
  } else {
    return "image";
  }
}
function normalizeRunningHubWan27Resolution(_0x31a93b) {
  const _0x22ac68 = String(_0x31a93b || "720P").trim().toUpperCase();
  if (_0x22ac68 === "1080P") {
    return "1080P";
  } else {
    return "720P";
  }
}
function normalizeRunningHubWan27AspectRatio(_0x5593ec) {
  const apimartVideoRatio = normalizeApimartVideoRatio(_0x5593ec);
  if (["16:9", "9:16", "1:1", "4:3", "3:4"].includes(apimartVideoRatio)) {
    return apimartVideoRatio;
  } else {
    return undefined;
  }
}
function normalizeRunningHubWan27Duration(_0x30addf, {
  context: _0x2931c5
} = {}) {
  const _0x4d670b = Math.trunc(Number(_0x30addf));
  const runningHubWan27Mode = normalizeRunningHubWan27Mode(_0x2931c5);
  if (runningHubWan27Mode === "edit") {
    if (_0x4d670b === 0) {
      return "0";
    }
    const _0x5b7364 = Number.isFinite(_0x4d670b) ? _0x4d670b : 5;
    return String(Math.min(10, Math.max(2, _0x5b7364)));
  }
  const _0x59f9be = Number.isFinite(_0x4d670b) ? _0x4d670b : 5;
  return String(Math.min(15, Math.max(5, _0x59f9be)));
}
function resolveApimartGoogleSearch(_0x39e874, {
  context: _0xb3aa38
}) {
  const payload = _0xb3aa38?.payload || {};
  return normalizeBooleanParam(_0x39e874) || normalizeBooleanParam(payload.google_image_search);
}
function resolveApimartGoogleImageSearch(_0x19a51e, {
  context: _0x5ca258
}) {
  const body = _0x5ca258?.body || {};
  const payload = _0x5ca258?.payload || {};
  return normalizeBooleanParam(_0x19a51e) && normalizeBooleanParam(body.google_search ?? payload.google_search);
}
const BODY_MAPPING_TRANSFORMS = Object.freeze({
  apimartNanoBanana2Resolution: _0x44cf52 => normalizeApimartNanoBanana2Resolution(_0x44cf52),
  apimartGptImage2Resolution: _0x34d1fd => normalizeApimartGptImage2Resolution(_0x34d1fd),
  apimartImageCount: normalizeApimartImageCount,
  apimartQwenImageCount: normalizeApimartQwenImageCount,
  apimartQwenImageResolution: normalizeApimartQwenImageResolution,
  apimartSeedreamResolution: normalizeApimartSeedreamResolution,
  apimartSeedreamImageCount: normalizeApimartSeedreamImageCount,
  volcengineSeedreamSize: resolveVolcengineSeedreamSize,
  volcengineSeedreamImageCount: normalizeVolcengineSeedreamImageCount,
  volcengineSeedreamSequentialMode: resolveVolcengineSeedreamSequentialMode,
  apimartWanImageResolution: normalizeApimartWanImageResolution,
  apimartVideoResolutionUpper: normalizeApimartVideoResolutionUpper,
  apimartVideoResolutionLower: normalizeApimartVideoResolutionLower,
  apimartVeo3VideoResolution: normalizeApimartVeo3VideoResolution,
  apimartViduVideoResolution: normalizeApimartViduVideoResolution,
  apimartViduVideoDuration: normalizeApimartViduVideoDuration,
  apimartHailuo23VideoResolution: normalizeApimartHailuo23VideoResolution,
  apimartHailuo23VideoDuration: normalizeApimartHailuo23VideoDuration,
  apimartVideoRatio: normalizeApimartVideoRatio,
  customProviderDimensionMap: normalizeCustomProviderDimensionMap,
  customProviderDocumentedValueMap: normalizeCustomProviderDocumentedValueMap,
  customProviderOpenAiImageSize: normalizeCustomProviderOpenAiImageSize,
  agnesImageSize: normalizeAgnesImageSize,
  agnesVideoWidth: normalizeAgnesVideoWidth,
  agnesVideoHeight: normalizeAgnesVideoHeight,
  agnesVideoFrameRate: normalizeAgnesVideoFrameRate,
  agnesVideoNumFrames: normalizeAgnesVideoNumFrames,
  agnesVideoSeed: normalizeAgnesVideoSeed,
  apimartOptionalText: normalizeApimartOptionalText,
  apimartOptionalInteger: normalizeApimartOptionalInteger,
  integerRange: normalizeIntegerRange,
  imageCountOptions: normalizeImageCountOptions,
  apimartKlingVideoMode: normalizeApimartKlingVideoMode,
  apimartKlingVideoMode4k: normalizeApimartKlingVideoMode4k,
  runninghubKlingVideoMode: normalizeRunningHubKlingVideoMode,
  runninghubKlingV3Model: normalizeRunningHubKlingV3Model,
  runninghubKlingV3AspectRatio: normalizeRunningHubKlingV3AspectRatio,
  runninghubKlingV3Duration: normalizeRunningHubKlingV3Duration,
  runninghubKlingV3CfgScale: normalizeRunningHubKlingV3CfgScale,
  runninghubKlingV3ShotType: normalizeRunningHubKlingV3ShotType,
  runninghubKlingO3Model: normalizeRunningHubKlingO3Model,
  runninghubKlingO3AspectRatio: normalizeRunningHubKlingO3AspectRatio,
  runninghubKlingO3Duration: normalizeRunningHubKlingO3Duration,
  runninghubKlingO3ShotType: normalizeRunningHubKlingO3ShotType,
  runninghubKlingO1AspectRatio: normalizeRunningHubKlingO1AspectRatio,
  runninghubKlingO1Duration: normalizeRunningHubKlingO1Duration,
  runninghubHailuo23Duration: normalizeRunningHubHailuo23Duration,
  runninghubHappyHorseResolution: normalizeRunningHubHappyHorseResolution,
  runninghubHappyHorseAspectRatio: normalizeRunningHubHappyHorseAspectRatio,
  runninghubHappyHorseDuration: normalizeRunningHubHappyHorseDuration,
  runninghubHappyHorseAudioSetting: normalizeRunningHubHappyHorseAudioSetting,
  runninghubSeedance2Resolution: normalizeRunningHubSeedance2Resolution,
  runninghubSeedance2Duration: normalizeRunningHubSeedance2Duration,
  runninghubSeedance25Duration: normalizeRunningHubSeedance25Duration,
  runninghubSeedance2Ratio: normalizeRunningHubSeedance2Ratio,
  runninghubVeo3Resolution: normalizeRunningHubVeo3Resolution,
  runninghubVeo3AspectRatio: normalizeRunningHubVeo3AspectRatio,
  runninghubVeo3Duration: normalizeRunningHubVeo3Duration,
  runninghubWan27Resolution: normalizeRunningHubWan27Resolution,
  runninghubWan27AspectRatio: normalizeRunningHubWan27AspectRatio,
  runninghubWan27Duration: normalizeRunningHubWan27Duration,
  apimartGoogleSearch: resolveApimartGoogleSearch,
  apimartGoogleImageSearch: resolveApimartGoogleImageSearch,
  booleanParam: normalizeBooleanParam,
  numberParam: normalizeNumberParam,
  integerParam: normalizeIntegerParam,
  stringParam: normalizeStringParam,
  first: firstArrayItem,
  second: secondArrayItem,
  providerRatioSize: resolveProviderRatioSize
});
function resolveRequestManifest(_0x5143ee, _0x4edc78, _0x3e7699) {
  let _0x557a51 = _0x5143ee;
  let modelExecution = resolveModelExecution(_0x5143ee.model, {
    providerHint: _0x4edc78
  });
  if (_0x4edc78 && (!modelExecution?.modelManifest || modelExecution.modelManifest.provider !== _0x4edc78) && !String(_0x5143ee.model || "").includes("/")) {
    const _0x3bd399 = _0x4edc78 + "/" + _0x5143ee.model;
    const modelExecution2 = resolveModelExecution(_0x3bd399);
    if (modelExecution2?.modelManifest?.provider === _0x4edc78) {
      modelExecution = modelExecution2;
      _0x557a51 = {
        ..._0x5143ee,
        model: _0x3bd399
      };
    }
  }
  if (modelExecution?.canonicalModelId && modelExecution.canonicalModelId !== String(_0x5143ee.model || "").trim()) {
    _0x557a51 = {
      ..._0x5143ee,
      model: modelExecution.canonicalModelId
    };
  }
  const modelManifest = modelExecution?.modelManifest;
  const executionManifest = modelExecution?.executionManifest;
  if (!modelManifest || !executionManifest || modelManifest.adapterType !== "modelApi" || executionManifest.adapterType !== "modelApi" || modelManifest.kind !== _0x3e7699 || executionManifest.kind !== _0x3e7699) {
    return null;
  }
  const provider = modelManifest.provider;
  if (_0x4edc78 && provider !== _0x4edc78) {
    return null;
  }
  if (provider === "runninghub") {
    const runningHubModelApiProfileId = resolveRunningHubModelApiProfileId(modelManifest.modelId, _0x557a51?.providerProfileId || _0x557a51?.rhProviderProfileId);
    _0x557a51 = {
      ..._0x557a51,
      providerProfileId: runningHubModelApiProfileId,
      rhProviderProfileId: runningHubModelApiProfileId
    };
  }
  return {
    provider: provider,
    modelManifest: modelManifest,
    executionManifest: executionManifest,
    effectivePayload: _0x557a51
  };
}
async function buildManifestMappedBody(execution) {
  const bodyFromMapping = await buildBodyFromMapping({
    bodyMapping: execution.executionManifest.bodyMapping,
    context: execution,
    transforms: BODY_MAPPING_TRANSFORMS
  });
  const bodyResolver = execution.executionManifest.extensions?.bodyResolver;
  if (!bodyResolver) {
    return bodyFromMapping;
  }
  const modelApiBodyResolver = getModelApiBodyResolver(bodyResolver);
  if (typeof modelApiBodyResolver !== "function") {
    throw new Error("Unsupported model API bodyResolver: " + bodyResolver);
  }
  return modelApiBodyResolver({
    ...execution,
    currentBody: bodyFromMapping
  });
}
function resolveDefaultApiUrl(_0x40caeb, _0x45af42, _0x42eef5) {
  const _0x454618 = String(_0x42eef5.endpoint || "").trim();
  if (/^https?:\/\//i.test(_0x454618)) {
    return _0x454618;
  }
  const _0x20992d = _0x40caeb === "grsai" ? String(_0x45af42.apiUrl || "").replace(/\/v1\/?$/, "").replace(/\/+$/, "") : String(_0x45af42.apiUrl || "").replace(/\/+$/, "");
  const _0x142cad = _0x454618.match(/^\/(v\d+(?:beta)?)(?:\/|$)/i)?.[1];
  if (_0x142cad && new RegExp("/" + _0x142cad + "$", "i").test(_0x20992d)) {
    return "" + _0x20992d.slice(0, -(_0x142cad.length + 1)) + _0x454618;
  }
  return "" + _0x20992d + _0x454618;
}
const CUSTOM_PROVIDER_TASK_SUCCESS_STATUS_ALIASES = Object.freeze(["succeeded", "success", "completed", "complete", "done", "finished"]);
const CUSTOM_PROVIDER_TASK_FAILURE_STATUS_ALIASES = Object.freeze(["failed", "failure", "fail", "error", "cancelled", "canceled", "expired"]);
export function resolveManifestTaskPolling(_0x1ce24c, _0x4226e5, _0x32229f, execution) {
  const taskPolling = _0x32229f.extensions?.taskPolling;
  if (!taskPolling || typeof taskPolling !== "object" || Array.isArray(taskPolling)) {
    return null;
  }
  const _0x4f2466 = String(_0x4226e5.apiUrl || "").replace(/\/v1\/?$/, "").replace(/\/+$/, "");
  const _0x22b2f6 = String(taskPolling.urlTemplate || "").trim();
  const _0x528b5b = Array.isArray(taskPolling.fallbackUrlTemplates) ? taskPolling.fallbackUrlTemplates.map(_0x46762c => String(_0x46762c || "").trim()).filter(Boolean).map(_0x32e069 => _0x32e069.replace("{baseUrl}", _0x4f2466)) : [];
  const _0x5be559 = Number(taskPolling.pollIntervalMs);
  const _0x5c84a0 = Number(taskPolling.maxWaitMs);
  const _0x4afa11 = typeof taskPolling.waitUntilTerminal === "boolean" ? taskPolling.waitUntilTerminal : isCustomProviderId(_0x1ce24c);
  const _0x1f66ee = taskPolling.continuePollingOnSuccessWithoutResult === true;
  const _0x36a1d6 = _0x57761c => Array.isArray(_0x57761c) ? [...new Set(_0x57761c.map(_0x578543 => String(_0x578543 || "").trim().toLowerCase()).filter(_0x2801c8 => /^[a-z][a-z0-9_-]{0,63}$/.test(_0x2801c8)))].slice(0, 16) : [];
  const isCustomProviderId2 = isCustomProviderId(_0x1ce24c);
  const _0x1f80e8 = _0x36a1d6([...(Array.isArray(taskPolling.successStatuses) ? taskPolling.successStatuses : []), ...(isCustomProviderId2 ? CUSTOM_PROVIDER_TASK_SUCCESS_STATUS_ALIASES : [])]);
  const _0x188c89 = _0x36a1d6([...(Array.isArray(taskPolling.failedStatuses) ? taskPolling.failedStatuses : []), ...(isCustomProviderId2 ? CUSTOM_PROVIDER_TASK_FAILURE_STATUS_ALIASES : [])]);
  const _0x2e367e = (_0x5f0f97, _0x62f22f = []) => {
    const _0x5d9d5b = Array.isArray(_0x5f0f97) ? _0x5f0f97 : _0x62f22f;
    return [...new Set(_0x5d9d5b.map(_0x15a5b1 => Number(_0x15a5b1)).filter(_0x48e15f => Number.isInteger(_0x48e15f) && _0x48e15f >= 400 && _0x48e15f <= 599))].slice(0, 16);
  };
  const _0x26d1a7 = taskPolling.transportErrorPolicy && typeof taskPolling.transportErrorPolicy === "object" && !Array.isArray(taskPolling.transportErrorPolicy) ? taskPolling.transportErrorPolicy : null;
  const isCustomProviderId3 = isCustomProviderId(_0x1ce24c);
  const _0x1dde79 = _0x26d1a7 || isCustomProviderId3 ? {
    maxConsecutiveErrors: Math.min(10, Math.max(1, Math.trunc(Number(_0x26d1a7?.maxConsecutiveErrors) || 3))),
    retryableStatuses: _0x2e367e(_0x26d1a7?.retryableStatuses, [408, 425, 429, 500, 502, 503, 504]),
    terminalStatuses: _0x2e367e(_0x26d1a7?.terminalStatuses, [400, 401, 403, 404, 405, 409, 410, 413, 422]),
    surfaceLastError: _0x26d1a7?.surfaceLastError !== false
  } : null;
  return {
    method: String(taskPolling.method || "GET").trim().toUpperCase() || "GET",
    mode: String(taskPolling.mode || "task-proxy").trim() || "task-proxy",
    urlTemplate: _0x22b2f6.replace("{baseUrl}", _0x4f2466),
    ...(taskPolling.downloadTaskContent === true ? {
      downloadTaskContent: true
    } : {}),
    ...(_0x528b5b.length > 0 ? {
      fallbackUrlTemplates: _0x528b5b
    } : {}),
    headersMode: String(taskPolling.headersMode || "bearer").trim() || "bearer",
    ...(Number.isFinite(_0x5be559) ? {
      pollIntervalMs: Math.min(30000, Math.max(1000, Math.trunc(_0x5be559)))
    } : {}),
    ...(Number.isFinite(_0x5c84a0) ? {
      maxWaitMs: Math.min(7200000, Math.max(60000, Math.trunc(_0x5c84a0)))
    } : {}),
    ...(_0x4afa11 ? {
      waitUntilTerminal: true
    } : {}),
    ...(_0x1f66ee ? {
      continuePollingOnSuccessWithoutResult: true
    } : {}),
    ...(_0x1f80e8.length > 0 ? {
      successStatuses: _0x1f80e8
    } : {}),
    ...(_0x188c89.length > 0 ? {
      failedStatuses: _0x188c89
    } : {}),
    ...(_0x1dde79 ? {
      transportErrorPolicy: _0x1dde79
    } : {}),
    provider: _0x1ce24c,
    executionId: _0x32229f.id,
    modelId: execution?.modelManifest?.modelId || ""
  };
}
const SAFE_MANIFEST_ERROR_RULE_TYPES = new Set(["AUTH_ERROR", "CONTENT_FILTERED", "FORBIDDEN", "INSUFFICIENT_BALANCE", "INVALID_PARAMS", "MODEL_UNAVAILABLE", "NETWORK_ERROR", "RATE_LIMIT", "SERVER_ERROR", "SERVICE_UNAVAILABLE", "TASK_FAILED", "TIMEOUT", "UNKNOWN"]);
export function resolveManifestErrorRules(_0x2ebe0a = {}) {
  const errorRules = _0x2ebe0a?.extensions?.errorRules;
  if (!Array.isArray(errorRules)) {
    return [];
  }
  return errorRules.slice(0, 12).flatMap(_0x574c4c => {
    if (!_0x574c4c || typeof _0x574c4c !== "object" || Array.isArray(_0x574c4c)) {
      return [];
    }
    const _0x5f5a8f = String(_0x574c4c.phase || "any").trim().toLowerCase();
    const _0x516a4f = String(_0x574c4c.type || "").trim().toUpperCase();
    const _0x316404 = [...new Set((Array.isArray(_0x574c4c.httpStatuses) ? _0x574c4c.httpStatuses : []).map(_0x3c9f6c => Number(_0x3c9f6c)).filter(_0x485845 => Number.isInteger(_0x485845) && _0x485845 >= 400 && _0x485845 <= 599))].slice(0, 12);
    const _0x58a6c3 = [...new Set((Array.isArray(_0x574c4c.messageIncludesAny) ? _0x574c4c.messageIncludesAny : []).map(_0x4f4f2a => String(_0x4f4f2a || "").replace(/\s+/g, " ").trim()).filter(_0x3684c8 => _0x3684c8 && _0x3684c8.length <= 240))].slice(0, 6);
    if (!["any", "submit", "poll"].includes(_0x5f5a8f) || !SAFE_MANIFEST_ERROR_RULE_TYPES.has(_0x516a4f) || typeof _0x574c4c.retryable !== "boolean" || _0x316404.length === 0 && _0x58a6c3.length === 0) {
      return [];
    }
    const _0x33ef6a = String(_0x574c4c.userMessage || "").replace(/\s+/g, " ").trim().slice(0, 500);
    const _0x734217 = String(_0x574c4c.hint || "").replace(/\s+/g, " ").trim().slice(0, 500);
    return [{
      phase: _0x5f5a8f,
      ...(_0x316404.length > 0 ? {
        httpStatuses: _0x316404
      } : {}),
      ...(_0x58a6c3.length > 0 ? {
        messageIncludesAny: _0x58a6c3
      } : {}),
      type: _0x516a4f,
      retryable: _0x574c4c.retryable,
      ...(_0x33ef6a ? {
        userMessage: _0x33ef6a
      } : {}),
      ...(_0x734217 ? {
        hint: _0x734217
      } : {})
    }];
  });
}
function resolveManifestApiUrl(_0x4ef7b9, _0x133d59, _0x408971, _0x14b703) {
  const endpointResolver = _0x408971.extensions?.endpointResolver;
  let _0x4cc0da = "";
  if (!endpointResolver) {
    _0x4cc0da = resolveDefaultApiUrl(_0x4ef7b9, _0x133d59, _0x408971);
  } else {
    const modelApiEndpointResolver = getModelApiEndpointResolver(endpointResolver);
    if (typeof modelApiEndpointResolver !== "function") {
      throw new Error("Unsupported model API endpointResolver: " + endpointResolver);
    }
    _0x4cc0da = modelApiEndpointResolver({
      provider: _0x4ef7b9,
      cfg: _0x133d59,
      executionManifest: _0x408971,
      ..._0x14b703
    });
  }
  if (!_0x4cc0da) {
    throw new Error("Model API endpointResolver returned empty url: " + endpointResolver);
  }
  if (_0x4ef7b9 === "runninghub") {
    return remapRunningHubModelApiUrl(_0x4cc0da, _0x14b703?.payload?.providerProfileId);
  }
  return _0x4cc0da;
}
function doesResolverOwnInputResolution(_0x4a73ee) {
  const extensions = _0x4a73ee?.extensions || {};
  return extensions.resolverOwnsInputs === true || String(extensions.inputResolutionMode || "").trim() === "resolverOwned";
}
export async function buildVideoRequestFromManifest(_0x42fa04, _0x27596e, _0x420262, _0xed88d6 = {}) {
  const _0x36d31d = String(_0xed88d6.expectedProvider || "").trim().toLowerCase();
  const requestManifest = resolveRequestManifest(_0x42fa04, _0x36d31d, "video");
  if (!requestManifest) {
    return null;
  }
  const {
    provider: provider,
    modelManifest: modelManifest,
    executionManifest: executionManifest,
    effectivePayload: effectivePayload
  } = requestManifest;
  if (!isSupportedModelApiProvider(provider, VIDEO_MODEL_API_PROVIDERS)) {
    return null;
  }
  validateStrictModelUiSchemaParams(effectivePayload, modelManifest, executionManifest);
  validateStrictVideoInputCounts(effectivePayload, modelManifest, executionManifest);
  const _0x3d3549 = sanitizeModelUiSchemaParams(modelManifest.modelId, effectivePayload.generationParams, {
    includeDefaults: true
  });
  const videoAspectRatioExecutionFallback = applyVideoAspectRatioExecutionFallback({
    ...effectivePayload,
    generationParams: mergeRootAspectRatioIntoGenerationParams(effectivePayload, _0x3d3549)
  }, modelManifest);
  const providerConfig = resolveProviderConfig(provider, videoAspectRatioExecutionFallback, _0x420262);
  const apiKey = resolveApiKey(provider, videoAspectRatioExecutionFallback, _0x420262, providerConfig);
  if (!apiKey) {
    throwMissingApiKey(provider);
  }
  const isCustomProviderModelManifest2 = isCustomProviderModelManifest(modelManifest);
  const _0x52c7f8 = doesResolverOwnInputResolution(executionManifest) && !isCustomProviderModelManifest2;
  const _0x3bd357 = _0x52c7f8 ? {} : await resolveInputImagesBySlot(provider, videoAspectRatioExecutionFallback, apiKey, _0x420262, {
    modelManifest: modelManifest,
    baseUrl: providerConfig.apiUrl,
    executionManifest: executionManifest,
    forceCustomProviderFreeImageHost: isCustomProviderModelManifest2
  });
  const _0x1c52c2 = Object.keys(_0x3bd357).length > 0;
  const _0x16b953 = _0x1c52c2 ? Object.values(_0x3bd357).map(_0x51532a => String(_0x51532a || "").trim()).filter(Boolean) : [];
  const _0x1d6e49 = !_0x52c7f8 ? await resolveVideoInputImages(_0x1c52c2 ? omitSlotImageUrlsFromVideoInputs(videoAspectRatioExecutionFallback) : videoAspectRatioExecutionFallback, apiKey, _0x420262, {
    modelManifest: executionManifest.extensions?.bodyResolver ? null : modelManifest,
    provider: provider,
    baseUrl: providerConfig.apiUrl,
    executionManifest: executionManifest,
    forceCustomProviderFreeImageHost: isCustomProviderModelManifest2
  }) : [];
  const _0x51df95 = _0x52c7f8 ? [] : _0x1c52c2 ? Array.from(new Set([..._0x16b953, ..._0x1d6e49])) : _0x1d6e49;
  const _0x5548f5 = _0x52c7f8 ? [] : await resolveInputVideos(videoAspectRatioExecutionFallback, apiKey, _0x420262, {
    modelManifest: modelManifest,
    provider: provider,
    baseUrl: providerConfig.apiUrl,
    executionManifest: executionManifest,
    providerProfileId: videoAspectRatioExecutionFallback.providerProfileId
  });
  const _0x11d6ae = _0x52c7f8 ? [] : await resolveInputAudios(videoAspectRatioExecutionFallback, apiKey, _0x420262, {
    modelManifest: modelManifest,
    provider: provider,
    baseUrl: providerConfig.apiUrl,
    executionManifest: executionManifest,
    providerProfileId: videoAspectRatioExecutionFallback.providerProfileId
  });
  const executionModelToken = resolveExecutionModelToken(executionManifest, videoAspectRatioExecutionFallback);
  const _0x5e0fbb = {
    provider: provider,
    modelManifest: modelManifest,
    executionManifest: executionManifest,
    rawPayload: effectivePayload,
    payload: videoAspectRatioExecutionFallback,
    finalPrompt: _0x27596e,
    modelToken: executionModelToken,
    apiKey: apiKey,
    ctx: _0x420262,
    finalUrls: _0x51df95,
    finalUrlsBySlot: _0x3bd357,
    inputImages: _0x51df95,
    inputVideos: _0x5548f5,
    inputAudios: _0x11d6ae
  };
  const manifestMappedBody = await buildManifestMappedBody(_0x5e0fbb);
  return {
    url: "/api/v2/proxy/image",
    headers: executionManifest.headers || {
      "Content-Type": "application/json"
    },
    body: {
      apiUrl: resolveManifestApiUrl(provider, providerConfig, executionManifest, _0x5e0fbb),
      apiKey: apiKey,
      ...manifestMappedBody,
      ...buildModelCatalogIdentity(provider, modelManifest)
    },
    responseMapping: executionManifest.responseMapping,
    errorRules: resolveManifestErrorRules(executionManifest),
    taskPolling: resolveManifestTaskPolling(provider, providerConfig, executionManifest, _0x5e0fbb),
    useOpenapiQuery: provider === "runninghub",
    adapterTrace: {
      source: "manifest",
      executionId: executionManifest.id,
      modelId: _0x42fa04.model
    }
  };
}
function getFixedInputSlotOrderByKind(_0x21f6a8 = null, _0x2d0f76 = "") {
  const _0x5b8e97 = String(_0x2d0f76 || "").trim();
  const _0x534f43 = Array.isArray(_0x21f6a8?.inputSlots?.fixedSlots) ? _0x21f6a8.inputSlots.fixedSlots : [];
  return _0x534f43.filter(_0x1d5e9d => String(_0x1d5e9d?.kind || "").trim() === _0x5b8e97).map(_0xbffd47 => String(_0xbffd47?.id || "").trim()).filter(Boolean);
}
function getAudioRefUrl(_0x2ed116 = {}) {
  return String(_0x2ed116?.url || _0x2ed116?.audioUrl || _0x2ed116?.src || "").trim();
}
function orderAudioRefsByManifestSlots(_0x48bda0 = [], _0x47c1c6 = null) {
  const _0x476b7c = (Array.isArray(_0x48bda0) ? _0x48bda0 : []).filter(_0x1a3b57 => getAudioRefUrl(_0x1a3b57));
  const fixedInputSlotOrderByKind = getFixedInputSlotOrderByKind(_0x47c1c6, "audio");
  if (fixedInputSlotOrderByKind.length === 0 || _0x476b7c.length <= 1) {
    return _0x476b7c;
  }
  const set = new Set();
  const _0x3f4161 = [];
  fixedInputSlotOrderByKind.forEach(_0x274ad4 => {
    const index = _0x476b7c.findIndex((_0xaafd66, _0x4c0518) => !set.has(_0x4c0518) && String(_0xaafd66?.refSlot || "").trim() === _0x274ad4);
    if (index < 0) {
      return;
    }
    set.add(index);
    _0x3f4161.push(_0x476b7c[index]);
  });
  _0x476b7c.forEach((_0x34a0ec, _0x101d72) => {
    if (!set.has(_0x101d72)) {
      _0x3f4161.push(_0x34a0ec);
    }
  });
  return _0x3f4161;
}
function mergeAudioRefsIntoPayload(_0x36e993 = {}, _0x472227 = null) {
  const _0x5e5da8 = Array.isArray(_0x36e993?.audioRefs) ? _0x36e993.audioRefs : [];
  const _0x4d5aad = orderAudioRefsByManifestSlots(_0x5e5da8, _0x472227).map(_0x56ba5c => getAudioRefUrl(_0x56ba5c)).filter(Boolean);
  if (_0x4d5aad.length === 0) {
    return _0x36e993;
  }
  const inputList = normalizeInputList(_0x36e993.audioUrls);
  const set = new Set(_0x4d5aad);
  return {
    ..._0x36e993,
    audioUrls: [...inputList.filter(_0x51571a => !set.has(_0x51571a)), ..._0x4d5aad]
  };
}
function createModelApiRequestId() {
  const _0x4769bf = Math.random().toString(16).slice(2, 10);
  return Date.now() + "-" + _0x4769bf;
}
function buildTaskProxyHeaders(_0x4d483f, _0xeb89ac, _0x4e7b4a) {
  const _0x987b0f = {
    ...(_0x4d483f || {})
  };
  const _0x2c22ea = String(_0x4e7b4a?.extensions?.apiKeyHeader || "").trim();
  if (_0x2c22ea && _0xeb89ac && !Object.prototype.hasOwnProperty.call(_0x987b0f, _0x2c22ea)) {
    _0x987b0f[_0x2c22ea] = _0xeb89ac;
  }
  const _0x2a506c = String(_0x4e7b4a?.extensions?.requestIdHeader || "").trim();
  if (_0x2a506c && !Object.keys(_0x987b0f).some(_0x3cd694 => _0x3cd694.toLowerCase() === _0x2a506c.toLowerCase())) {
    _0x987b0f[_0x2a506c] = createModelApiRequestId();
  }
  const _0x3be972 = String(_0x4e7b4a?.extensions?.resourceId || "").trim();
  if (_0x3be972 && !Object.keys(_0x987b0f).some(_0x56ae33 => _0x56ae33.toLowerCase() === "x-api-resource-id")) {
    _0x987b0f["X-Api-Resource-Id"] = _0x3be972;
  }
  return _0x987b0f;
}
export async function buildAudioRequestFromManifest(_0x2d1cdb, _0x570fcd, _0x24cd13, _0x1ddb3 = {}) {
  const _0x9bd9c1 = String(_0x1ddb3.expectedProvider || "").trim().toLowerCase();
  const requestManifest = resolveRequestManifest(_0x2d1cdb, _0x9bd9c1, "audio");
  if (!requestManifest) {
    return null;
  }
  const {
    provider: provider,
    modelManifest: modelManifest,
    executionManifest: executionManifest,
    effectivePayload: effectivePayload
  } = requestManifest;
  if (!isSupportedModelApiProvider(provider, AUDIO_MODEL_API_PROVIDERS)) {
    return null;
  }
  const _0x159f5b = mergeAudioRefsIntoPayload(effectivePayload, modelManifest);
  const _0x3b9f00 = mergeUiSchemaDefaultsIntoPayload(_0x159f5b, modelManifest);
  const providerConfig = resolveProviderConfig(provider, _0x3b9f00, _0x24cd13);
  const apiKey = resolveApiKey(provider, _0x3b9f00, _0x24cd13, providerConfig);
  if (!apiKey) {
    throwMissingApiKey(provider);
  }
  const inputImagesBySlot = await resolveInputImagesBySlot(provider, _0x3b9f00, apiKey, _0x24cd13, {
    modelManifest: modelManifest,
    provider: provider,
    baseUrl: providerConfig.apiUrl,
    executionManifest: executionManifest
  });
  const _0x264f5c = Object.keys(inputImagesBySlot).length > 0 ? Object.values(inputImagesBySlot) : await resolveInputImages(provider, _0x3b9f00, apiKey, _0x24cd13, {
    modelManifest: modelManifest,
    provider: provider,
    baseUrl: providerConfig.apiUrl,
    executionManifest: executionManifest
  });
  const inputAudios = await resolveInputAudios(_0x3b9f00, apiKey, _0x24cd13, {
    modelManifest: modelManifest,
    provider: provider,
    baseUrl: providerConfig.apiUrl,
    executionManifest: executionManifest
  });
  const executionModelToken = resolveExecutionModelToken(executionManifest, _0x3b9f00);
  const _0x4ef2da = {
    provider: provider,
    modelManifest: modelManifest,
    executionManifest: executionManifest,
    payload: _0x3b9f00,
    finalPrompt: _0x570fcd,
    modelToken: executionModelToken,
    apiKey: apiKey,
    ctx: _0x24cd13,
    inputImages: _0x264f5c,
    inputVideos: [],
    inputAudios: inputAudios
  };
  const manifestMappedBody = await buildManifestMappedBody(_0x4ef2da);
  const manifestApiUrl = resolveManifestApiUrl(provider, providerConfig, executionManifest, _0x4ef2da);
  const _0x4ae336 = String(executionManifest.extensions?.proxyMode || "").trim().toLowerCase();
  if (_0x4ae336 === "task") {
    return {
      url: "/api/v2/proxy/task?apiUrl=" + encodeURIComponent(manifestApiUrl),
      headers: buildTaskProxyHeaders(executionManifest.headers || {
        "Content-Type": "application/json"
      }, apiKey, executionManifest),
      body: manifestMappedBody,
      responseMapping: executionManifest.responseMapping,
      errorRules: resolveManifestErrorRules(executionManifest),
      adapterTrace: {
        source: "manifest",
        executionId: executionManifest.id,
        modelId: _0x3b9f00.model
      },
      meta: {
        provider: provider,
        adapterType: "modelApi",
        audioWorkflowKey: modelManifest.modelId,
        audioWorkflowLabel: modelManifest.displayName || modelManifest.modelId,
        model: modelManifest.modelId,
        executionId: executionManifest.id,
        isManifestAudioModelApi: true
      }
    };
  }
  return {
    url: "/api/v2/proxy/image",
    headers: executionManifest.headers || {
      "Content-Type": "application/json"
    },
    body: {
      apiUrl: manifestApiUrl,
      apiKey: apiKey,
      ...manifestMappedBody
    },
    responseMapping: executionManifest.responseMapping,
    errorRules: resolveManifestErrorRules(executionManifest),
    adapterTrace: {
      source: "manifest",
      executionId: executionManifest.id,
      modelId: _0x3b9f00.model
    },
    meta: {
      provider: provider,
      adapterType: "modelApi",
      audioWorkflowKey: modelManifest.modelId,
      audioWorkflowLabel: modelManifest.displayName || modelManifest.modelId,
      model: modelManifest.modelId,
      executionId: executionManifest.id,
      isManifestAudioModelApi: true
    }
  };
}
function normalizeTextMaxOutputTokens(_0x58e653) {
  const _0x361552 = Math.trunc(Number(_0x58e653) || 0);
  if (_0x361552 > 0) {
    return _0x361552;
  } else {
    return 0;
  }
}
function resolveGeminiNativeVideoApiUrl(_0x31fa28, _0x356281, _0x75a02, _0x421194) {
  const geminiNativeVideo = _0x75a02.extensions?.geminiNativeVideo;
  const _0x578afe = String(geminiNativeVideo?.endpointTemplate || "").trim();
  if (!_0x578afe || !_0x578afe.includes("{model}")) {
    throw new Error("Gemini native video manifest requires an endpointTemplate with {model}");
  }
  const _0x3c8409 = _0x578afe.replace("{model}", encodeURIComponent(_0x421194.modelToken));
  const defaultApiUrl = resolveDefaultApiUrl(_0x31fa28, _0x356281, {
    endpoint: _0x3c8409
  });
  if (_0x31fa28 === "runninghub") {
    return remapRunningHubModelApiUrl(defaultApiUrl, _0x421194?.payload?.providerProfileId);
  } else {
    return defaultApiUrl;
  }
}
function buildGeminiNativeThinkingConfig(_0x478743, _0x2f7b7a) {
  const _0x4d9d2e = String(_0x478743?.type || "").trim().toLowerCase();
  if (_0x4d9d2e !== "disabled") {
    return {};
  }
  const thinkingControl = _0x2f7b7a?.thinkingControl;
  if (thinkingControl?.disabledUnsupported === true) {
    throw new Error("当前 Gemini 模型不支持关闭思考，请改用支持无思考模式的模型");
  }
  const _0x582505 = Number(thinkingControl?.disabledBudget);
  if (!Number.isFinite(_0x582505) || _0x582505 < 0) {
    return {};
  }
  return {
    thinkingConfig: {
      thinkingBudget: Math.trunc(_0x582505),
      includeThoughts: thinkingControl?.includeThoughts === true
    }
  };
}
function buildGeminiNativeGenerationConfig(_0x39ca2e, _0x58af5f, _0x4cfba6, _0x146e57) {
  const textStructuredOutput = normalizeTextStructuredOutput(_0x39ca2e);
  return {
    ...(_0x58af5f ? {
      maxOutputTokens: _0x58af5f
    } : {}),
    ...buildGeminiNativeThinkingConfig(_0x4cfba6, _0x146e57),
    ...(textStructuredOutput ? {
      responseMimeType: "application/json",
      responseJsonSchema: textStructuredOutput.schema
    } : {})
  };
}
export async function buildTextRequestFromManifest(_0x46dca5, _0x27449c, _0x2c2732, _0x1788f9 = {}) {
  const _0x325dff = String(_0x1788f9.expectedProvider || "").trim().toLowerCase();
  const requestManifest = resolveRequestManifest(_0x46dca5, _0x325dff, "text");
  if (!requestManifest) {
    return null;
  }
  const {
    provider: provider,
    modelManifest: modelManifest,
    effectivePayload: effectivePayload
  } = requestManifest;
  if (requestManifest.executionManifest.extensions?.audioModelApi) {
    return buildRunningHubCatalogRequest(effectivePayload, _0x27449c, requestManifest, _0x2c2732);
  }
  const _0x47b124 = mergeUiSchemaDefaultsIntoPayload(effectivePayload, modelManifest);
  const textMediaExecution = selectTextMediaExecution(requestManifest.executionManifest, _0x47b124, _0x2c2732);
  const providerConfig = resolveProviderConfig(provider, _0x47b124, _0x2c2732);
  const apiKey = resolveApiKey(provider, _0x47b124, _0x2c2732, providerConfig) || providerConfig.apiKey;
  if (!apiKey) {
    throwMissingApiKey(provider);
  }
  const executionModelToken = resolveExecutionModelToken(textMediaExecution, _0x47b124);
  const _0x1a868a = {
    provider: provider,
    modelManifest: modelManifest,
    executionManifest: textMediaExecution,
    payload: _0x47b124,
    finalPrompt: _0x27449c,
    modelToken: executionModelToken,
    apiKey: apiKey,
    ctx: _0x2c2732,
    inputImages: [],
    inputVideos: [],
    inputAudios: []
  };
  const isCustomProviderModelManifest2 = isCustomProviderModelManifest(modelManifest);
  const _0x9966d8 = String(textMediaExecution.extensions?.structuredOutputMode || "json_schema").trim();
  const textStructuredOutputRequestMeta = getTextStructuredOutputRequestMeta(_0x47b124.structuredOutput, {
    mode: _0x9966d8
  });
  const textMaxOutputTokens = normalizeTextMaxOutputTokens(_0x47b124.maxOutputTokens);
  const _0x2af57b = String(_0x47b124.thinking?.type || "").trim();
  const _0x4e9a3d = String(textMediaExecution.extensions?.thinkingControlMode || "").trim();
  const _0x5304fc = String(_0x47b124.reasoningEffort || _0x47b124.reasoning_effort || "").trim().toLowerCase();
  const _0x39a280 = ["none", "minimal", "low", "medium", "high"].includes(_0x5304fc) ? _0x5304fc : "";
  const _0x460979 = textMediaExecution.extensions?.reasoningEffortMode === "openai" ? _0x39a280 || (_0x2af57b === "disabled" ? "minimal" : _0x2af57b === "enabled" ? "medium" : "") : "";
  const geminiNativeVideo = textMediaExecution.extensions?.geminiNativeVideo;
  const _0x45da80 = Array.isArray(_0x47b124.inputVideoUrls) ? _0x47b124.inputVideoUrls.filter(Boolean) : [];
  if (geminiNativeVideo && _0x45da80.length > 0) {
    if (typeof _0x2c2732.buildGeminiNativeVideoUserParts !== "function") {
      throw new Error("Gemini native video manifest requires user content resolver");
    }
    const geminiNativeGenerationConfig = buildGeminiNativeGenerationConfig(_0x47b124.structuredOutput, textMaxOutputTokens, _0x47b124.thinking, geminiNativeVideo);
    const _0x1236fd = typeof _0x2c2732.resolveChatCompletionInputUrls === "function" ? _0x2c2732.resolveChatCompletionInputUrls({
      providerId: provider,
      mediaPolicy: geminiNativeVideo.mediaPolicy || "image-video",
      inputUrls: _0x47b124.inputUrls || [],
      inputImageUrls: _0x47b124.inputImageUrls || [],
      inputVideoUrls: _0x45da80,
      inputAudioUrls: []
    }) : {
      inputUrls: _0x47b124.inputUrls || [],
      inputImageUrls: _0x47b124.inputImageUrls || [],
      inputVideoUrls: _0x45da80
    };
    const geminiNativeVideoUserParts = await _0x2c2732.buildGeminiNativeVideoUserParts(_0x27449c, _0x1236fd, apiKey, provider, {
      mediaPolicy: geminiNativeVideo.mediaPolicy || "image-video",
      inputImageUrls: _0x47b124.inputImageUrls || [],
      inputVideoUrls: _0x45da80,
      videoInputEncoding: geminiNativeVideo.videoInputEncoding,
      signal: _0x47b124.signal,
      imageUploadProvider: geminiNativeVideo.imageUploadProvider || geminiNativeVideo.uploadProvider || provider,
      videoUploadProvider: geminiNativeVideo.videoUploadProvider || geminiNativeVideo.uploadProvider || provider,
      apiUrl: providerConfig.apiUrl
    });
    return {
      url: "/api/v2/proxy/completions",
      headers: textMediaExecution.headers || {
        "Content-Type": "application/json"
      },
      body: {
        apiUrl: resolveGeminiNativeVideoApiUrl(provider, providerConfig, textMediaExecution, _0x1a868a),
        apiKey: apiKey,
        ...(_0x47b124.systemPrompt ? {
          systemInstruction: {
            parts: [{
              text: _0x47b124.systemPrompt
            }]
          }
        } : {}),
        contents: [{
          role: "user",
          parts: geminiNativeVideoUserParts
        }],
        ...(Object.keys(geminiNativeGenerationConfig).length > 0 ? {
          generationConfig: geminiNativeGenerationConfig
        } : {})
      },
      responseMapping: textMediaExecution.responseMapping,
      errorRules: resolveManifestErrorRules(textMediaExecution),
      isProxy: true,
      structuredOutput: textStructuredOutputRequestMeta,
      adapterTrace: {
        source: "manifest",
        executionId: textMediaExecution.id,
        modelId: _0x47b124.model
      }
    };
  }
  if (textMediaExecution.endpointMode === "responses") {
    const textResponsesBody = await buildTextResponsesBody({
      executionManifest: textMediaExecution,
      payload: _0x47b124,
      finalPrompt: _0x27449c,
      apiKey: apiKey,
      provider: provider,
      modelToken: executionModelToken,
      cfg: providerConfig,
      ctx: _0x2c2732,
      maxOutputTokens: textMaxOutputTokens,
      thinkingType: _0x2af57b,
      thinkingControlMode: _0x4e9a3d,
      forceCustomProviderFreeImageHost: isCustomProviderModelManifest2
    });
    return {
      url: "/api/v2/proxy/completions",
      headers: textMediaExecution.headers || {
        "Content-Type": "application/json"
      },
      body: {
        apiUrl: resolveManifestApiUrl(provider, providerConfig, textMediaExecution, _0x1a868a),
        ...textResponsesBody
      },
      responseMapping: textMediaExecution.responseMapping,
      errorRules: resolveManifestErrorRules(textMediaExecution),
      isProxy: true,
      structuredOutput: textStructuredOutputRequestMeta,
      adapterTrace: {
        source: "manifest",
        executionId: textMediaExecution.id,
        modelId: _0x47b124.model
      }
    };
  }
  const _0x5ed9fd = String(textMediaExecution.endpointMode || "").trim();
  if (!_0x5ed9fd || _0x5ed9fd === "chat-completion") {
    if (typeof _0x2c2732.buildChatCompletionUserContent !== "function") {
      throw new Error("chat-completion text manifest requires user content resolver");
    }
    const _0x41c0c4 = typeof _0x2c2732.resolveChatCompletionInputUrls === "function" ? _0x2c2732.resolveChatCompletionInputUrls({
      providerId: provider,
      mediaPolicy: textMediaExecution.extensions?.chatCompletionInputPolicy,
      inputUrls: _0x47b124.inputUrls || [],
      inputImageUrls: _0x47b124.inputImageUrls || [],
      inputVideoUrls: _0x47b124.inputVideoUrls || [],
      inputAudioUrls: _0x47b124.inputAudioUrls || []
    }) : _0x47b124.inputImageUrls || _0x47b124.inputUrls || [];
    const chatCompletionUserContent = await _0x2c2732.buildChatCompletionUserContent(_0x27449c, _0x41c0c4, apiKey, provider, {
      mediaPolicy: textMediaExecution.extensions?.chatCompletionInputPolicy,
      inputImageUrls: _0x47b124.inputImageUrls || [],
      inputVideoUrls: _0x47b124.inputVideoUrls || [],
      inputAudioUrls: _0x47b124.inputAudioUrls || [],
      forceCustomProviderFreeImageHost: isCustomProviderModelManifest2,
      apiUrl: providerConfig.apiUrl,
      providerProfileId: _0x47b124.providerProfileId,
      strictUpload: textMediaExecution.extensions?.strictUpload === true,
      mediaInputEncoding: textMediaExecution.extensions?.mediaInputEncoding,
      signal: _0x47b124.signal
    });
    return {
      url: "/api/v2/proxy/completions",
      headers: textMediaExecution.headers || {
        "Content-Type": "application/json"
      },
      body: {
        apiUrl: resolveManifestApiUrl(provider, providerConfig, textMediaExecution, _0x1a868a),
        apiKey: apiKey,
        model: executionModelToken,
        stream: textMediaExecution.extensions?.streaming === true,
        messages: [{
          role: "system",
          content: buildTextStructuredOutputSystemPrompt(_0x47b124.systemPrompt, _0x47b124.structuredOutput, {
            mode: _0x9966d8
          })
        }, {
          role: "user",
          content: chatCompletionUserContent
        }],
        ...(textMaxOutputTokens ? {
          max_tokens: textMaxOutputTokens
        } : {}),
        ...(_0x460979 ? {
          reasoning_effort: _0x460979
        } : _0x2af57b && _0x4e9a3d === "thinking" ? {
          thinking: {
            type: _0x2af57b
          }
        } : {}),
        ...buildChatCompletionsStructuredOutput(_0x47b124.structuredOutput, {
          mode: _0x9966d8
        }),
        ...(await buildBodyFromMapping({
          bodyMapping: textMediaExecution.extensions?.chatCompletionBodyMapping || [],
          context: _0x1a868a
        }))
      },
      responseMapping: textMediaExecution.responseMapping,
      errorRules: resolveManifestErrorRules(textMediaExecution),
      isProxy: true,
      structuredOutput: textStructuredOutputRequestMeta,
      adapterTrace: {
        source: "manifest",
        executionId: textMediaExecution.id,
        modelId: _0x47b124.model
      }
    };
  }
  if (_0x5ed9fd && _0x5ed9fd !== "image-to-text") {
    throw new Error("Unsupported text manifest endpointMode: " + _0x5ed9fd);
  }
  const _0x233af2 = Array.isArray(_0x47b124.inputImageUrls) ? _0x47b124.inputImageUrls : [];
  if (_0x233af2.length === 0) {
    throw new Error("RunningHub image-to-text manifest requires an image input");
  }
  const runningHubTextImageUrl = await _0x2c2732.buildRunningHubTextImageUrl(_0x233af2, apiKey, {
    apiUrl: providerConfig.apiUrl,
    providerProfileId: _0x47b124.providerProfileId
  });
  if (!runningHubTextImageUrl) {
    throw new Error("RunningHub 图像识别输入准备失败：未返回有效图片地址，请重新选择图片后重试");
  }
  return {
    url: "/api/v2/proxy/image",
    headers: textMediaExecution.headers || {
      "Content-Type": "application/json"
    },
    body: {
      apiUrl: buildRunningHubModelApiUrl(_0x47b124.providerProfileId, "/openapi/v2/" + textMediaExecution.model),
      apiKey: apiKey,
      prompt: _0x27449c,
      imageUrl: runningHubTextImageUrl
    },
    responseMapping: textMediaExecution.responseMapping,
    errorRules: resolveManifestErrorRules(textMediaExecution),
    isProxy: true,
    adapterTrace: {
      source: "manifest",
      executionId: textMediaExecution.id,
      modelId: _0x47b124.model
    }
  };
}
export async function buildImageRequestFromManifest(_0x435fbe, _0x393abd, _0x7aad61, _0x40ce1f = {}) {
  const _0x3f51d9 = String(_0x40ce1f.expectedProvider || "").trim().toLowerCase();
  const requestManifest = resolveRequestManifest(_0x435fbe, _0x3f51d9, "image");
  if (!requestManifest) {
    return null;
  }
  const {
    provider: provider,
    modelManifest: modelManifest,
    executionManifest: executionManifest,
    effectivePayload: effectivePayload
  } = requestManifest;
  if (!isSupportedModelApiProvider(provider, IMAGE_MODEL_API_PROVIDERS)) {
    return null;
  }
  validateStrictModelUiSchemaParams(effectivePayload, modelManifest, executionManifest);
  validateStrictImageInputCounts(effectivePayload, modelManifest, executionManifest);
  const _0x212535 = mergeUiSchemaDefaultsIntoPayload(effectivePayload, modelManifest);
  const providerConfig = resolveProviderConfig(provider, _0x212535, _0x7aad61);
  const apiKey = resolveApiKey(provider, _0x212535, _0x7aad61, providerConfig);
  if (!apiKey) {
    throwMissingApiKey(provider);
  }
  const inputRouteExecutionManifest = resolveInputRouteExecutionManifest(executionManifest, _0x212535, modelManifest);
  const isMultipartFormExecution2 = isMultipartFormExecution(inputRouteExecutionManifest);
  const _0x4c495d = doesResolverOwnInputResolution(inputRouteExecutionManifest) && !isCustomProviderModelManifest(modelManifest);
  const _0xea6aef = isMultipartFormExecution2 || _0x4c495d ? {} : await resolveInputImagesBySlot(provider, _0x212535, apiKey, _0x7aad61, {
    modelManifest: modelManifest,
    executionManifest: inputRouteExecutionManifest,
    baseUrl: providerConfig.apiUrl
  });
  const _0x5922ae = Object.keys(_0xea6aef).length > 0;
  const _0x11adba = isMultipartFormExecution2 ? await resolveMultipartInputImages(_0x212535, modelManifest, _0x7aad61) : _0x4c495d ? collectResolverOwnedImageInputUrls(_0x212535, modelManifest) : _0x5922ae ? Object.values(_0xea6aef) : await resolveInputImages(provider, _0x212535, apiKey, _0x7aad61, {
    modelManifest: modelManifest,
    executionManifest: inputRouteExecutionManifest,
    baseUrl: providerConfig.apiUrl
  });
  const executionModelToken = resolveExecutionModelToken(inputRouteExecutionManifest, _0x212535);
  const _0x1fe0c1 = {
    provider: provider,
    modelManifest: modelManifest,
    executionManifest: inputRouteExecutionManifest,
    payload: _0x212535,
    finalPrompt: _0x393abd,
    modelToken: executionModelToken,
    apiKey: apiKey,
    ctx: _0x7aad61,
    finalUrls: _0x11adba,
    finalUrlsBySlot: _0xea6aef,
    inputImages: _0x11adba,
    inputVideos: [],
    inputAudios: []
  };
  const manifestMappedBody = await buildManifestMappedBody(_0x1fe0c1);
  const _0x3c1efd = provider === "runninghub";
  const manifestApiUrl = resolveManifestApiUrl(provider, providerConfig, inputRouteExecutionManifest, _0x1fe0c1);
  const manifestTaskPolling = resolveManifestTaskPolling(provider, providerConfig, inputRouteExecutionManifest, _0x1fe0c1);
  const supportsManifestImageTaskPolling2 = _0x3c1efd || supportsManifestImageTaskPolling(manifestTaskPolling);
  const _0x42cccb = Number(inputRouteExecutionManifest.extensions?.requestTimeoutMs);
  const _0x3eb42c = Number.isFinite(_0x42cccb) && _0x42cccb > 0 ? {
    requestTimeoutMs: Math.trunc(_0x42cccb)
  } : {};
  if (isMultipartFormExecution2) {
    return {
      url: "/api/v2/proxy/upload?apiUrl=" + encodeURIComponent(manifestApiUrl),
      headers: {
        Authorization: "Bearer " + apiKey
      },
      body: buildMultipartFormData(manifestMappedBody),
      responseMapping: inputRouteExecutionManifest.responseMapping,
      errorRules: resolveManifestErrorRules(inputRouteExecutionManifest),
      taskPolling: manifestTaskPolling,
      ..._0x3eb42c,
      adapterTrace: {
        source: "manifest",
        executionId: inputRouteExecutionManifest.id,
        modelId: _0x212535.model
      }
    };
  }
  return {
    url: "/api/v2/proxy/image",
    headers: inputRouteExecutionManifest.headers || {
      "Content-Type": "application/json"
    },
    body: {
      apiUrl: manifestApiUrl,
      apiKey: apiKey,
      ...manifestMappedBody,
      ...buildModelCatalogIdentity(provider, modelManifest),
      [AIC_IMAGE_TASK_PROBE_CONTROL_KEY]: supportsManifestImageTaskPolling2
    },
    responseMapping: inputRouteExecutionManifest.responseMapping,
    errorRules: resolveManifestErrorRules(inputRouteExecutionManifest),
    taskPolling: manifestTaskPolling,
    ..._0x3eb42c,
    adapterTrace: {
      source: "manifest",
      executionId: inputRouteExecutionManifest.id,
      modelId: _0x435fbe.model
    },
    ...(_0x3c1efd ? {
      isAsync: true,
      taskIdPath: executionManifest.responseMapping?.taskIdPath || executionManifest.result?.taskIdPath || "taskId",
      useOpenapiQuery: true,
      pollUrlBuilder: () => buildRunningHubModelApiUrl(_0x212535.providerProfileId, "/openapi/v2/query"),
      resultExtractor: response_1e1946 => {
        if (response_1e1946.status === "COMPLETED" && Array.isArray(response_1e1946.results)) {
          return response_1e1946.results.map(_0x2e4314 => _0x2e4314.url || _0x2e4314.imageUrl || _0x2e4314.videoUrl).filter(Boolean);
        }
        return [];
      }
    } : {})
  };
}
