import { rhImageDepthModelManifest, rhImageDepthExecutionManifest } from "./image/runninghub/runningHubImageDepthManifest.js";
import { rhImageHdModelManifest, rhImageHdExecutionManifest } from "./image/runninghub/runningHubImageHdManifest.js";
import { seedVr2ImageHdModelManifest, seedVr2ImageHdExecutionManifest } from "./image/runninghub/seedVr2ImageHdManifest.js";
import { qwenImageEditExecutionManifest, qwenImageEditModelManifest } from "./image/runninghub/qwenImageEditManifest.js";
import { animeRealExecutionManifest, animeRealModelManifest } from "./image/runninghub/animeRealManifest.js";
import { animeRealV3ExecutionManifest, animeRealV3ModelManifest } from "./image/runninghub/animeRealV3Manifest.js";
import { personReplaceV21ExecutionManifest, personReplaceV21ModelManifest } from "./image/runninghub/personReplaceV21Manifest.js";
import { personReplaceV3ExecutionManifest, personReplaceV3ModelManifest } from "./image/runninghub/personReplaceV3Manifest.js";
import { personFullAngleV4ExecutionManifest, personFullAngleV4ModelManifest } from "./image/runninghub/personFullAngleV4Manifest.js";
import { controlCameraExecutionManifest, controlCameraModelManifest } from "./image/runninghub/controlCameraManifest.js";
import { krea2TextToImageExecutionManifest, krea2TextToImageModelManifest } from "./image/runninghub/krea2TextToImageManifest.js";
import { zImageTextToImageExecutionManifest, zImageTextToImageModelManifest } from "./image/runninghub/zImageTextToImageManifest.js";
import { rhVideoBasicExecutionManifest, rhVideoBasicModelManifest } from "./video/runninghub/runningHubVideoBasicManifest.js";
import { rhVideoLtx23ExecutionManifest, rhVideoLtx23ModelManifest } from "./video/runninghub/runningHubVideoLtx23Manifest.js";
import { rhVideoCommercialDigitalHumanExecutionManifest, rhVideoCommercialDigitalHumanModelManifest } from "./video/runninghub/runningHubVideoCommercialDigitalHumanManifest.js";
import { rhVideoLipSyncExecutionManifest, rhVideoLipSyncModelManifest } from "./video/runninghub/runningHubVideoLipSyncManifest.js";
import { rhVideoV54ExecutionManifest, rhVideoV54ModelManifest } from "./video/runninghub/runningHubVideoV54Manifest.js";
import { rhVideoAnimate2V1ExecutionManifest, rhVideoAnimate2V1ModelManifest } from "./video/runninghub/runningHubVideoAnimate2V1Manifest.js";
import { rhVideoHailuoH3OmniExecutionManifest, rhVideoHailuoH3OmniModelManifest } from "./video/runninghub/runningHubVideoHailuoH3OmniManifest.js";
import { rhVideoHailuoH3AudioDrivenExecutionManifest, rhVideoHailuoH3AudioDrivenModelManifest } from "./video/runninghub/runningHubVideoHailuoH3AudioDrivenManifest.js";
import { rhVideoHailuoH3DualSamplingX2ExecutionManifest, rhVideoHailuoH3DualSamplingX2ModelManifest } from "./video/runninghub/runningHubVideoHailuoH3DualSamplingX2Manifest.js";
import { rhVideoHailuoH3EditV1ExecutionManifest, rhVideoHailuoH3EditV1ModelManifest } from "./video/runninghub/runningHubVideoHailuoH3EditV1Manifest.js";
import { rhVideoBerniniV1ExecutionManifest, rhVideoBerniniV1ModelManifest } from "./video/runninghub/runningHubVideoBerniniV1Manifest.js";
import { rhVideoWan22ExecutionManifest, rhVideoWan22ModelManifest } from "./video/runninghub/runningHubVideoWan22Manifest.js";
import { rhVideoScailV2ExecutionManifest, rhVideoScailV2ModelManifest, rhVideoScail2V1ExecutionManifest, rhVideoScail2V1ModelManifest } from "./video/runninghub/runningHubVideoScail2V1Manifest.js";
import { rhVideoWatermarkRemovalV2ExecutionManifest, rhVideoWatermarkRemovalV2ModelManifest } from "./video/runninghub/runningHubVideoWatermarkRemovalV2Manifest.js";
import { rhVideoMattingExecutionManifest, rhVideoMattingModelManifest } from "./video/runninghub/runningHubVideoMattingManifest.js";
import { rhVideoHdVipExecutionManifest, rhVideoHdVipModelManifest } from "./video/runninghub/runningHubVideoHdVipManifest.js";
import { rhVideoFrameInterpolationExecutionManifest, rhVideoFrameInterpolationModelManifest } from "./video/runninghub/runningHubVideoFrameInterpolationManifest.js";
import { rhVideoDepthExecutionManifest, rhVideoDepthModelManifest } from "./video/runninghub/runningHubVideoDepthManifest.js";
import { rhAudioIndexTts2CloneExecutionManifest, rhAudioIndexTts2CloneModelManifest } from "./audio/runninghub/runningHubAudioIndexTts2CloneManifest.js";
import { rhAudioVoiceConvertExecutionManifest, rhAudioVoiceConvertModelManifest } from "./audio/runninghub/runningHubAudioVoiceConvertManifest.js";
import { rhAudioAdvancedVoiceCloneExecutionManifest, rhAudioAdvancedVoiceCloneModelManifest } from "./audio/runninghub/runningHubAudioAdvancedVoiceCloneManifest.js";
import { rhAudioSeparationExecutionManifest, rhAudioSeparationModelManifest } from "./audio/runninghub/runningHubAudioSeparationManifest.js";
import { vendorImageModelApiExecutionManifests, vendorImageModelApiModelManifests } from "./image/modelApi/index.js";
import { dreaminaImageExecutionManifests, dreaminaImageModelManifests } from "./image/dreamina/dreaminaImageManifest.js";
import { openAiCliImageExecutionManifests, openAiCliImageModelManifests } from "./image/localRuntime/openAiCliImageManifest.js";
import { vendorVideoModelApiExecutionManifests, vendorVideoModelApiModelManifests } from "./video/modelApi/vendorVideoModelApiManifests.js";
import { dreaminaVideoExecutionManifests, dreaminaVideoModelManifests } from "./video/dreamina/dreaminaVideoManifest.js";
import { vendorTextModelApiExecutionManifests, vendorTextModelApiModelManifests } from "./text/modelApi/vendorTextModelApiManifests.js";
import { cliTextExecutionManifests, cliTextModelManifests } from "./text/localRuntime/cliTextModelManifests.js";
import { volcengineAudioModelApiExecutionManifests, volcengineAudioModelApiModelManifests } from "./audio/modelApi/volcengineAudioModelApiManifests.js";
import { runningHubAudioModelApiExecutionManifests, runningHubAudioModelApiModelManifests } from "./audio/modelApi/runningHubAudioModelApiManifests.js";
import { runningHubAudioCatalogModels, runningHubAudioCatalogExecutions } from "./audio/modelApi/runningHubAudioCatalog.js";
import { runningHubLyricsModels, runningHubLyricsExecutions } from "./text/modelApi/runningHubLyricsManifests.js";
const ALLOWED_ADAPTER_TYPES = new Set(["workflow", "modelApi", "localRuntime"]);
const ALLOWED_PROMPT_EMPTY_POLICIES = new Set(["block", "allowWithInput", "allow"]);
const SUPPORTED_UI_CONTROL_TYPES = new Set(["segmented", "select", "slider", "stepper", "toggle", "text", "textarea", "image input", "video input", "audio input"]);
const REQUIRED_MODEL_FIELDS = Object.freeze(["schemaVersion", "modelId", "provider", "kind", "adapterType", "executionId", "displayName", "uiSchema", "inputSlots", "outputType"]);
const REQUIRED_EXECUTION_FIELDS = Object.freeze(["schemaVersion", "id", "provider", "kind", "adapterType", "result"]);
const REQUIRED_WORKFLOW_EXECUTION_FIELDS = Object.freeze(["submitMode", "queryMode", "mapping"]);
const REQUIRED_MODEL_API_EXECUTION_FIELDS = Object.freeze(["endpoint", "method", "model", "bodyMapping", "responseMapping"]);
const REQUIRED_LOCAL_RUNTIME_EXECUTION_FIELDS = Object.freeze(["runtime"]);
const _models = new Map();
const _executions = new Map();
function assertPlainObject(_0x351230, _0x23ec7f) {
  if (!_0x351230 || typeof _0x351230 !== "object" || Array.isArray(_0x351230)) {
    throw new TypeError("[manifest] " + _0x23ec7f + " must be an object");
  }
}
function isPlainObject(_0x258e28) {
  if (!_0x258e28 || typeof _0x258e28 !== "object" || Array.isArray(_0x258e28)) {
    return false;
  }
  const prototypeOf = Object.getPrototypeOf(_0x258e28);
  return prototypeOf === Object.prototype || prototypeOf === null;
}
function assertPlainData(_0x437c6a, _0x5a863e, _0x5da454 = new WeakSet()) {
  if (_0x437c6a === null) {
    return;
  }
  const _0x1ed8fd = typeof _0x437c6a;
  if (_0x1ed8fd === "string" || _0x1ed8fd === "number" || _0x1ed8fd === "boolean") {
    return;
  }
  if (_0x1ed8fd === "function" || _0x1ed8fd === "symbol" || _0x1ed8fd === "undefined" || _0x1ed8fd === "bigint") {
    throw new TypeError("[manifest] " + _0x5a863e + " must be plain data");
  }
  if (_0x5da454.has(_0x437c6a)) {
    throw new TypeError("[manifest] " + _0x5a863e + " cannot contain circular references");
  }
  _0x5da454.add(_0x437c6a);
  if (Array.isArray(_0x437c6a)) {
    _0x437c6a.forEach((_0x1b253f, _0x2e5cd0) => {
      assertPlainData(_0x1b253f, _0x5a863e + "[" + _0x2e5cd0 + "]", _0x5da454);
    });
    return;
  }
  if (!isPlainObject(_0x437c6a)) {
    throw new TypeError("[manifest] " + _0x5a863e + " must be plain data");
  }
  Object.entries(_0x437c6a).forEach(([_0x3334df, _0x47c996]) => {
    assertPlainData(_0x47c996, _0x5a863e + "." + _0x3334df, _0x5da454);
  });
}
function assertRequiredFields(_0x33d28c, _0x4a973b, _0x17f510) {
  const _0x1ce3eb = _0x4a973b.filter(_0x18a328 => _0x33d28c[_0x18a328] === undefined || _0x33d28c[_0x18a328] === null || _0x33d28c[_0x18a328] === "");
  if (_0x1ce3eb.length > 0) {
    throw new Error("[manifest] " + _0x17f510 + " missing required fields: " + _0x1ce3eb.join(", "));
  }
}
function normalizeRegistryKey(_0x59531a) {
  return String(_0x59531a || "").trim();
}
function getUiSchemaOptionValue(_0x6193dc) {
  return String(_0x6193dc?.value ?? _0x6193dc);
}
function normalizeUiSchemaCompareValue(_0xd79d33) {
  return String(_0xd79d33 ?? "").trim().toLowerCase();
}
function isAdaptiveUiSchemaValue(_0x2ec7ca) {
  const _0x58a8eb = String(_0x2ec7ca || "").trim();
  const _0x1b238f = _0x58a8eb.toLowerCase();
  return _0x1b238f === "auto" || _0x1b238f === "adaptive" || _0x1b238f === "default" || _0x58a8eb === "自适应" || _0x58a8eb === "默认";
}
function isAspectRatioUiSchemaField(_0x87572a) {
  const _0x159c5b = normalizeRegistryKey(_0x87572a?.id).toLowerCase();
  const _0x1d0bb5 = normalizeRegistryKey(_0x87572a?.displayRole).toLowerCase();
  const _0x46a9a2 = normalizeRegistryKey(_0x87572a?.variant).toLowerCase();
  return _0x159c5b === "aspectratio" || _0x1d0bb5 === "aspectratio" || _0x46a9a2 === "ratiopill";
}
function getUiSchemaDisableWhen(_0x425f49) {
  if (!_0x425f49 || typeof _0x425f49 !== "object" || Array.isArray(_0x425f49)) {
    return null;
  }
  const disableWhen = _0x425f49.disableWhen || _0x425f49.disabledWhen;
  if (disableWhen && (Array.isArray(disableWhen) || typeof disableWhen === "object" && !Array.isArray(disableWhen))) {
    return disableWhen;
  } else {
    return null;
  }
}
function uiSchemaDisableWhenMatches(_0x2a6b73, _0x4c7788 = {}) {
  if (Array.isArray(_0x2a6b73)) {
    return _0x2a6b73.some(_0xe73351 => uiSchemaDisableWhenMatches(_0xe73351, _0x4c7788));
  }
  if (!_0x2a6b73 || typeof _0x2a6b73 !== "object") {
    return false;
  }
  if (Array.isArray(_0x2a6b73.any)) {
    return _0x2a6b73.any.some(_0x2cd1e5 => uiSchemaDisableWhenMatches(_0x2cd1e5, _0x4c7788));
  }
  if (Array.isArray(_0x2a6b73.all)) {
    return _0x2a6b73.all.every(_0x2c3665 => uiSchemaDisableWhenMatches(_0x2c3665, _0x4c7788));
  }
  const registryKey = normalizeRegistryKey(_0x2a6b73?.field || _0x2a6b73?.param);
  if (!registryKey) {
    return false;
  }
  const _0x5a20dc = _0x2a6b73.values !== undefined ? _0x2a6b73.values : _0x2a6b73.value;
  const _0x7a0dc = Array.isArray(_0x5a20dc) ? _0x5a20dc : [_0x5a20dc];
  const _0x1981e0 = _0x7a0dc.map(normalizeUiSchemaCompareValue);
  const uiSchemaCompareValue = normalizeUiSchemaCompareValue(_0x4c7788?.[registryKey]);
  const _0x43cf11 = _0x1981e0.includes(uiSchemaCompareValue);
  if (_0x2a6b73.not) {
    return !_0x43cf11;
  } else {
    return _0x43cf11;
  }
}
function isUiSchemaOptionDisabled(_0xc279eb, _0x58ffc5, _0xb90a51 = {}) {
  if (_0xc279eb?.disabled === true || _0xc279eb?.readOnly === true) {
    return true;
  }
  if (!_0x58ffc5 || typeof _0x58ffc5 !== "object" || Array.isArray(_0x58ffc5)) {
    return false;
  }
  if (_0x58ffc5.disabled === true) {
    return true;
  }
  const uiSchemaDisableWhen = getUiSchemaDisableWhen(_0x58ffc5);
  if (uiSchemaDisableWhen) {
    return uiSchemaDisableWhenMatches(uiSchemaDisableWhen, _0xb90a51);
  } else {
    return false;
  }
}
function getUiSchemaFieldOptions(_0x2d41e9) {
  const _0x52d986 = Array.isArray(_0x2d41e9?.options) ? _0x2d41e9.options : [];
  const _0x2100b0 = Array.isArray(_0x2d41e9?.developerOptions) ? _0x2d41e9.developerOptions : [];
  return [..._0x52d986, ..._0x2100b0];
}
function findUiSchemaOptionByValue(_0x51a16c, _0x276915) {
  const uiSchemaFieldOptions = getUiSchemaFieldOptions(_0x51a16c);
  const _0x1c1b35 = String(_0x276915 ?? "").trim();
  const _0x54b702 = _0x1c1b35.toLowerCase();
  return uiSchemaFieldOptions.find(_0x393d27 => getUiSchemaOptionValue(_0x393d27) === _0x1c1b35) || uiSchemaFieldOptions.find(_0x3c7e79 => getUiSchemaOptionValue(_0x3c7e79).trim().toLowerCase() === _0x54b702) || null;
}
function findAdaptiveUiSchemaOption(_0x42d12) {
  const uiSchemaFieldOptions = getUiSchemaFieldOptions(_0x42d12);
  return uiSchemaFieldOptions.find(_0x164d7f => {
    const uiSchemaOptionValue = getUiSchemaOptionValue(_0x164d7f);
    const _0xb4cc25 = String(_0x164d7f?.label ?? uiSchemaOptionValue).trim();
    return isAdaptiveUiSchemaValue(uiSchemaOptionValue) || isAdaptiveUiSchemaValue(_0xb4cc25);
  }) || null;
}
function findEnabledUiSchemaOption(_0x1b3bf3, _0x3ace77, _0x2c8a3a = {}) {
  const uiSchemaOptionByValue = findUiSchemaOptionByValue(_0x1b3bf3, _0x3ace77);
  if (uiSchemaOptionByValue && !isUiSchemaOptionDisabled(_0x1b3bf3, uiSchemaOptionByValue, _0x2c8a3a)) {
    return uiSchemaOptionByValue;
  } else {
    return null;
  }
}
function findFirstEnabledUiSchemaOption(_0x5053f8, _0x1802e2 = {}) {
  const uiSchemaFieldOptions = getUiSchemaFieldOptions(_0x5053f8);
  return uiSchemaFieldOptions.find(_0x72da9c => _0x72da9c?.hidden !== true && !isUiSchemaOptionDisabled(_0x5053f8, _0x72da9c, _0x1802e2)) || null;
}
function getUiSchemaDefaultValueAliases(_0x2a0141) {
  return (Array.isArray(_0x2a0141?.defaultValueAliases) ? _0x2a0141.defaultValueAliases : []).map(_0x2c8e2f => String(_0x2c8e2f ?? "").trim().toLowerCase()).filter(Boolean);
}
export function normalizeUiSchemaFieldValue(_0x252934, _0x268a6d, {
  params = {}
} = {}) {
  const _0x26eb1b = String(_0x252934?.type || "").trim().toLowerCase();
  if (_0x268a6d === undefined || _0x268a6d === null) {
    return _0x252934?.defaultValue ?? "";
  }
  if (String(_0x268a6d).trim() === "") {
    if (_0x252934?.allowEmpty === true && (_0x26eb1b === "text" || _0x26eb1b === "textarea")) {
      return "";
    } else {
      return _0x252934?.defaultValue ?? "";
    }
  }
  const _0x1b634b = String(_0x268a6d).trim().toLowerCase();
  if (getUiSchemaDefaultValueAliases(_0x252934).includes(_0x1b634b)) {
    return _0x252934?.defaultValue ?? "";
  }
  if (_0x26eb1b === "toggle") {
    if (_0x268a6d === true || _0x268a6d === false) {
      return _0x268a6d;
    }
    if (["true", "1", "yes", "on"].includes(_0x1b634b)) {
      return true;
    }
    if (["false", "0", "no", "off"].includes(_0x1b634b)) {
      return false;
    }
    return _0x252934?.defaultValue === true;
  }
  if (_0x26eb1b === "slider" && Array.isArray(_0x252934?.options) && _0x252934.options.length) {
    const enabledUiSchemaOption = findEnabledUiSchemaOption(_0x252934, _0x268a6d, params);
    if (enabledUiSchemaOption) {
      return enabledUiSchemaOption.value ?? enabledUiSchemaOption;
    }
    const enabledUiSchemaOption2 = findEnabledUiSchemaOption(_0x252934, _0x252934?.defaultValue, params);
    if (enabledUiSchemaOption2) {
      return enabledUiSchemaOption2.value ?? enabledUiSchemaOption2;
    }
    const firstEnabledUiSchemaOption = findFirstEnabledUiSchemaOption(_0x252934, params);
    if (firstEnabledUiSchemaOption) {
      return firstEnabledUiSchemaOption.value ?? firstEnabledUiSchemaOption;
    }
    return _0x252934?.defaultValue ?? "";
  }
  if (_0x26eb1b !== "segmented" && _0x26eb1b !== "select") {
    return _0x268a6d;
  }
  const enabledUiSchemaOption = findEnabledUiSchemaOption(_0x252934, _0x268a6d, params);
  if (enabledUiSchemaOption) {
    return enabledUiSchemaOption.value ?? enabledUiSchemaOption;
  }
  if (isAdaptiveUiSchemaValue(_0x268a6d)) {
    const adaptiveUiSchemaOption = findAdaptiveUiSchemaOption(_0x252934);
    if (adaptiveUiSchemaOption && !isUiSchemaOptionDisabled(_0x252934, adaptiveUiSchemaOption, params)) {
      return adaptiveUiSchemaOption.value ?? adaptiveUiSchemaOption;
    }
    if (isAspectRatioUiSchemaField(_0x252934)) {
      return "自适应";
    }
  }
  const enabledUiSchemaOption2 = findEnabledUiSchemaOption(_0x252934, _0x252934?.defaultValue, params);
  if (enabledUiSchemaOption2) {
    return enabledUiSchemaOption2.value ?? enabledUiSchemaOption2;
  }
  const firstEnabledUiSchemaOption = findFirstEnabledUiSchemaOption(_0x252934, params);
  if (firstEnabledUiSchemaOption) {
    return firstEnabledUiSchemaOption.value ?? firstEnabledUiSchemaOption;
  }
  return _0x252934?.defaultValue ?? "";
}
export function sanitizeModelUiSchemaParams(_0x305134, _0x2b3901 = {}, {
  includeDefaults = true
} = {}) {
  const modelManifest = getModelManifest(_0x305134);
  const _0x182db9 = Array.isArray(modelManifest?.uiSchema?.fields) ? modelManifest.uiSchema.fields : [];
  const _0x2abef8 = _0x2b3901 && typeof _0x2b3901 === "object" && !Array.isArray(_0x2b3901) ? _0x2b3901 : {};
  const _0x422c0a = {};
  return _0x182db9.reduce((_0x2d437f, _0x31aa4b) => {
    const registryKey = normalizeRegistryKey(_0x31aa4b?.id);
    if (!registryKey) {
      return _0x2d437f;
    }
    const _0x5479f6 = {
      ..._0x2abef8,
      ..._0x422c0a,
      ..._0x2d437f
    };
    if (Object.prototype.hasOwnProperty.call(_0x2abef8, registryKey)) {
      _0x2d437f[registryKey] = normalizeUiSchemaFieldValue(_0x31aa4b, _0x2abef8[registryKey], {
        params: _0x5479f6
      });
      _0x422c0a[registryKey] = _0x2d437f[registryKey];
    } else if (includeDefaults) {
      _0x2d437f[registryKey] = normalizeUiSchemaFieldValue(_0x31aa4b, _0x31aa4b?.defaultValue, {
        params: _0x5479f6
      });
      _0x422c0a[registryKey] = _0x2d437f[registryKey];
    } else {
      _0x422c0a[registryKey] = normalizeUiSchemaFieldValue(_0x31aa4b, _0x31aa4b?.defaultValue, {
        params: _0x5479f6
      });
    }
    return _0x2d437f;
  }, {});
}
function getManifestRegistryKeys(_0x4098cf, _0x3e1904, _0x462911) {
  const registryKey = normalizeRegistryKey(_0x4098cf[_0x3e1904]);
  if (!registryKey) {
    throw new Error("[manifest] " + _0x462911 + " has empty " + _0x3e1904);
  }
  const _0x5a26b4 = [registryKey];
  if (_0x4098cf.aliases !== undefined) {
    if (!Array.isArray(_0x4098cf.aliases)) {
      throw new Error("[manifest] " + _0x462911 + " aliases must be an array");
    }
    _0x4098cf.aliases.forEach(_0x42f0a1 => {
      const registryKey2 = normalizeRegistryKey(_0x42f0a1);
      if (registryKey2) {
        _0x5a26b4.push(registryKey2);
      }
    });
  }
  return _0x5a26b4;
}
function assertRegistryKeysAvailable(_0x370e22, _0x427d2e, _0x3c4ad5, _0x1695f5) {
  const set = new Set();
  _0x370e22.forEach((_0x1ca4c0, _0x1ab3a9) => {
    const manifestRegistryKeys = getManifestRegistryKeys(_0x1ca4c0, _0x3c4ad5, _0x1695f5 + "[" + _0x1ab3a9 + "]");
    manifestRegistryKeys.forEach(_0x17cd02 => {
      if (_0x427d2e.has(_0x17cd02)) {
        throw new Error("[manifest] " + _0x1695f5 + " duplicate key: " + _0x17cd02);
      }
      if (set.has(_0x17cd02)) {
        throw new Error("[manifest] " + _0x1695f5 + " duplicate key in bundle: " + _0x17cd02);
      }
      set.add(_0x17cd02);
    });
  });
  return set;
}
function buildManifestKeyMap(_0x1e8b74, _0x1c8d7c, _0x17d670) {
  const map = new Map();
  _0x1e8b74.forEach((_0x122876, _0x2897dc) => {
    getManifestRegistryKeys(_0x122876, _0x1c8d7c, _0x17d670 + "[" + _0x2897dc + "]").forEach(_0x3bd84e => {
      map.set(_0x3bd84e, _0x122876);
    });
  });
  return map;
}
function assertModelExecutionContract(_0x46c775, _0x3a739f) {
  ["adapterType", "kind", "provider"].forEach(_0x422aa4 => {
    const registryKey = normalizeRegistryKey(_0x46c775[_0x422aa4]);
    const registryKey2 = normalizeRegistryKey(_0x3a739f[_0x422aa4]);
    if (registryKey !== registryKey2) {
      throw new Error("[manifest] model manifest " + _0x46c775.modelId + " " + _0x422aa4 + " (" + _0x46c775[_0x422aa4] + ") does not match execution manifest " + _0x3a739f.id + " " + _0x422aa4 + " (" + _0x3a739f[_0x422aa4] + ")");
    }
  });
}
function assertBundleModelExecutionLinks(_0x5b69af, _0x380472) {
  _0x5b69af.forEach(_0x4eee55 => {
    const registryKey = normalizeRegistryKey(_0x4eee55.executionId);
    const _0x13b7fb = _executions.get(registryKey) || _0x380472.get(registryKey);
    if (!_0x13b7fb) {
      throw new Error("[manifest] model manifest " + _0x4eee55.modelId + " references unknown executionId: " + _0x4eee55.executionId);
    }
    assertModelExecutionContract(_0x4eee55, _0x13b7fb);
  });
}
function assertAdapterType(_0x24f754, _0x3af2d1) {
  if (!ALLOWED_ADAPTER_TYPES.has(String(_0x24f754 || ""))) {
    throw new Error("[manifest] " + _0x3af2d1 + " has unsupported adapterType: " + _0x24f754);
  }
}
function assertExecutionTarget(_0x71d1e8) {
  if (_0x71d1e8.adapterType !== "workflow") {
    return;
  }
  if (!_0x71d1e8.workflowId && !_0x71d1e8.appId) {
    throw new Error("[manifest] workflow execution missing workflowId/appId");
  }
}
function assertUiSchema(_0x1fb756) {
  const uiSchema = _0x1fb756.uiSchema;
  assertPlainObject(uiSchema, "model manifest uiSchema");
  if (!Array.isArray(uiSchema.fields)) {
    throw new Error("[manifest] model manifest uiSchema.fields must be an array");
  }
  uiSchema.fields.forEach((_0x19727e, _0x54b714) => {
    assertPlainObject(_0x19727e, "model manifest uiSchema.fields[" + _0x54b714 + "]");
    assertRequiredFields(_0x19727e, ["id", "type"], "model manifest uiSchema.fields[" + _0x54b714 + "]");
    const _0x4779c7 = String(_0x19727e.type || "").trim().toLowerCase();
    if (_0x4779c7 === "text" || _0x4779c7 === "textarea") {
      if (_0x19727e.defaultValue === undefined || _0x19727e.defaultValue === null) {
        throw new Error("[manifest] model manifest uiSchema.fields[" + _0x54b714 + "] missing required fields: defaultValue");
      }
    } else {
      assertRequiredFields(_0x19727e, ["defaultValue"], "model manifest uiSchema.fields[" + _0x54b714 + "]");
    }
    if (!SUPPORTED_UI_CONTROL_TYPES.has(_0x4779c7)) {
      throw new Error("[manifest] unsupported uiSchema control type: " + _0x19727e.type);
    }
    if ((_0x4779c7 === "segmented" || _0x4779c7 === "select") && (!Array.isArray(_0x19727e.options) || _0x19727e.options.length === 0)) {
      throw new Error("[manifest] uiSchema field " + _0x19727e.id + " requires non-empty options");
    }
  });
  uiSchema.fields.forEach((_0x3a7f9c, _0x58ad84) => {
    if (normalizeRegistryKey(_0x3a7f9c?.variant).toLowerCase() !== "randomseedrow") {
      return;
    }
    const _0x30e351 = "uiSchema randomSeedRow field " + (_0x3a7f9c.id || _0x58ad84);
    if (String(_0x3a7f9c?.type || "").trim().toLowerCase() !== "stepper") {
      throw new Error("[manifest] " + _0x30e351 + " must use the stepper control");
    }
    const registryKey = normalizeRegistryKey(_0x3a7f9c?.randomSeedModeField);
    if (!registryKey) {
      throw new Error("[manifest] " + _0x30e351 + " requires randomSeedModeField");
    }
    if (_0x3a7f9c?.randomizeOnSubmit !== true) {
      throw new Error("[manifest] " + _0x30e351 + " requires randomizeOnSubmit");
    }
    if (normalizeRegistryKey(_0x3a7f9c?.randomSeedDefaultMode).toLowerCase() !== "random") {
      throw new Error("[manifest] " + _0x30e351 + " must default to random mode");
    }
    const _0x9692ba = uiSchema.fields.find(_0x3ee74a => normalizeRegistryKey(_0x3ee74a?.id) === registryKey);
    if (!_0x9692ba) {
      throw new Error("[manifest] " + _0x30e351 + " references missing mode field " + registryKey);
    }
    const set = new Set((Array.isArray(_0x9692ba.options) ? _0x9692ba.options : []).map(_0x58b70d => normalizeRegistryKey(_0x58b70d?.value ?? _0x58b70d).toLowerCase()));
    if (String(_0x9692ba.type || "").trim().toLowerCase() !== "segmented" || !set.has("random") || !set.has("fixed")) {
      throw new Error("[manifest] " + _0x30e351 + " mode field must provide random/fixed segmented options");
    }
  });
}
function assertPromptConfig(payload) {
  if (payload.prompt === undefined || payload.prompt === null) {
    return;
  }
  assertPlainObject(payload.prompt, "model manifest prompt");
  if (payload.prompt.emptyPolicy !== undefined && payload.prompt.emptyPolicy !== null && !ALLOWED_PROMPT_EMPTY_POLICIES.has(String(payload.prompt.emptyPolicy || ""))) {
    throw new Error("[manifest] model manifest " + payload.modelId + " prompt.emptyPolicy must be one of: " + Array.from(ALLOWED_PROMPT_EMPTY_POLICIES).join(", "));
  }
  if (payload.prompt.minLength !== undefined && payload.prompt.minLength !== null) {
    const _0x3ad0d6 = Number(payload.prompt.minLength);
    if (!Number.isInteger(_0x3ad0d6) || _0x3ad0d6 < 0) {
      throw new Error("[manifest] model manifest " + payload.modelId + " prompt.minLength must be a non-negative integer");
    }
  }
}
function assertInputPolicyCondition(_0x3dc983, _0x2998b7) {
  if (Array.isArray(_0x3dc983)) {
    if (_0x3dc983.length === 0) {
      throw new Error("[manifest] " + _0x2998b7 + " must not be empty");
    }
    _0x3dc983.forEach((_0x21100a, _0x781f2b) => assertInputPolicyCondition(_0x21100a, _0x2998b7 + "[" + _0x781f2b + "]"));
    return;
  }
  assertPlainObject(_0x3dc983, _0x2998b7);
  if (Array.isArray(_0x3dc983.any) || Array.isArray(_0x3dc983.all)) {
    const _0x36cdab = Array.isArray(_0x3dc983.any) ? "any" : "all";
    assertInputPolicyCondition(_0x3dc983[_0x36cdab], _0x2998b7 + "." + _0x36cdab);
    return;
  }
  if (!normalizeRegistryKey(_0x3dc983.field ?? _0x3dc983.param)) {
    throw new Error("[manifest] " + _0x2998b7 + " must declare field or param");
  }
  if (_0x3dc983.value === undefined && _0x3dc983.values === undefined) {
    throw new Error("[manifest] " + _0x2998b7 + " must declare value or values");
  }
}
function assertInputPolicyExtensions(_0x4bae7c) {
  const inputSlots = _0x4bae7c.inputSlots;
  if (inputSlots.preserveHiddenInputsByKind !== undefined && typeof inputSlots.preserveHiddenInputsByKind !== "boolean") {
    throw new Error("[manifest] model manifest inputSlots.preserveHiddenInputsByKind must be a boolean");
  }
  const preserveHiddenInputsByKindFields = inputSlots.preserveHiddenInputsByKindFields;
  if (preserveHiddenInputsByKindFields !== undefined && (!Array.isArray(preserveHiddenInputsByKindFields) || preserveHiddenInputsByKindFields.length === 0 || preserveHiddenInputsByKindFields.some(_0x54ca27 => !String(_0x54ca27 || "").trim()))) {
    throw new Error("[manifest] model manifest inputSlots.preserveHiddenInputsByKindFields must be a non-empty string array");
  }
  if (Array.isArray(preserveHiddenInputsByKindFields) && inputSlots.preserveHiddenInputsByKind !== true) {
    throw new Error("[manifest] model manifest inputSlots.preserveHiddenInputsByKindFields requires preserveHiddenInputsByKind");
  }
  const policyVariants = inputSlots.policyVariants || [];
  if (policyVariants && !Array.isArray(policyVariants)) {
    throw new Error("[manifest] model manifest inputSlots.policyVariants must be an array");
  }
  (policyVariants || []).forEach((_0x2151bd, _0x4f8192) => {
    const _0x228efd = "model manifest inputSlots.policyVariants[" + _0x4f8192 + "]";
    assertPlainObject(_0x2151bd, _0x228efd);
    assertInputPolicyCondition(_0x2151bd.when, _0x228efd + ".when");
    if (_0x2151bd.allowedKinds !== undefined && !Array.isArray(_0x2151bd.allowedKinds)) {
      throw new Error("[manifest] " + _0x228efd + ".allowedKinds must be an array");
    }
    if (_0x2151bd.maxByKind !== undefined && !isPlainObject(_0x2151bd.maxByKind)) {
      throw new Error("[manifest] " + _0x228efd + ".maxByKind must be an object");
    }
    Object.entries(_0x2151bd.maxByKind || {}).forEach(([_0x1c04be, _0x64d0be]) => {
      const _0x4ea331 = Number(_0x64d0be);
      if (!Number.isFinite(_0x4ea331) || _0x4ea331 < 0) {
        throw new Error("[manifest] " + _0x228efd + ".maxByKind." + _0x1c04be + " must be a non-negative number");
      }
    });
  });
  const mediaConstraintsByKind = inputSlots.mediaConstraintsByKind || {};
  if (mediaConstraintsByKind && !isPlainObject(mediaConstraintsByKind)) {
    throw new Error("[manifest] model manifest inputSlots.mediaConstraintsByKind must be an object");
  }
  Object.entries(mediaConstraintsByKind || {}).forEach(([_0x52b114, _0x22e9bf]) => {
    const _0x11dabd = "model manifest inputSlots.mediaConstraintsByKind." + _0x52b114;
    assertPlainObject(_0x22e9bf, _0x11dabd);
    ["minDurationSeconds", "maxDurationSeconds", "maxBytes"].forEach(_0x554491 => {
      if (_0x22e9bf[_0x554491] === undefined) {
        return;
      }
      const _0x2cfb27 = Number(_0x22e9bf[_0x554491]);
      if (!Number.isFinite(_0x2cfb27) || _0x2cfb27 <= 0) {
        throw new Error("[manifest] " + _0x11dabd + "." + _0x554491 + " must be positive");
      }
    });
    if (_0x22e9bf.minDurationSeconds !== undefined && _0x22e9bf.maxDurationSeconds !== undefined && Number(_0x22e9bf.minDurationSeconds) > Number(_0x22e9bf.maxDurationSeconds)) {
      throw new Error("[manifest] " + _0x11dabd + ".minDurationSeconds cannot exceed maxDurationSeconds");
    }
    if (_0x22e9bf.allowedExtensions !== undefined && (!Array.isArray(_0x22e9bf.allowedExtensions) || _0x22e9bf.allowedExtensions.some(_0x36fd6 => !String(_0x36fd6 || "").trim()))) {
      throw new Error("[manifest] " + _0x11dabd + ".allowedExtensions must be an array of non-empty strings");
    }
  });
}
function assertInputSlots(_0x34cfba) {
  const inputSlots = _0x34cfba.inputSlots;
  assertPlainObject(inputSlots, "model manifest inputSlots");
  assertInputPolicyExtensions(_0x34cfba);
  const _0x576ffa = inputSlots.fixedSlots === undefined || inputSlots.fixedSlots === null ? [] : inputSlots.fixedSlots;
  if (!Array.isArray(_0x576ffa)) {
    throw new Error("[manifest] model manifest inputSlots.fixedSlots must be an array");
  }
  const map = new Map();
  const map2 = new Map();
  const set = new Set();
  _0x576ffa.forEach((_0x372d42, _0x9b35aa) => {
    assertPlainObject(_0x372d42, "model manifest inputSlots.fixedSlots[" + _0x9b35aa + "]");
    assertRequiredFields(_0x372d42, ["id", "kind"], "model manifest inputSlots.fixedSlots[" + _0x9b35aa + "]");
    const registryKey = normalizeRegistryKey(_0x372d42.kind);
    const _0x38bc4d = String(_0x372d42.id || "").trim();
    if (_0x38bc4d) {
      set.add(_0x38bc4d);
    }
    map.set(registryKey, (map.get(registryKey) || 0) + 1);
    if (_0x372d42.required !== undefined && _0x372d42.required !== null && typeof _0x372d42.required !== "boolean") {
      throw new Error("[manifest] fixed slot " + _0x372d42.id + " required must be a boolean");
    }
    if (_0x372d42.required === true) {
      map2.set(registryKey, (map2.get(registryKey) || 0) + 1);
    }
  });
  const minByKind = inputSlots.minByKind || {};
  if (minByKind && !isPlainObject(minByKind)) {
    throw new Error("[manifest] model manifest inputSlots.minByKind must be an object");
  }
  Object.entries(minByKind || {}).forEach(([_0x32a6e9, _0x180ccf]) => {
    const _0x3381bc = Number(_0x180ccf);
    if (!Number.isFinite(_0x3381bc) || _0x3381bc < 0) {
      throw new Error("[manifest] model manifest inputSlots.minByKind." + _0x32a6e9 + " must be a non-negative number");
    }
    const registryKey = normalizeRegistryKey(_0x32a6e9);
    const _0x30c0f9 = map.get(registryKey) || 0;
    if (_0x30c0f9 === 0 || _0x3381bc <= 0) {
      return;
    }
    const _0x3c79f2 = map2.get(registryKey) || 0;
    if (_0x3c79f2 < _0x3381bc) {
      throw new Error("[manifest] model manifest " + _0x34cfba.modelId + " inputSlots." + registryKey + " requires " + _0x3381bc + " input(s), but only " + _0x3c79f2 + " fixed slot(s) are marked required");
    }
  });
  const maxTotalDurationSecondsByKind = inputSlots.maxTotalDurationSecondsByKind || {};
  if (maxTotalDurationSecondsByKind && !isPlainObject(maxTotalDurationSecondsByKind)) {
    throw new Error("[manifest] model manifest inputSlots.maxTotalDurationSecondsByKind must be an object");
  }
  Object.entries(maxTotalDurationSecondsByKind).forEach(([_0x6b4548, _0x4833b0]) => {
    const registryKey = normalizeRegistryKey(_0x6b4548);
    const _0x3e2a63 = Number(_0x4833b0);
    if (registryKey !== "video" && registryKey !== "audio" || !Number.isFinite(_0x3e2a63) || _0x3e2a63 <= 0) {
      throw new Error("[manifest] model manifest inputSlots.maxTotalDurationSecondsByKind." + _0x6b4548 + " must be a positive number for video or audio");
    }
    if (!inputSlots.allowedKinds?.includes(registryKey)) {
      throw new Error("[manifest] model manifest inputSlots.maxTotalDurationSecondsByKind." + _0x6b4548 + " requires " + registryKey + " in allowedKinds");
    }
  });
  const exclusiveGroups = inputSlots.exclusiveGroups || [];
  if (exclusiveGroups && !Array.isArray(exclusiveGroups)) {
    throw new Error("[manifest] model manifest inputSlots.exclusiveGroups must be an array");
  }
  (exclusiveGroups || []).forEach((_0x4e8d1c, _0x4ef290) => {
    assertPlainObject(_0x4e8d1c, "model manifest inputSlots.exclusiveGroups[" + _0x4ef290 + "]");
    if (!Array.isArray(_0x4e8d1c.slots) || _0x4e8d1c.slots.length < 2) {
      throw new Error("[manifest] model manifest inputSlots.exclusiveGroups[" + _0x4ef290 + "].slots must contain at least two slots");
    }
    _0x4e8d1c.slots.forEach(_0x1193f2 => {
      const _0xd6f88d = String(_0x1193f2 || "").trim();
      if (!set.has(_0xd6f88d)) {
        throw new Error("[manifest] model manifest inputSlots.exclusiveGroups[" + _0x4ef290 + "] references unknown fixed slot: " + _0xd6f88d);
      }
    });
    ["min", "max"].forEach(_0x29bdd7 => {
      if (_0x4e8d1c[_0x29bdd7] === undefined || _0x4e8d1c[_0x29bdd7] === null) {
        return;
      }
      const _0x1e2455 = Number(_0x4e8d1c[_0x29bdd7]);
      if (!Number.isFinite(_0x1e2455) || _0x1e2455 < 0) {
        throw new Error("[manifest] model manifest inputSlots.exclusiveGroups[" + _0x4ef290 + "]." + _0x29bdd7 + " must be a non-negative number");
      }
    });
  });
}
export function validateModelManifest(_0x27e6dc) {
  assertPlainObject(_0x27e6dc, "model manifest");
  assertRequiredFields(_0x27e6dc, REQUIRED_MODEL_FIELDS, "model manifest");
  assertAdapterType(_0x27e6dc.adapterType, "model manifest");
  assertUiSchema(_0x27e6dc);
  assertPromptConfig(_0x27e6dc);
  assertInputSlots(_0x27e6dc);
  return true;
}
export function validateExecutionManifest(_0x3a02d0) {
  assertPlainObject(_0x3a02d0, "execution manifest");
  assertRequiredFields(_0x3a02d0, REQUIRED_EXECUTION_FIELDS, "execution manifest");
  assertAdapterType(_0x3a02d0.adapterType, "execution manifest");
  if (_0x3a02d0.adapterType === "workflow") {
    assertRequiredFields(_0x3a02d0, REQUIRED_WORKFLOW_EXECUTION_FIELDS, "workflow execution manifest");
  }
  if (_0x3a02d0.adapterType === "modelApi") {
    assertRequiredFields(_0x3a02d0, REQUIRED_MODEL_API_EXECUTION_FIELDS, "modelApi execution manifest");
  }
  if (_0x3a02d0.adapterType === "localRuntime") {
    assertRequiredFields(_0x3a02d0, REQUIRED_LOCAL_RUNTIME_EXECUTION_FIELDS, "localRuntime execution manifest");
  }
  assertExecutionTarget(_0x3a02d0);
  return true;
}
function addModelManifestToRegistry(_0x26248c) {
  const _0x3e0848 = String(_0x26248c.modelId || "").trim();
  _models.set(_0x3e0848, _0x26248c);
  if (Array.isArray(_0x26248c.aliases)) {
    _0x26248c.aliases.forEach(_0x31b401 => {
      const _0x5865bf = String(_0x31b401 || "").trim();
      if (_0x5865bf) {
        _models.set(_0x5865bf, _0x26248c);
      }
    });
  }
}
function addExecutionManifestToRegistry(_0x14e259) {
  _executions.set(String(_0x14e259.id), _0x14e259);
  if (Array.isArray(_0x14e259.aliases)) {
    _0x14e259.aliases.forEach(_0xbb6536 => {
      const _0x5ca5de = String(_0xbb6536 || "").trim();
      if (_0x5ca5de) {
        _executions.set(_0x5ca5de, _0x14e259);
      }
    });
  }
}
function registerModelManifest(_0x4d0001) {
  validateModelManifest(_0x4d0001);
  const executionManifest = getExecutionManifest(_0x4d0001.executionId);
  if (executionManifest) {
    assertModelExecutionContract(_0x4d0001, executionManifest);
  }
  addModelManifestToRegistry(_0x4d0001);
}
function registerExecutionManifest(_0x172314) {
  validateExecutionManifest(_0x172314);
  addExecutionManifestToRegistry(_0x172314);
}
function assertManifestBundle(_0x463846) {
  assertPlainObject(_0x463846, "manifest bundle");
  assertPlainData(_0x463846, "manifest bundle");
  assertRequiredFields(_0x463846, ["sourceId"], "manifest bundle");
  if (!normalizeRegistryKey(_0x463846.sourceId)) {
    throw new Error("[manifest] manifest bundle sourceId must be non-empty");
  }
  if (!Array.isArray(_0x463846.models)) {
    throw new TypeError("[manifest] manifest bundle.models must be an array");
  }
  if (!Array.isArray(_0x463846.executions)) {
    throw new TypeError("[manifest] manifest bundle.executions must be an array");
  }
  const executions = _0x463846.executions;
  const models = _0x463846.models;
  executions.forEach(validateExecutionManifest);
  models.forEach(validateModelManifest);
  assertRegistryKeysAvailable(executions, _executions, "id", "execution manifest");
  const manifestKeyMap = buildManifestKeyMap(executions, "id", "execution manifest");
  assertRegistryKeysAvailable(models, _models, "modelId", "model manifest");
  assertBundleModelExecutionLinks(models, manifestKeyMap);
  return {
    executions: executions,
    models: models
  };
}
export function validateManifestBundle(_0x12a480) {
  assertManifestBundle(_0x12a480);
  return true;
}
export function registerManifestBundle(_0x4430d0) {
  const {
    executions: executions,
    models: models
  } = assertManifestBundle(_0x4430d0);
  executions.forEach(addExecutionManifestToRegistry);
  models.forEach(addModelManifestToRegistry);
  return true;
}
function removeManifestFromRegistry(_0x1da31e, _0x1e4f22, _0x4fdb0f, _0x196418) {
  const _0x4ea31d = String(_0x1da31e?.[_0x4fdb0f] || "").trim();
  if (!_0x4ea31d) {
    return;
  }
  getManifestRegistryKeys(_0x1da31e, _0x4fdb0f, _0x196418).forEach(_0x52620b => {
    const _0x135ede = _0x1e4f22.get(_0x52620b);
    if (String(_0x135ede?.[_0x4fdb0f] || "").trim() === _0x4ea31d) {
      _0x1e4f22.delete(_0x52620b);
    }
  });
}
export function unregisterManifestBundle(_0x4a9bdd) {
  const _0x306396 = Array.isArray(_0x4a9bdd?.executions) ? _0x4a9bdd.executions : [];
  const _0x26dfb7 = Array.isArray(_0x4a9bdd?.models) ? _0x4a9bdd.models : [];
  _0x306396.forEach(_0x1c7e7f => removeManifestFromRegistry(_0x1c7e7f, _executions, "id", "execution manifest"));
  _0x26dfb7.forEach(_0x13dbc2 => removeManifestFromRegistry(_0x13dbc2, _models, "modelId", "model manifest"));
  return true;
}
registerExecutionManifest(qwenImageEditExecutionManifest);
registerModelManifest(qwenImageEditModelManifest);
registerExecutionManifest(animeRealExecutionManifest);
registerModelManifest(animeRealModelManifest);
registerExecutionManifest(rhImageDepthExecutionManifest);
registerModelManifest(rhImageDepthModelManifest);
registerExecutionManifest(rhImageHdExecutionManifest);
registerModelManifest(rhImageHdModelManifest);
registerExecutionManifest(seedVr2ImageHdExecutionManifest);
registerModelManifest(seedVr2ImageHdModelManifest);
registerExecutionManifest(animeRealV3ExecutionManifest);
registerModelManifest(animeRealV3ModelManifest);
registerExecutionManifest(personReplaceV21ExecutionManifest);
registerModelManifest(personReplaceV21ModelManifest);
registerExecutionManifest(personReplaceV3ExecutionManifest);
registerModelManifest(personReplaceV3ModelManifest);
registerExecutionManifest(personFullAngleV4ExecutionManifest);
registerModelManifest(personFullAngleV4ModelManifest);
registerExecutionManifest(controlCameraExecutionManifest);
registerModelManifest(controlCameraModelManifest);
registerExecutionManifest(krea2TextToImageExecutionManifest);
registerModelManifest(krea2TextToImageModelManifest);
registerExecutionManifest(zImageTextToImageExecutionManifest);
registerModelManifest(zImageTextToImageModelManifest);
registerExecutionManifest(rhVideoBasicExecutionManifest);
registerModelManifest(rhVideoBasicModelManifest);
registerExecutionManifest(rhVideoLtx23ExecutionManifest);
registerModelManifest(rhVideoLtx23ModelManifest);
registerExecutionManifest(rhVideoCommercialDigitalHumanExecutionManifest);
registerModelManifest(rhVideoCommercialDigitalHumanModelManifest);
registerExecutionManifest(rhVideoLipSyncExecutionManifest);
registerModelManifest(rhVideoLipSyncModelManifest);
registerExecutionManifest(rhVideoV54ExecutionManifest);
registerModelManifest(rhVideoV54ModelManifest);
registerExecutionManifest(rhVideoAnimate2V1ExecutionManifest);
registerModelManifest(rhVideoAnimate2V1ModelManifest);
registerExecutionManifest(rhVideoHailuoH3OmniExecutionManifest);
registerModelManifest(rhVideoHailuoH3OmniModelManifest);
registerExecutionManifest(rhVideoHailuoH3AudioDrivenExecutionManifest);
registerModelManifest(rhVideoHailuoH3AudioDrivenModelManifest);
registerExecutionManifest(rhVideoHailuoH3DualSamplingX2ExecutionManifest);
registerModelManifest(rhVideoHailuoH3DualSamplingX2ModelManifest);
registerExecutionManifest(rhVideoHailuoH3EditV1ExecutionManifest);
registerModelManifest(rhVideoHailuoH3EditV1ModelManifest);
registerExecutionManifest(rhVideoBerniniV1ExecutionManifest);
registerModelManifest(rhVideoBerniniV1ModelManifest);
registerExecutionManifest(rhVideoWan22ExecutionManifest);
registerModelManifest(rhVideoWan22ModelManifest);
registerExecutionManifest(rhVideoScail2V1ExecutionManifest);
registerModelManifest(rhVideoScail2V1ModelManifest);
registerExecutionManifest(rhVideoScailV2ExecutionManifest);
registerModelManifest(rhVideoScailV2ModelManifest);
registerExecutionManifest(rhVideoWatermarkRemovalV2ExecutionManifest);
registerModelManifest(rhVideoWatermarkRemovalV2ModelManifest);
registerExecutionManifest(rhVideoMattingExecutionManifest);
registerModelManifest(rhVideoMattingModelManifest);
registerExecutionManifest(rhVideoHdVipExecutionManifest);
registerModelManifest(rhVideoHdVipModelManifest);
registerExecutionManifest(rhVideoFrameInterpolationExecutionManifest);
registerModelManifest(rhVideoFrameInterpolationModelManifest);
registerExecutionManifest(rhVideoDepthExecutionManifest);
registerModelManifest(rhVideoDepthModelManifest);
registerExecutionManifest(rhAudioIndexTts2CloneExecutionManifest);
registerModelManifest(rhAudioIndexTts2CloneModelManifest);
registerExecutionManifest(rhAudioVoiceConvertExecutionManifest);
registerModelManifest(rhAudioVoiceConvertModelManifest);
registerExecutionManifest(rhAudioAdvancedVoiceCloneExecutionManifest);
registerModelManifest(rhAudioAdvancedVoiceCloneModelManifest);
registerExecutionManifest(rhAudioSeparationExecutionManifest);
registerModelManifest(rhAudioSeparationModelManifest);
vendorImageModelApiExecutionManifests.forEach(registerExecutionManifest);
vendorImageModelApiModelManifests.forEach(registerModelManifest);
dreaminaImageExecutionManifests.forEach(registerExecutionManifest);
dreaminaImageModelManifests.forEach(registerModelManifest);
openAiCliImageExecutionManifests.forEach(registerExecutionManifest);
openAiCliImageModelManifests.forEach(registerModelManifest);
vendorVideoModelApiExecutionManifests.forEach(registerExecutionManifest);
vendorVideoModelApiModelManifests.forEach(registerModelManifest);
dreaminaVideoExecutionManifests.forEach(registerExecutionManifest);
dreaminaVideoModelManifests.forEach(registerModelManifest);
vendorTextModelApiExecutionManifests.forEach(registerExecutionManifest);
vendorTextModelApiModelManifests.forEach(registerModelManifest);
cliTextExecutionManifests.forEach(registerExecutionManifest);
cliTextModelManifests.forEach(registerModelManifest);
volcengineAudioModelApiExecutionManifests.forEach(registerExecutionManifest);
volcengineAudioModelApiModelManifests.forEach(registerModelManifest);
runningHubAudioModelApiExecutionManifests.forEach(registerExecutionManifest);
runningHubAudioModelApiModelManifests.forEach(registerModelManifest);
runningHubAudioCatalogExecutions.forEach(registerExecutionManifest);
runningHubAudioCatalogModels.forEach(registerModelManifest);
runningHubLyricsExecutions.forEach(registerExecutionManifest);
runningHubLyricsModels.forEach(registerModelManifest);
export function getModelManifest(_0x370494) {
  const _0x1203ea = String(_0x370494 || "").trim();
  return _models.get(_0x1203ea) || null;
}
export function resolveModelManifest(_0x2f93bb, _0x1dd2c7 = "") {
  const modelManifest = getModelManifest(_0x2f93bb);
  if (!modelManifest) {
    return null;
  }
  const _0x2d749f = String(_0x1dd2c7 || "").trim();
  if (_0x2d749f && modelManifest.provider !== _0x2d749f) {
    return null;
  }
  return modelManifest;
}
export function getExecutionManifest(_0x24259a) {
  return _executions.get(String(_0x24259a || "").trim()) || null;
}
export function resolveExecutionManifest(_0x37d726) {
  return getExecutionManifest(_0x37d726);
}
const PROVIDER_PREFIXES = Object.freeze({
  "runninghub-model": "runninghub",
  runninghub: "runninghubwf",
  dreamina: "dreamina",
  apimart: "apimart",
  agnes: "agnes",
  ppio: "ppio",
  grsai: "grsai",
  volcengine: "volcengine",
  comfyui: "comfyui"
});
export function normalizeProviderId(_0x54d69a) {
  const _0x5b3f82 = String(_0x54d69a || "").trim().toLowerCase();
  if (_0x5b3f82 === "runninghub-workflow" || _0x5b3f82 === "runninghubwf") {
    return "runninghubwf";
  }
  if (_0x5b3f82 === "runninghub-model") {
    return "runninghub";
  }
  return _0x5b3f82;
}
function inferProviderFromModelPrefix(_0x269eb0) {
  const _0x4d260c = String(_0x269eb0 || "").trim().toLowerCase();
  const _0x4b54d8 = _0x4d260c.includes("/") ? _0x4d260c.split("/")[0] : "";
  return PROVIDER_PREFIXES[_0x4b54d8] || "";
}
function resolveUniqueModelDisplayName(_0x51dc20, _0x289b23 = "") {
  const _0x538172 = normalizeRegistryKey(_0x51dc20).toLowerCase();
  const providerId = normalizeProviderId(_0x289b23);
  if (!_0x538172) {
    return null;
  }
  const _0x3c5263 = Array.from(new Set(_models.values())).filter(_0x18eb48 => {
    if (normalizeRegistryKey(_0x18eb48?.displayName).toLowerCase() !== _0x538172) {
      return false;
    }
    return !providerId || normalizeProviderId(_0x18eb48?.provider) === providerId;
  });
  if (_0x3c5263.length === 1) {
    return _0x3c5263[0];
  } else {
    return null;
  }
}
function resolveModelManifestCandidate(_0x5cda09, _0x465ef6 = "") {
  const registryKey = normalizeRegistryKey(_0x5cda09);
  const providerId = normalizeProviderId(_0x465ef6);
  if (!registryKey) {
    return null;
  }
  const modelManifest = getModelManifest(registryKey);
  if (modelManifest && (!providerId || normalizeProviderId(modelManifest.provider) === providerId)) {
    return {
      modelManifest: modelManifest,
      inputModelId: registryKey,
      canonicalModelId: modelManifest.modelId,
      source: "exact"
    };
  }
  const uniqueModelDisplayName = resolveUniqueModelDisplayName(registryKey, providerId);
  if (uniqueModelDisplayName) {
    return {
      modelManifest: uniqueModelDisplayName,
      inputModelId: registryKey,
      canonicalModelId: uniqueModelDisplayName.modelId,
      source: "display-name"
    };
  }
  if (providerId && registryKey.includes("/")) {
    const [_0x2f3d1d, ..._0x2f644c] = registryKey.split("/");
    const _0x4c791a = inferProviderFromModelPrefix(registryKey);
    const _0x3f3486 = _0x2f644c.join("/");
    if (_0x3f3486 && (!_0x4c791a || _0x4c791a === providerId)) {
      const modelManifest2 = getModelManifest(_0x3f3486);
      if (modelManifest2 && normalizeProviderId(modelManifest2.provider) === providerId) {
        return {
          modelManifest: modelManifest2,
          inputModelId: registryKey,
          canonicalModelId: modelManifest2.modelId,
          source: "stripped:" + _0x2f3d1d
        };
      }
    }
  }
  if (providerId && !registryKey.includes("/")) {
    const modelManifest2 = getModelManifest(providerId + "/" + registryKey);
    if (modelManifest2 && normalizeProviderId(modelManifest2.provider) === providerId) {
      return {
        modelManifest: modelManifest2,
        inputModelId: registryKey,
        canonicalModelId: modelManifest2.modelId,
        source: "prefixed"
      };
    }
  }
  return null;
}
export function resolveModelProvider(_0x3d49f0, _0x3f7e1e = "", {
  allowProviderHint = true,
  allowPrefixInference = true
} = {}) {
  const providerId = normalizeProviderId(_0x3f7e1e);
  if (providerId && allowProviderHint) {
    return providerId;
  }
  const modelManifestCandidate = resolveModelManifestCandidate(_0x3d49f0, providerId);
  if (modelManifestCandidate?.modelManifest?.provider) {
    return normalizeProviderId(modelManifestCandidate.modelManifest.provider);
  }
  if (allowPrefixInference) {
    return inferProviderFromModelPrefix(_0x3d49f0);
  } else {
    return "";
  }
}
export function resolveModelExecution(_0x11b0ac, _0x4139ed = {}) {
  const _0x493416 = typeof _0x4139ed === "string" ? _0x4139ed : _0x4139ed?.providerHint || _0x4139ed?.provider || "";
  const modelManifestCandidate = resolveModelManifestCandidate(_0x11b0ac, _0x493416);
  const modelManifest = modelManifestCandidate?.modelManifest || null;
  if (!modelManifest) {
    return null;
  }
  const executionManifest = getExecutionManifest(modelManifest.executionId);
  if (!executionManifest) {
    return null;
  }
  return {
    modelManifest: modelManifest,
    executionManifest: executionManifest,
    inputModelId: modelManifestCandidate.inputModelId,
    canonicalModelId: modelManifestCandidate.canonicalModelId,
    source: modelManifestCandidate.source
  };
}
export function isModelApiModel(_0x26ee69, _0x1b5206 = "") {
  const modelExecution = resolveModelExecution(_0x26ee69, {
    providerHint: _0x1b5206
  });
  return modelExecution?.modelManifest?.adapterType === "modelApi" && modelExecution?.executionManifest?.adapterType === "modelApi";
}
export function isWorkflowModel(_0x207247, _0x546a45 = "") {
  const modelExecution = resolveModelExecution(_0x207247, {
    providerHint: _0x546a45
  });
  return modelExecution?.modelManifest?.adapterType === "workflow" && modelExecution?.executionManifest?.adapterType === "workflow";
}
export function isLocalRuntimeModel(_0x4a3c61, _0x24fd80 = "") {
  const modelExecution = resolveModelExecution(_0x4a3c61, {
    providerHint: _0x24fd80
  });
  return modelExecution?.modelManifest?.adapterType === "localRuntime" && modelExecution?.executionManifest?.adapterType === "localRuntime";
}
export function getModelsByKind(_0x14ff65) {
  const _0x546d23 = String(_0x14ff65 || "").trim();
  return Array.from(new Set(_models.values())).filter(_0x411540 => !_0x546d23 || _0x411540.kind === _0x546d23);
}
export function listModelManifests() {
  return Array.from(new Set(_models.values()));
}
