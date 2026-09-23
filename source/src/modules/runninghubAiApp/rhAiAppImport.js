import { buildManifestDraftBundle } from "../../manifests/index.js";
import { inferRunningHubFieldMetadata, getRunningHubFieldOptions } from "./rhAiAppFieldMetadata.js";
import { resolveRunningHubSiteProfileIdFromUrl } from "../runningHubProviderProfiles.js";
import { RUNNINGHUB_INSTANCE_OPTIONS, normalizeRunningHubInstanceType } from "../runningHubInstanceTypes.js";
export const RH_AI_APP_DISPLAY_NAME = "RH AI应用";
export const RH_AI_APP_FOOTER_PARAM_LIMIT = 3;
const RUNNINGHUB_AI_APP_URL_RE = /https?:\/\/(?:www\.)?runninghub\.(?:cn|ai)\/openapi\/v2\/run\/ai-app\/([^'"`\s\\]+)/i;
const DATA_FLAG_RE = /--data(?:-raw|-binary)?\s+/i;
const MEDIA_FIELD_KINDS = new Set(["image", "video", "audio"]);
const OUTPUT_KINDS = new Set(["image", "video", "audio"]);
const COMPONENT_KINDS = new Set(["image", "video", "audio", "prompt", "param"]);
const CONTROL_TYPES = new Set(["text", "textarea", "stepper", "float", "toggle", "prompt", "select"]);
const TEXT_CONTROL_OPTIONS = Object.freeze(["text", "textarea", "prompt"]);
const AMBIGUOUS_ZERO_CONTROL_OPTIONS = Object.freeze(["text", "stepper", "float"]);
const TEXT_COMPONENT_KIND_OPTIONS = Object.freeze(["param", "prompt"]);
const INSTANCE_FIELD = Object.freeze({
  id: "rhInstanceType",
  type: "segmented",
  placement: "instance",
  label: "显存",
  defaultValue: "default",
  options: RUNNINGHUB_INSTANCE_OPTIONS
});
function normalizeText(_0x42061a, _0x57103d = "") {
  const _0xc59847 = String(_0x42061a ?? "").trim();
  return _0xc59847 || _0x57103d;
}
function normalizeOutputKind(_0x3ff3f6) {
  const _0x5f1021 = String(_0x3ff3f6 || "").trim().toLowerCase();
  if (OUTPUT_KINDS.has(_0x5f1021)) {
    return _0x5f1021;
  } else {
    return "image";
  }
}
function normalizeInstanceType(_0x1fec87) {
  return normalizeRunningHubInstanceType(_0x1fec87);
}
function sanitizeIdentifierPart(_0x14b110, _0x56ea76 = "field") {
  const _0x4a00cf = String(_0x14b110 || "").trim().toLowerCase().replace(/[^a-z0-9_-]+/g, "_").replace(/^_+|_+$/g, "");
  return _0x4a00cf || _0x56ea76;
}
function createStableHash(_0x3d3f2d) {
  const _0x4470a7 = String(_0x3d3f2d || "");
  let _0x31ab5c = 2166136261;
  for (let _0x5d30f5 = 0; _0x5d30f5 < _0x4470a7.length; _0x5d30f5 += 1) {
    _0x31ab5c ^= _0x4470a7.charCodeAt(_0x5d30f5);
    _0x31ab5c = Math.imul(_0x31ab5c, 16777619);
  }
  return (_0x31ab5c >>> 0).toString(36).padStart(7, "0").slice(0, 8);
}
function stripCurlLineContinuations(_0x469cf1) {
  return String(_0x469cf1 || "").replace(/\\\r?\n/g, "\n");
}
function readQuotedCurlValue(_0x1bd7dd, _0x2b11b6) {
  let _0x19a3c7 = _0x2b11b6;
  while (_0x19a3c7 < _0x1bd7dd.length && /\s/.test(_0x1bd7dd[_0x19a3c7])) {
    _0x19a3c7 += 1;
  }
  const _0x21a0e3 = _0x1bd7dd[_0x19a3c7];
  if (_0x21a0e3 !== "'" && _0x21a0e3 !== "\"") {
    const _0x404bf1 = _0x1bd7dd.slice(_0x19a3c7);
    const _0x1e615f = _0x404bf1.split(/\r?\n/)[0] || _0x404bf1;
    return _0x1e615f.trim();
  }
  _0x19a3c7 += 1;
  let _0x23e3b4 = "";
  for (; _0x19a3c7 < _0x1bd7dd.length; _0x19a3c7 += 1) {
    const _0x24381c = _0x1bd7dd[_0x19a3c7];
    if (_0x24381c === _0x21a0e3) {
      const _0x5f593e = _0x1bd7dd[_0x19a3c7 - 1] === "\\";
      if (!_0x5f593e || _0x21a0e3 === "'") {
        return _0x23e3b4;
      }
    }
    _0x23e3b4 += _0x24381c;
  }
  return _0x23e3b4.trim();
}
function extractCurlDataPayload(_0x387e2f) {
  const _0x12d41d = stripCurlLineContinuations(_0x387e2f);
  const _0x367454 = DATA_FLAG_RE.exec(_0x12d41d);
  if (!_0x367454) {
    return "";
  }
  return readQuotedCurlValue(_0x12d41d, _0x367454.index + _0x367454[0].length);
}
function extractFirstJsonObject(_0x5aa358) {
  const _0x1c494a = String(_0x5aa358 || "");
  const _0x93c9f6 = _0x1c494a.indexOf("{");
  if (_0x93c9f6 < 0) {
    return "";
  }
  let _0x3ab9dd = 0;
  let _0x4daa6c = false;
  let _0x37a0f0 = "";
  let _0x11a596 = false;
  for (let _0x2ebd1a = _0x93c9f6; _0x2ebd1a < _0x1c494a.length; _0x2ebd1a += 1) {
    const _0x4f1e2c = _0x1c494a[_0x2ebd1a];
    if (_0x4daa6c) {
      if (_0x11a596) {
        _0x11a596 = false;
        continue;
      }
      if (_0x4f1e2c === "\\") {
        _0x11a596 = true;
        continue;
      }
      if (_0x4f1e2c === _0x37a0f0) {
        _0x4daa6c = false;
        _0x37a0f0 = "";
      }
      continue;
    }
    if (_0x4f1e2c === "\"" || _0x4f1e2c === "'") {
      _0x4daa6c = true;
      _0x37a0f0 = _0x4f1e2c;
      continue;
    }
    if (_0x4f1e2c === "{") {
      _0x3ab9dd += 1;
    }
    if (_0x4f1e2c === "}") {
      _0x3ab9dd -= 1;
      if (_0x3ab9dd === 0) {
        return _0x1c494a.slice(_0x93c9f6, _0x2ebd1a + 1);
      }
    }
  }
  return "";
}
function extractAiAppId(_0x7d8949, _0x2913c3 = {}, _0x4654a1 = "") {
  const text = normalizeText(_0x4654a1);
  if (text) {
    return text;
  }
  const _0x5f5d3c = String(_0x7d8949 || "");
  const _0x5491cc = _0x5f5d3c.match(RUNNINGHUB_AI_APP_URL_RE);
  const text2 = normalizeText(_0x5491cc?.[1]);
  if (text2) {
    return text2;
  }
  return normalizeText(_0x2913c3.appId || _0x2913c3.workflowId || _0x2913c3.aiAppId);
}
function parseJsonPayload(_0x5e64ed) {
  try {
    return JSON.parse(_0x5e64ed);
  } catch (error_533979) {
    throw new Error("RH AI应用 JSON 解析失败：" + (error_533979?.message || "格式错误"));
  }
}
export function parseRunningHubAiAppInput(_0x5d7220, {
  appId: _0x2b5399 = ""
} = {}) {
  const _0x3a574e = String(_0x5d7220 || "").trim();
  if (!_0x3a574e) {
    throw new Error("请粘贴 RunningHub AI App 的 curl 或 JSON");
  }
  const curlDataPayload = (_0x3a574e.startsWith("{") ? _0x3a574e : "") || extractCurlDataPayload(_0x3a574e) || extractFirstJsonObject(_0x3a574e);
  if (!curlDataPayload) {
    throw new Error("未找到 --data-raw JSON 请求体");
  }
  const jsonPayload = parseJsonPayload(curlDataPayload);
  const aiAppId = extractAiAppId(_0x3a574e, jsonPayload, _0x2b5399);
  if (!aiAppId) {
    throw new Error("未找到 RunningHub AI App 的 appId");
  }
  if (!Array.isArray(jsonPayload.nodeInfoList) || jsonPayload.nodeInfoList.length === 0) {
    throw new Error("JSON 中缺少 nodeInfoList");
  }
  return {
    appId: aiAppId,
    body: jsonPayload,
    nodeInfoList: jsonPayload.nodeInfoList,
    providerProfileId: jsonPayload.providerProfileId || resolveRunningHubSiteProfileIdFromUrl(_0x3a574e),
    sourceText: _0x3a574e
  };
}
function normalizeFieldName(_0x3dcac2) {
  return String(_0x3dcac2 || "").trim();
}
function getFieldKind(_0x9c6896) {
  const _0x5a1a24 = normalizeFieldName(_0x9c6896).toLowerCase();
  if (MEDIA_FIELD_KINDS.has(_0x5a1a24)) {
    return _0x5a1a24;
  } else {
    return "";
  }
}
function getDefaultComponentKind(_0x277929) {
  const fieldKind = getFieldKind(_0x277929);
  if (fieldKind) {
    return fieldKind;
  }
  if (String(_0x277929 || "").trim().toLowerCase() === "prompt") {
    return "prompt";
  } else {
    return "param";
  }
}
function createLabelFromDescription(_0x37e321, _0x465ae0, _0x879740) {
  const text = normalizeText(_0x37e321);
  const fieldName = normalizeFieldName(_0x465ae0);
  if (!text) {
    return _0x879740;
  }
  if (fieldName && text.toLowerCase().startsWith(fieldName.toLowerCase())) {
    return normalizeText(text.slice(fieldName.length), text);
  }
  return text;
}
function isBooleanLiteral(_0x4018bd) {
  const _0x79aba1 = String(_0x4018bd ?? "").trim().toLowerCase();
  return _0x79aba1 === "true" || _0x79aba1 === "false";
}
function isIntegerLiteral(_0x56e55e) {
  return /^[+-]?\d+$/.test(String(_0x56e55e ?? "").trim());
}
function isDecimalLiteral(_0x38f15e) {
  return /^[+-]?(?:\d+\.\d+|\.\d+)$/.test(String(_0x38f15e ?? "").trim());
}
function isAmbiguousZeroLiteral(_0x144fa9) {
  return /^[+-]?0+$/.test(String(_0x144fa9 ?? "").trim());
}
function containsCjkText(_0x3792ca) {
  return /[\u3400-\u9fff]/u.test(String(_0x3792ca ?? ""));
}
function looksLikeLongEnglishText(_0x1b9df7) {
  const _0x3de178 = String(_0x1b9df7 ?? "").trim();
  const _0x58b63f = _0x3de178.match(/[A-Za-z][A-Za-z'-]*/g) || [];
  const _0x26fdb9 = (_0x3de178.match(/[A-Za-z]/g) || []).length;
  return _0x58b63f.length >= 4 || _0x26fdb9 >= 28;
}
function looksLikeStructuredText(_0x52edb2) {
  const _0x207f95 = String(_0x52edb2 ?? "").trim();
  if (!_0x207f95) {
    return true;
  }
  return containsCjkText(_0x207f95) || looksLikeLongEnglishText(_0x207f95) || _0x207f95.length > 42 || /[\s,.;:!?，。；：！？、]/.test(_0x207f95) || /^[\[{]/.test(_0x207f95);
}
function labelSuggestsPrompt(_0x453004, _0x5e287d) {
  const _0x45ee7c = String(_0x453004 || "");
  const _0x5b86cb = String(_0x5e287d || "").toLowerCase();
  return _0x5b86cb === "prompt" || /prompt|提示词|描述|文案|动作|内容|台词|歌词/i.test(_0x45ee7c);
}
function inferTextControlType(_0x25e132, _0x376974, _0x119c6a) {
  if (labelSuggestsPrompt(_0x376974, _0x119c6a) || looksLikeStructuredText(_0x25e132)) {
    return "textarea";
  }
  return "text";
}
function inferComponentConfig(_0x3da996, _0x41276b, _0x334685, _0x56c5b8 = {}) {
  const _0x29cf76 = inferRunningHubFieldMetadata(_0x56c5b8);
  if (_0x29cf76) {
    return _0x29cf76;
  }
  const _0x957770 = String(_0x334685 || "").trim().toLowerCase();
  const fieldKind = getFieldKind(_0x334685);
  if (fieldKind) {
    return {
      componentKind: fieldKind,
      componentKindLocked: true,
      componentKindOptions: [fieldKind],
      controlType: "text",
      controlTypeLocked: true,
      controlTypeOptions: []
    };
  }
  if (_0x957770 === "prompt") {
    return {
      componentKind: "prompt",
      componentKindLocked: true,
      componentKindOptions: ["prompt"],
      controlType: "prompt",
      controlTypeLocked: true,
      controlTypeOptions: []
    };
  }
  if (_0x957770 === "index") {
    return {
      componentKind: "param",
      componentKindLocked: true,
      componentKindOptions: ["param"],
      controlType: "stepper",
      controlTypeLocked: true,
      controlTypeOptions: ["stepper"]
    };
  }
  if (isBooleanLiteral(_0x3da996)) {
    return {
      componentKind: "param",
      componentKindLocked: true,
      componentKindOptions: ["param"],
      controlType: "toggle",
      controlTypeLocked: true,
      controlTypeOptions: ["toggle"]
    };
  }
  if (isDecimalLiteral(_0x3da996)) {
    return {
      componentKind: "param",
      componentKindLocked: true,
      componentKindOptions: ["param"],
      controlType: "float",
      controlTypeLocked: true,
      controlTypeOptions: ["float"]
    };
  }
  if (isIntegerLiteral(_0x3da996)) {
    return {
      componentKind: "param",
      componentKindLocked: true,
      componentKindOptions: ["param"],
      controlType: "stepper",
      controlTypeLocked: !isAmbiguousZeroLiteral(_0x3da996),
      controlTypeOptions: isAmbiguousZeroLiteral(_0x3da996) ? AMBIGUOUS_ZERO_CONTROL_OPTIONS.slice() : ["stepper"]
    };
  }
  return {
    componentKind: "param",
    componentKindLocked: false,
    componentKindOptions: TEXT_COMPONENT_KIND_OPTIONS.slice(),
    controlType: inferTextControlType(_0x3da996, _0x41276b, _0x334685),
    controlTypeLocked: false,
    controlTypeOptions: TEXT_CONTROL_OPTIONS.slice()
  };
}
function normalizeComponentKind(_0xf93f5, _0x4ce71f = "param") {
  const _0xde2e1b = String(_0xf93f5 || "").trim().toLowerCase();
  if (COMPONENT_KINDS.has(_0xde2e1b)) {
    return _0xde2e1b;
  } else {
    return _0x4ce71f;
  }
}
function normalizeControlType(_0x1ac6d5, _0x234251 = "text") {
  const _0x48c631 = String(_0x1ac6d5 || "").trim().toLowerCase();
  if (_0x48c631 === "integer" || _0x48c631 === "number") {
    return "stepper";
  }
  if (_0x48c631 === "decimal") {
    return "float";
  }
  if (_0x48c631 === "boolean" || _0x48c631 === "bool") {
    return "toggle";
  }
  if (CONTROL_TYPES.has(_0x48c631)) {
    return _0x48c631;
  } else {
    return _0x234251;
  }
}
function normalizeBooleanDefault(_0x4afa55) {
  const _0x46bb95 = String(_0x4afa55 ?? "").trim().toLowerCase();
  return _0x4afa55 === true || _0x46bb95 === "true" || _0x46bb95 === "1" || _0x46bb95 === "yes" || _0x46bb95 === "on";
}
function normalizeIntegerDefault(_0x464655) {
  const _0x286680 = Number(_0x464655);
  if (Number.isFinite(_0x286680)) {
    return Math.trunc(_0x286680);
  } else {
    return 0;
  }
}
function normalizeFloatDefault(_0x4dbc8e) {
  const _0x51523a = Number(_0x4dbc8e);
  if (Number.isFinite(_0x51523a)) {
    return _0x51523a;
  } else {
    return 0;
  }
}
function normalizeDefaultValueForControl(_0x51151f, _0x59c950) {
  const controlType = normalizeControlType(_0x51151f);
  if (controlType === "toggle") {
    return normalizeBooleanDefault(_0x59c950);
  }
  if (controlType === "stepper") {
    return normalizeIntegerDefault(_0x59c950);
  }
  if (controlType === "float") {
    return normalizeFloatDefault(_0x59c950);
  }
  return String(_0x59c950 ?? "");
}
function normalizeOrderValue(_0x447587, _0x53fafd) {
  const _0x161b57 = Number(_0x447587);
  if (Number.isFinite(_0x161b57)) {
    return _0x161b57;
  } else {
    return _0x53fafd;
  }
}
function normalizePreviewPlacement(_0x46009c) {
  if (String(_0x46009c || "").trim() === "home") {
    return "home";
  } else {
    return "advanced";
  }
}
function getNodeTransformForControl(_0x4bff3b) {
  const controlType = normalizeControlType(_0x4bff3b);
  if (controlType === "toggle") {
    return "booleanString";
  }
  if (controlType === "stepper") {
    return "integer";
  }
  if (controlType === "float") {
    return "number";
  }
  return "";
}
function getUiSchemaTypeForControl(_0x285b2f) {
  const controlType = normalizeControlType(_0x285b2f);
  if (controlType === "float") {
    return "stepper";
  } else {
    return controlType;
  }
}
function getFloatStep(_0x1aa95d) {
  const _0x365bfb = String(_0x1aa95d ?? "").trim();
  const _0x216f20 = _0x365bfb.match(/\.(\d+)/);
  const _0xc996f9 = _0x216f20 ? Math.max(1, _0x216f20[1].length) : 2;
  return Number("0." + "0".repeat(Math.max(0, _0xc996f9 - 1)) + "1");
}
function createParamFieldId(_0x9834e6, _0x478173) {
  const _0x47c358 = sanitizeIdentifierPart(_0x9834e6?.nodeId, "node_" + _0x478173);
  const _0x2a55d8 = sanitizeIdentifierPart(_0x9834e6?.fieldName, "value");
  return "rh_aiapp_" + _0x47c358 + "_" + _0x2a55d8 + "_" + _0x478173;
}
function createSlotId(_0xc00e41, _0x3f8155, _0x433d41) {
  const _0x1a654d = sanitizeIdentifierPart(_0x3f8155?.nodeId, "node_" + _0x433d41);
  return "rh_aiapp_" + _0xc00e41 + "_" + _0x1a654d + "_" + _0x433d41;
}
function buildInputSlotCounts(_0x5f5bd3) {
  return _0x5f5bd3.reduce((_0x1b4348, _0x47d4e9) => {
    const _0x5c0e86 = String(_0x47d4e9?.kind || "").trim();
    if (!_0x5c0e86) {
      return _0x1b4348;
    }
    _0x1b4348[_0x5c0e86] = (_0x1b4348[_0x5c0e86] || 0) + 1;
    return _0x1b4348;
  }, {});
}
function buildResultConfig(_0x4da05c) {
  if (_0x4da05c === "video") {
    return {
      outputType: "video",
      taskIdPath: "taskId",
      videoPaths: ["results[].videoUrl", "results[].url", "videoUrl", "url"]
    };
  }
  if (_0x4da05c === "audio") {
    return {
      outputType: "audio",
      taskIdPath: "taskId",
      audioPaths: ["results[].audioUrl", "results[].url", "audioUrl", "url"]
    };
  }
  return {
    outputType: "image",
    taskIdPath: "taskId",
    imagePaths: ["results[].imageUrl", "results[].url", "imageUrl", "url"]
  };
}
export function buildRunningHubCustomAppExtensions(_0x8a618d, _0x28e105, _0x261dcd, _0x2419b1 = "", _0x2b3ec8 = "") {
  const text2 = normalizeText(_0x2b3ec8) || "AI App " + _0x28e105;
  const text = normalizeText(_0x2419b1);
  const _0x56b491 = Boolean(text);
  const _0x3a954c = {
    rhAiApp: {
      appId: _0x28e105,
      kind: _0x8a618d,
      appKey: text,
      name: _0x261dcd,
      description: normalizeText(_0x2b3ec8),
      isSavedApp: _0x56b491
    }
  };
  if (_0x56b491 && _0x8a618d === "image") {
    _0x3a954c.imageMenu = {
      group: "rhAiApp",
      order: 999,
      title: _0x261dcd,
      subtitle: text2,
      icon: "images/RH.png",
      iconAlt: "runninghub"
    };
  }
  if (_0x56b491 && _0x8a618d === "video") {
    _0x3a954c.videoMenu = {
      role: "rhAiApp",
      group: "rhAiApp",
      order: 999,
      label: _0x261dcd,
      subtitle: text2
    };
  }
  if (_0x56b491 && _0x8a618d === "audio") {
    _0x3a954c.audioMenu = {
      group: "rhAiApp",
      order: 999
    };
  }
  return _0x3a954c;
}
function normalizeNodeInfoItem(_0x1a5ded, _0x50b5c0) {
  if (!_0x1a5ded || typeof _0x1a5ded !== "object" || Array.isArray(_0x1a5ded)) {
    return null;
  }
  const text = normalizeText(_0x1a5ded.nodeId);
  const fieldName = normalizeFieldName(_0x1a5ded.fieldName);
  if (!text || !fieldName) {
    return null;
  }
  return {
    nodeId: text,
    fieldName: fieldName,
    fieldValue: _0x1a5ded.fieldValue ?? "",
    fieldType: _0x1a5ded.fieldType,
    fieldData: _0x1a5ded.fieldData,
    description: normalizeText(_0x1a5ded.description),
    index: _0x50b5c0
  };
}
export function createRunningHubAiAppComponentDrafts(_0x1b7058, {
  appId = ""
} = {}) {
  const runningHubAiAppInput = parseRunningHubAiAppInput(_0x1b7058, {
    appId: appId
  });
  return {
    parsed: runningHubAiAppInput,
    components: runningHubAiAppInput.nodeInfoList.map(normalizeNodeInfoItem).filter(Boolean).map(_0x79c21e => {
      const defaultComponentKind = getDefaultComponentKind(_0x79c21e.fieldName);
      const labelFromDescription = createLabelFromDescription(_0x79c21e.description, _0x79c21e.fieldName, _0x79c21e.fieldName);
      const _0x47702c = inferComponentConfig(_0x79c21e.fieldValue, labelFromDescription, _0x79c21e.fieldName, _0x79c21e);
      const componentKind = _0x47702c.componentKind || defaultComponentKind;
      const _0x58894c = {
        index: _0x79c21e.index,
        nodeId: _0x79c21e.nodeId,
        fieldName: _0x79c21e.fieldName,
        description: _0x79c21e.description,
        label: labelFromDescription,
        componentKind: componentKind,
        componentKindLocked: _0x47702c.componentKindLocked === true,
        componentKindOptions: _0x47702c.componentKindOptions || [defaultComponentKind],
        controlType: _0x47702c.controlType,
        controlTypeLocked: _0x47702c.controlTypeLocked === true,
        controlTypeOptions: _0x47702c.controlTypeOptions || [],
        defaultValue: String(_0x79c21e.fieldValue ?? ""),
        options: getRunningHubFieldOptions(_0x79c21e)
      };
      if (componentKind === "param") {
        _0x58894c.previewPlacement = "advanced";
        _0x58894c.advancedParamOrder = _0x79c21e.index;
      }
      return _0x58894c;
    })
  };
}
function normalizeOptionList(_0x3a0bce = [], _0x2bb64b = null) {
  if (!Array.isArray(_0x3a0bce)) {
    return [];
  }
  return _0x3a0bce.map(_0x450c1d => String(_0x450c1d || "").trim().toLowerCase()).filter((_0x4b7a2c, _0x32dd27, _0x33a007) => {
    if (!_0x4b7a2c || _0x33a007.indexOf(_0x4b7a2c) !== _0x32dd27) {
      return false;
    }
    return !_0x2bb64b || _0x2bb64b.has(_0x4b7a2c);
  });
}
function pickAllowedValue(_0x49d6a2, _0x97ca08, _0x173389) {
  const _0x37a9d3 = String(_0x49d6a2 || "").trim().toLowerCase();
  if (_0x97ca08.includes(_0x37a9d3)) {
    return _0x37a9d3;
  } else {
    return _0x173389;
  }
}
function normalizeComponentOverride(_0x21d157, _0x502a8b, _0xb35ebc) {
  const defaultComponentKind = getDefaultComponentKind(_0x502a8b.fieldName);
  const _0x108510 = inferComponentConfig(_0x502a8b.fieldValue, _0xb35ebc, _0x502a8b.fieldName, _0x502a8b);
  const optionList = normalizeOptionList(_0x108510.componentKindOptions, COMPONENT_KINDS);
  const optionList2 = normalizeOptionList(_0x108510.controlTypeOptions, CONTROL_TYPES);
  const controlType = normalizeControlType(_0x108510.controlType);
  const componentKind = normalizeComponentKind(_0x21d157?.componentKind, _0x108510.componentKind || defaultComponentKind);
  let _0x1c3241 = _0x108510.componentKindLocked === true ? _0x108510.componentKind : pickAllowedValue(componentKind, optionList.length ? optionList : [componentKind], _0x108510.componentKind || defaultComponentKind);
  const controlType2 = normalizeControlType(_0x21d157?.controlType, controlType);
  let _0x287736 = _0x1c3241 === "prompt" ? "prompt" : _0x108510.controlTypeLocked === true ? controlType : pickAllowedValue(controlType2, optionList2.length ? optionList2 : [controlType], controlType);
  if (_0x287736 === "prompt" && !_0x108510.componentKindLocked && optionList.includes("prompt")) {
    _0x1c3241 = "prompt";
  }
  return {
    label: normalizeText(_0x21d157?.label, _0xb35ebc),
    description: normalizeText(_0x21d157?.description, _0x502a8b.description || _0xb35ebc),
    componentKind: _0x1c3241,
    componentKindLocked: _0x108510.componentKindLocked === true,
    componentKindOptions: optionList.length ? optionList : [_0x1c3241],
    controlType: _0x287736,
    controlTypeLocked: _0x108510.controlTypeLocked === true,
    controlTypeOptions: optionList2,
    inputOrder: normalizeOrderValue(_0x21d157?.inputOrder, _0x502a8b.index),
    homeParamOrder: normalizeOrderValue(_0x21d157?.homeParamOrder, _0x502a8b.index),
    advancedParamOrder: normalizeOrderValue(_0x21d157?.advancedParamOrder, _0x502a8b.index),
    previewPlacement: normalizePreviewPlacement(_0x21d157?.previewPlacement),
    defaultValue: normalizeDefaultValueForControl(_0x287736, _0x21d157?.defaultValue === undefined ? _0x502a8b.fieldValue : _0x21d157.defaultValue)
  };
}
function buildComponentOverrideMap(_0x276d7b = []) {
  const map = new Map();
  if (!Array.isArray(_0x276d7b)) {
    return map;
  }
  _0x276d7b.forEach(_0x3cd6ad => {
    const _0x22c70e = Number(_0x3cd6ad?.index);
    if (!Number.isInteger(_0x22c70e) || _0x22c70e < 0) {
      return;
    }
    map.set(_0x22c70e, _0x3cd6ad);
  });
  return map;
}
function buildManifestParts(_0x2662da, _0x43b9df, _0xe95861 = [], _0x119407 = {}) {
  const _0x55042e = [];
  const _0x44dda9 = [{
    ...INSTANCE_FIELD,
    defaultValue: normalizeInstanceType(_0x2662da.body?.instanceType)
  }];
  const _0x4f4bc3 = [];
  let _0x281ab0 = false;
  let _0x4ae3e6 = "";
  const componentOverrideMap = buildComponentOverrideMap(_0xe95861);
  const _0x5c53ce = _0x2662da.nodeInfoList.map(normalizeNodeInfoItem).filter(Boolean).map((_0x2af1d4, _0x49f744) => {
    const labelFromDescription = createLabelFromDescription(_0x2af1d4.description, _0x2af1d4.fieldName, _0x2af1d4.fieldName);
    return {
      item: _0x2af1d4,
      index: _0x49f744,
      component: normalizeComponentOverride(componentOverrideMap.get(_0x2af1d4.index), _0x2af1d4, labelFromDescription)
    };
  });
  const set = new Set(_0x5c53ce.filter(({
    component: _0x109aad
  }) => _0x109aad.componentKind === "param" && _0x109aad.previewPlacement === "home").sort((_0x310f93, _0x55f09c) => {
    const _0x2a4382 = normalizeOrderValue(_0x310f93.component.homeParamOrder, _0x310f93.item.index) - normalizeOrderValue(_0x55f09c.component.homeParamOrder, _0x55f09c.item.index);
    if (_0x2a4382 !== 0) {
      return _0x2a4382;
    }
    return _0x310f93.index - _0x55f09c.index;
  }).slice(0, RH_AI_APP_FOOTER_PARAM_LIMIT).map(({
    item: _0x5ef85c
  }) => _0x5ef85c.index));
  _0x5c53ce.forEach(({
    item: _0x5904a8,
    index: _0x50b896,
    component: _0x5a4d7c
  }) => {
    const label = _0x5a4d7c.label;
    const description = _0x5a4d7c.description || _0x5904a8.description || label;
    const componentKind = _0x5a4d7c.componentKind;
    if (MEDIA_FIELD_KINDS.has(componentKind)) {
      const slotId = createSlotId(componentKind, _0x5904a8, _0x50b896);
      _0x55042e.push({
        id: slotId,
        kind: componentKind,
        label: label,
        description: description,
        required: true,
        displayOrder: _0x5a4d7c.inputOrder,
        customAiAppComponentIndex: _0x5904a8.index,
        rhAiAppComponentIndex: _0x5904a8.index
      });
      _0x4f4bc3.push({
        nodeId: _0x5904a8.nodeId,
        fieldName: _0x5904a8.fieldName,
        source: componentKind + "Input",
        field: slotId,
        slot: slotId,
        urlField: slotId,
        required: true,
        missingMessage: "请接入" + label,
        description: description
      });
      return;
    }
    if (componentKind === "prompt") {
      _0x281ab0 = true;
      if (!_0x4ae3e6) {
        _0x4ae3e6 = normalizeText(componentOverrideMap.get(_0x5904a8.index)?.description || _0x5904a8.description);
      }
      _0x4f4bc3.push({
        nodeId: _0x5904a8.nodeId,
        fieldName: _0x5904a8.fieldName,
        source: "prompt",
        defaultValue: _0x5a4d7c.defaultValue,
        description: description || "提示词"
      });
      return;
    }
    const paramFieldId = createParamFieldId(_0x5904a8, _0x50b896);
    const controlType = normalizeControlType(_0x5a4d7c.controlType);
    const uiSchemaTypeForControl = getUiSchemaTypeForControl(controlType);
    const defaultValueForControl = normalizeDefaultValueForControl(controlType, _0x5a4d7c.defaultValue);
    const nodeTransformForControl = getNodeTransformForControl(controlType);
    const _0x223dca = _0x5a4d7c.previewPlacement === "home" && set.has(_0x5904a8.index);
    _0x44dda9.push({
      id: paramFieldId,
      type: uiSchemaTypeForControl,
      placement: _0x223dca ? "mode" : "advanced",
      ...(_0x223dca ? {
        variant: "rhAiAppFooterParam",
        displayOrder: _0x5a4d7c.homeParamOrder
      } : {
        displayOrder: _0x5a4d7c.advancedParamOrder
      }),
      label: label,
      defaultValue: defaultValueForControl,
      description: description,
      ...(controlType === "select" ? {
        options: getRunningHubFieldOptions(_0x5904a8)
      } : {}),
      customAiAppComponentIndex: _0x5904a8.index,
      rhAiAppComponentIndex: _0x5904a8.index,
      ...(uiSchemaTypeForControl === "stepper" ? {
        step: controlType === "float" ? getFloatStep(defaultValueForControl) : 1,
        ...(controlType === "float" ? {
          valueType: "float"
        } : {})
      } : {})
    });
    _0x4f4bc3.push({
      nodeId: _0x5904a8.nodeId,
      fieldName: _0x5904a8.fieldName,
      source: "param",
      field: paramFieldId,
      defaultValue: defaultValueForControl,
      ...(nodeTransformForControl ? {
        transform: nodeTransformForControl
      } : {}),
      description: description
    });
  });
  const inputSlotCounts = buildInputSlotCounts(_0x55042e);
  const _0x218e2f = Array.from(new Set([...(_0x281ab0 ? ["text"] : []), ..._0x55042e.map(_0x2cd150 => _0x2cd150.kind)]));
  const _0x5ad441 = _0x55042e.map((_0x4ed5d7, _0x45b331) => ({
    ..._0x4ed5d7,
    _sourceOrder: _0x45b331
  })).sort((_0xcf2c1c, _0x37a160) => {
    const _0xe71ae1 = normalizeOrderValue(_0xcf2c1c.displayOrder, _0xcf2c1c._sourceOrder) - normalizeOrderValue(_0x37a160.displayOrder, _0x37a160._sourceOrder);
    if (_0xe71ae1 !== 0) {
      return _0xe71ae1;
    }
    return _0xcf2c1c._sourceOrder - _0x37a160._sourceOrder;
  }).map(({
    _sourceOrder: _0x1c9dec,
    ..._0x109ffb
  }, _0x3f3cbd) => ({
    ..._0x109ffb,
    displayOrder: _0x3f3cbd
  }));
  const _0x2da743 = [_0x44dda9[0], ..._0x44dda9.slice(1).sort((_0x414810, _0x51473a) => {
    const _0x4cd73e = String(_0x414810?.placement || "").localeCompare(String(_0x51473a?.placement || ""));
    if (_0x4cd73e !== 0) {
      return _0x4cd73e;
    }
    return normalizeOrderValue(_0x414810?.displayOrder, Number.MAX_SAFE_INTEGER) - normalizeOrderValue(_0x51473a?.displayOrder, Number.MAX_SAFE_INTEGER);
  })];
  const text = normalizeText(_0x119407.promptHelpTooltip);
  return {
    fixedSlots: _0x5ad441,
    uiFields: _0x2da743,
    nodeInfoList: _0x4f4bc3,
    inputSlots: {
      allowedKinds: _0x218e2f.slice(),
      minByKind: {
        ...inputSlotCounts
      },
      maxByKind: {
        ...inputSlotCounts
      },
      fixedSlots: _0x5ad441
    },
    capabilities: {
      inputKinds: _0x218e2f.slice(),
      outputType: _0x43b9df,
      fixedAssetSlots: _0x5ad441.map(_0x1cb2d0 => _0x1cb2d0.id)
    },
    help: text || _0x4ae3e6 ? {
      tooltip: text || _0x4ae3e6
    } : null,
    prompt: {
      emptyPolicy: "allow",
      visible: _0x281ab0
    }
  };
}
export function buildRunningHubAiAppManifestBundle({
  input: _0x4b9175,
  appId = "",
  kind = "image",
  components = [],
  displayName = RH_AI_APP_DISPLAY_NAME,
  description = "",
  promptHelpTooltip = "",
  appKey = ""
} = {}) {
  const runningHubAiAppInput = parseRunningHubAiAppInput(_0x4b9175, {
    appId: appId
  });
  const outputKind = normalizeOutputKind(kind);
  const text = normalizeText(displayName, RH_AI_APP_DISPLAY_NAME);
  const text3 = normalizeText(description) || "RunningHub AI App " + runningHubAiAppInput.appId;
  const text2 = normalizeText(promptHelpTooltip);
  const stableHash = createStableHash(JSON.stringify({
    appId: runningHubAiAppInput.appId,
    appKey: normalizeText(appKey),
    ...(runningHubAiAppInput.body.providerProfileId ? {
      providerProfileId: runningHubAiAppInput.body.providerProfileId
    } : {}),
    kind: outputKind,
    description: text3,
    promptHelpTooltip: text2,
    nodeInfoList: runningHubAiAppInput.nodeInfoList,
    components: components
  }));
  const _0x23b75d = "runninghub/ai-app-" + outputKind + "-" + runningHubAiAppInput.appId + "-" + stableHash;
  const _0x3d86ee = "runninghub.workflow." + outputKind + ".ai-app-" + runningHubAiAppInput.appId + "-" + stableHash + ".v1";
  const manifestParts = buildManifestParts(runningHubAiAppInput, outputKind, components, {
    promptHelpTooltip: text2
  });
  return buildManifestDraftBundle({
    sourceId: "runninghub-ai-app:" + outputKind + ":" + runningHubAiAppInput.appId + ":" + stableHash,
    modelId: _0x23b75d,
    executionId: _0x3d86ee,
    provider: "runninghubwf",
    adapterType: "workflow",
    kind: outputKind,
    outputType: outputKind,
    displayName: text,
    description: text3,
    icon: "images/RH.png",
    vip: true,
    appId: runningHubAiAppInput.appId,
    submitMode: "openapi-v2-ai-app",
    queryMode: "openapi-v2-query",
    mapping: {
      nodeInfoList: manifestParts.nodeInfoList
    },
    instanceType: {
      field: "rhInstanceType",
      defaultValue: normalizeInstanceType(runningHubAiAppInput.body?.instanceType)
    },
    uiFields: manifestParts.uiFields,
    inputSlots: manifestParts.inputSlots,
    help: manifestParts.help,
    prompt: manifestParts.prompt,
    modelExtensions: {
      ...buildRunningHubCustomAppExtensions(outputKind, runningHubAiAppInput.appId, text, appKey, text3),
      ...(runningHubAiAppInput.body.providerProfileId ? {
        providerProfiles: [runningHubAiAppInput.body.providerProfileId]
      } : {})
    },
    result: buildResultConfig(outputKind)
  });
}
export function summarizeRunningHubAiAppBundle(_0xaaa76a) {
  const _0x1867c7 = _0xaaa76a?.models?.[0] || {};
  const _0x5a6904 = _0xaaa76a?.executions?.[0] || {};
  const _0x3dedbb = Array.isArray(_0x1867c7?.inputSlots?.fixedSlots) ? _0x1867c7.inputSlots.fixedSlots : [];
  const _0x3e24c7 = Array.isArray(_0x1867c7?.uiSchema?.fields) ? _0x1867c7.uiSchema.fields : [];
  return {
    appId: _0x5a6904.appId || _0x5a6904.workflowId || "",
    kind: _0x1867c7.kind || _0x5a6904.kind || "",
    modelId: _0x1867c7.modelId || "",
    displayName: _0x1867c7.displayName || "",
    slotCount: _0x3dedbb.length,
    paramCount: _0x3e24c7.filter(_0x1347c9 => _0x1347c9?.id !== "rhInstanceType").length,
    slots: _0x3dedbb.map(_0x29d572 => ({
      id: _0x29d572.id,
      kind: _0x29d572.kind,
      label: _0x29d572.label || _0x29d572.id,
      required: _0x29d572.required === true
    })),
    params: _0x3e24c7.filter(_0x1b5a88 => _0x1b5a88?.id !== "rhInstanceType").map(_0x4fa378 => ({
      id: _0x4fa378.id,
      label: _0x4fa378.label || _0x4fa378.id,
      type: _0x4fa378.type || "text",
      placement: _0x4fa378.placement || "advanced",
      variant: _0x4fa378.variant || ""
    }))
  };
}
