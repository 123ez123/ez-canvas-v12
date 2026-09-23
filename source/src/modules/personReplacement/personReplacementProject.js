import { normalizeSmartClipFps, normalizeSmartClipMode } from "../../services/smartClipJobService.js";
import { resolveModelProvider } from "../../manifests/index.js";
import { buildModelProviderProfileSelectionPatch } from "../modelProviderProfileSelection.js";
import { RH_VIDEO_V54_MODEL_ID } from "../../manifests/video/runninghub/runningHubVideoV54Manifest.js";
import { RH_VIDEO_ANIMATE2_V1_MODEL_ID } from "../../manifests/video/runninghub/runningHubVideoAnimate2V1Manifest.js";
import { RH_VIDEO_BERNINI_V1_MODEL_ID } from "../../manifests/video/runninghub/runningHubVideoBerniniV1Manifest.js";
import { RH_VIDEO_HAILUO_H3_EDIT_V1_MODEL_ID } from "../../manifests/video/runninghub/runningHubVideoHailuoH3EditV1Manifest.js";
import { RH_VIDEO_SCAIL2_V1_MODEL_ID, RH_VIDEO_SCAIL_V2_MODEL_ID } from "../../manifests/video/runninghub/runningHubVideoScail2V1Manifest.js";
import { normalizePersonReplacementVoiceSeparationsBySourceId } from "./personReplacementVoiceSeparationState.js";
import { normalizeLocalPath } from "../../utils/localMediaPath.js";
import { normalizePersonReplacementPromptMode } from "./personReplacementPromptMode.js";
import { assignPersonReplacementPromptIndexes, formatPersonReplacementPersonLabel } from "./personReplacementPromptIdentity.js";
export { formatPersonReplacementPersonLabel };
export const PERSON_REPLACEMENT_SCHEMA_VERSION = 7;
export const PERSON_REPLACEMENT_DEFAULT_IMAGE_MODEL_ID = "apimart/gpt-image-2";
export const PERSON_REPLACEMENT_DEFAULT_VIDEO_MODEL_ID = RH_VIDEO_SCAIL2_V1_MODEL_ID;
export const PERSON_REPLACEMENT_DEFAULT_VIDEO_PROMPT = "保持源视频动作、镜头和构图，使用参考图中的人物形象替换对应人物。";
export const PERSON_REPLACEMENT_VIDEO_INPUT_MODE_FIRST_FRAME = "first-frame";
export const PERSON_REPLACEMENT_VIDEO_INPUT_MODE_CHARACTER_REFERENCE = "character-reference";
export const PERSON_REPLACEMENT_VIDEO_INPUT_MODES = Object.freeze([PERSON_REPLACEMENT_VIDEO_INPUT_MODE_FIRST_FRAME, PERSON_REPLACEMENT_VIDEO_INPUT_MODE_CHARACTER_REFERENCE]);
export const PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_REPLACEMENT_IMAGE = "replacement-image";
export const PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_CHARACTER_IMAGE = "character-reference";
export const PERSON_REPLACEMENT_VIDEO_MODEL_IDS = Object.freeze([RH_VIDEO_V54_MODEL_ID, RH_VIDEO_ANIMATE2_V1_MODEL_ID, RH_VIDEO_BERNINI_V1_MODEL_ID, RH_VIDEO_HAILUO_H3_EDIT_V1_MODEL_ID, RH_VIDEO_SCAIL2_V1_MODEL_ID, RH_VIDEO_SCAIL_V2_MODEL_ID]);
const PERSON_REPLACEMENT_VIDEO_PARAMETER_POLICIES = Object.freeze({
  [RH_VIDEO_V54_MODEL_ID]: Object.freeze({
    [PERSON_REPLACEMENT_VIDEO_INPUT_MODE_FIRST_FRAME]: Object.freeze({
      defaultParams: Object.freeze({
        rhSubtractSubject: false
      }),
      transitionParams: Object.freeze({
        rhSubtractSubject: false
      })
    }),
    [PERSON_REPLACEMENT_VIDEO_INPUT_MODE_CHARACTER_REFERENCE]: Object.freeze({
      transitionParams: Object.freeze({
        rhSubtractSubject: true
      })
    })
  }),
  [RH_VIDEO_SCAIL2_V1_MODEL_ID]: Object.freeze({
    [PERSON_REPLACEMENT_VIDEO_INPUT_MODE_FIRST_FRAME]: Object.freeze({
      defaultParams: Object.freeze({
        rhScail2ReplaceSubject: false
      }),
      transitionParams: Object.freeze({
        rhScail2ReplaceSubject: false
      })
    }),
    [PERSON_REPLACEMENT_VIDEO_INPUT_MODE_CHARACTER_REFERENCE]: Object.freeze({
      forcedParams: Object.freeze({
        rhScail2ReplaceSubject: true
      }),
      lockedFields: Object.freeze(["rhScail2ReplaceSubject"])
    })
  }),
  [RH_VIDEO_SCAIL_V2_MODEL_ID]: Object.freeze({
    [PERSON_REPLACEMENT_VIDEO_INPUT_MODE_FIRST_FRAME]: Object.freeze({
      defaultParams: Object.freeze({
        rhScail2ReplaceSubject: false
      }),
      transitionParams: Object.freeze({
        rhScail2ReplaceSubject: false
      })
    }),
    [PERSON_REPLACEMENT_VIDEO_INPUT_MODE_CHARACTER_REFERENCE]: Object.freeze({
      forcedParams: Object.freeze({
        rhScail2ReplaceSubject: true
      }),
      lockedFields: Object.freeze(["rhScail2ReplaceSubject"])
    })
  })
});
export const PERSON_REPLACEMENT_PROJECT_STATUSES = Object.freeze(["draft", "analyzing", "character_mapping", "shot_review", "ready", "generating", "composing", "completed"]);
export const PERSON_REPLACEMENT_ORIENTATIONS = Object.freeze(["front", "back", "side", "left_profile", "right_profile", "three_quarter_left", "three_quarter_right", "over_shoulder_left", "over_shoulder_right", "unknown"]);
export const PERSON_REPLACEMENT_SCOPES = Object.freeze(["full-person", "visible-part", "clothing", "arm-hand", "face-hair", "feet"]);
export const PERSON_REPLACEMENT_DEFAULT_SCOPE = "full-person";
const PERSON_REPLACEMENT_SCOPE_LABELS = Object.freeze({
  "full-person": "完整人物",
  "visible-part": "仅可见部分",
  clothing: "衣服",
  "arm-hand": "手臂手部",
  "face-hair": "脸发",
  feet: "脚部"
});
export function isGeneratedPersonReplacementLabel(_0x1911a4) {
  return /^人物(?:[A-Z]+|\d+)$/u.test(normalizeText(_0x1911a4));
}
const STATUS_INDEX = new Map(PERSON_REPLACEMENT_PROJECT_STATUSES.map((_0x60b4db, _0x4e6333) => [_0x60b4db, _0x4e6333]));
const ORIENTATION_SET = new Set(PERSON_REPLACEMENT_ORIENTATIONS);
const REPLACEMENT_SCOPE_SET = new Set(PERSON_REPLACEMENT_SCOPES);
const AUDIO_TRACKS = new Set(["original", "replacement"]);
const IDENTITY_REVIEW_STATUSES = new Set(["auto", "needs_review", "confirmed"]);
const IDENTITY_METHODS = new Set(["osnet", "manual", "fallback", "unassigned"]);
function normalizeText(_0x5c3bfe) {
  return String(_0x5c3bfe ?? "").trim();
}
export function normalizePersonReplacementScope(_0x29f254) {
  const text = normalizeText(_0x29f254);
  if (REPLACEMENT_SCOPE_SET.has(text)) {
    return text;
  } else {
    return PERSON_REPLACEMENT_DEFAULT_SCOPE;
  }
}
export function formatPersonReplacementScopeLabel(_0x6c6d68) {
  return PERSON_REPLACEMENT_SCOPE_LABELS[normalizePersonReplacementScope(_0x6c6d68)];
}
export function resolvePersonReplacementVideoModelId(_0x35b49f) {
  const text = normalizeText(_0x35b49f);
  if (PERSON_REPLACEMENT_VIDEO_MODEL_IDS.includes(text)) {
    return text;
  } else {
    return PERSON_REPLACEMENT_DEFAULT_VIDEO_MODEL_ID;
  }
}
export function resolvePersonReplacementVideoGenerationFps(_0x1385c0 = {}) {
  if (_0x1385c0?.processingMode === "skip") {
    return 24;
  }
  return normalizeSmartClipFps(_0x1385c0?.smartClipFps);
}
export function normalizePersonReplacementVideoInputMode(_0x2554a8) {
  const text = normalizeText(_0x2554a8);
  if (PERSON_REPLACEMENT_VIDEO_INPUT_MODES.includes(text)) {
    return text;
  } else {
    return PERSON_REPLACEMENT_VIDEO_INPUT_MODE_FIRST_FRAME;
  }
}
function normalizePlainObject(_0x3e3776) {
  if (_0x3e3776 && typeof _0x3e3776 === "object" && !Array.isArray(_0x3e3776)) {
    return {
      ..._0x3e3776
    };
  } else {
    return {};
  }
}
export function resolvePersonReplacementVideoParameterPolicy({
  modelId = PERSON_REPLACEMENT_DEFAULT_VIDEO_MODEL_ID,
  inputMode = PERSON_REPLACEMENT_VIDEO_INPUT_MODE_FIRST_FRAME,
  generationParams = {},
  resetModeDefaults = false
} = {}) {
  const personReplacementVideoModelId = resolvePersonReplacementVideoModelId(modelId);
  const personReplacementVideoInputMode = normalizePersonReplacementVideoInputMode(inputMode);
  const _0x15c95f = PERSON_REPLACEMENT_VIDEO_PARAMETER_POLICIES[personReplacementVideoModelId]?.[personReplacementVideoInputMode] || {};
  const _0x382a2a = {
    ...normalizePlainObject(_0x15c95f.defaultParams),
    ...normalizePlainObject(generationParams),
    ...(resetModeDefaults ? normalizePlainObject(_0x15c95f.transitionParams) : {}),
    ...normalizePlainObject(_0x15c95f.forcedParams)
  };
  const _0x433673 = {};
  (Array.isArray(_0x15c95f.lockedFields) ? _0x15c95f.lockedFields : []).forEach(_0x44cd4c => {
    const text = normalizeText(_0x44cd4c);
    if (text) {
      _0x433673[text] = {
        disabled: true
      };
    }
  });
  return {
    modelId: personReplacementVideoModelId,
    inputMode: personReplacementVideoInputMode,
    generationParams: _0x382a2a,
    uiSchemaFieldState: _0x433673
  };
}
function normalizeParamsByModel(_0x1f4aeb) {
  const plainObject = normalizePlainObject(_0x1f4aeb);
  return Object.fromEntries(Object.entries(plainObject).map(([_0x1dec5a, _0x383f63]) => [normalizeText(_0x1dec5a), normalizePlainObject(_0x383f63)]).filter(([_0x56b185]) => _0x56b185));
}
function firstDefined(..._0xe5a454) {
  return _0xe5a454.find(_0x4e5a7d => _0x4e5a7d !== undefined && _0x4e5a7d !== null);
}
function toArray(_0x58f6df) {
  if (Array.isArray(_0x58f6df)) {
    return _0x58f6df;
  }
  if (_0x58f6df && typeof _0x58f6df === "object") {
    return [_0x58f6df];
  } else {
    return [];
  }
}
function normalizeNonNegativeNumber(_0x4aa656, _0x817e35 = 0) {
  const _0x3f7db9 = Number(_0x4aa656);
  if (Number.isFinite(_0x3f7db9) && _0x3f7db9 >= 0) {
    return _0x3f7db9;
  } else {
    return _0x817e35;
  }
}
function normalizeConfidence(_0x558e6c) {
  const _0x57fe8c = Number(_0x558e6c);
  if (!Number.isFinite(_0x57fe8c)) {
    return 0;
  }
  const _0x2e9594 = _0x57fe8c > 1 && _0x57fe8c <= 100 ? _0x57fe8c / 100 : _0x57fe8c;
  return Math.max(0, Math.min(1, _0x2e9594));
}
function normalizeStringArray(_0x5ca311) {
  const _0x4d0ec0 = [];
  const set = new Set();
  toArray(_0x5ca311).forEach(_0x3d2dd5 => {
    const text = normalizeText(_0x3d2dd5);
    if (!text || set.has(text)) {
      return;
    }
    set.add(text);
    _0x4d0ec0.push(text);
  });
  return _0x4d0ec0;
}
function normalizeImageRefs(_0x599082) {
  const _0x5f3ed5 = [];
  const set = new Set();
  const _0x1f2c73 = Array.isArray(_0x599082) ? _0x599082 : _0x599082 === undefined || _0x599082 === null ? [] : [_0x599082];
  _0x1f2c73.forEach(_0x67d301 => {
    const text = normalizeText(_0x67d301 && typeof _0x67d301 === "object" ? firstDefined(_0x67d301.ref, _0x67d301.id, _0x67d301.assetRef, _0x67d301.url, _0x67d301.path) : _0x67d301);
    if (!text || set.has(text)) {
      return;
    }
    set.add(text);
    _0x5f3ed5.push(text);
  });
  return _0x5f3ed5;
}
function parseJsonLike(_0x53e2d9) {
  if (typeof _0x53e2d9 !== "string") {
    return _0x53e2d9;
  }
  const _0x585b1d = _0x53e2d9.trim();
  if (!_0x585b1d) {
    return {};
  }
  const _0x2444d8 = _0x585b1d.replace(/^```(?:json)?\s*/iu, "").replace(/\s*```$/u, "").trim();
  try {
    return JSON.parse(_0x2444d8);
  } catch {
    const _0x355b09 = Math.min(...[_0x2444d8.indexOf("{"), _0x2444d8.indexOf("[")].filter(_0x316ff4 => _0x316ff4 >= 0));
    const _0x3d6f61 = _0x2444d8.lastIndexOf("}");
    const _0x45b951 = _0x2444d8.lastIndexOf("]");
    const _0x162157 = Math.max(_0x3d6f61, _0x45b951);
    if (Number.isFinite(_0x355b09) && _0x355b09 >= 0 && _0x162157 > _0x355b09) {
      try {
        return JSON.parse(_0x2444d8.slice(_0x355b09, _0x162157 + 1));
      } catch {
        return {};
      }
    }
    return {};
  }
}
function unwrapAiAnalysis(_0x95c23d) {
  let jsonLike = parseJsonLike(_0x95c23d);
  for (let _0x360dd4 = 0; _0x360dd4 < 5; _0x360dd4 += 1) {
    if (!jsonLike || typeof jsonLike !== "object" || Array.isArray(jsonLike)) {
      break;
    }
    const _0x183088 = firstDefined(jsonLike.analysis, jsonLike.result, jsonLike.output, jsonLike.data, jsonLike.response);
    if (_0x183088 === undefined || _0x183088 === jsonLike) {
      break;
    }
    jsonLike = parseJsonLike(_0x183088);
  }
  return jsonLike;
}
const ORIENTATION_ALIASES = new Map([["front", "front"], ["frontal", "front"], ["正面", "front"], ["正脸", "front"], ["面向镜头", "front"], ["back", "back"], ["back_facing", "back"], ["rear", "back"], ["背面", "back"], ["背身", "back"], ["背对镜头", "back"], ["side", "side"], ["profile", "side"], ["侧面", "side"], ["侧身", "side"], ["left_profile", "left_profile"], ["profile_left", "left_profile"], ["左侧面", "left_profile"], ["左侧脸", "left_profile"], ["right_profile", "right_profile"], ["profile_right", "right_profile"], ["右侧面", "right_profile"], ["右侧脸", "right_profile"], ["three_quarter_left", "three_quarter_left"], ["3_4_left", "three_quarter_left"], ["左三分之四", "three_quarter_left"], ["左前侧", "three_quarter_left"], ["three_quarter_right", "three_quarter_right"], ["3_4_right", "three_quarter_right"], ["右三分之四", "three_quarter_right"], ["右前侧", "three_quarter_right"], ["over_shoulder_left", "over_shoulder_left"], ["over_the_shoulder_left", "over_shoulder_left"], ["左侧过肩", "over_shoulder_left"], ["左过肩", "over_shoulder_left"], ["over_shoulder_right", "over_shoulder_right"], ["over_the_shoulder_right", "over_shoulder_right"], ["右侧过肩", "over_shoulder_right"], ["右过肩", "over_shoulder_right"], ["unknown", "unknown"], ["未知", "unknown"]]);
export function normalizePersonReplacementOrientation(_0x49fcf7) {
  const _0x24ff54 = normalizeText(_0x49fcf7).toLowerCase();
  if (!_0x24ff54) {
    return "unknown";
  }
  const _0x92e1d2 = _0x24ff54.replace(/[\s/-]+/gu, "_");
  if (ORIENTATION_SET.has(_0x92e1d2)) {
    return _0x92e1d2;
  }
  if (ORIENTATION_ALIASES.has(_0x92e1d2)) {
    return ORIENTATION_ALIASES.get(_0x92e1d2);
  }
  if (/过肩|over.*shoulder/iu.test(_0x24ff54)) {
    if (/左|left/iu.test(_0x24ff54)) {
      return "over_shoulder_left";
    }
    if (/右|right/iu.test(_0x24ff54)) {
      return "over_shoulder_right";
    }
  }
  if (/背|back|rear/iu.test(_0x24ff54)) {
    return "back";
  }
  if (/正|front/iu.test(_0x24ff54)) {
    return "front";
  }
  if (/左.*(?:侧|profile)|(?:left).*profile/iu.test(_0x24ff54)) {
    return "left_profile";
  }
  if (/右.*(?:侧|profile)|(?:right).*profile/iu.test(_0x24ff54)) {
    return "right_profile";
  }
  if (/侧|side|profile/iu.test(_0x24ff54)) {
    return "side";
  }
  return "unknown";
}
function normalizeHorizontal(_0x4fc934) {
  const _0x4c24e5 = normalizeText(_0x4fc934).toLowerCase();
  if (/左|left/iu.test(_0x4c24e5)) {
    return "left";
  }
  if (/右|right/iu.test(_0x4c24e5)) {
    return "right";
  }
  if (/中|center|centre|middle/iu.test(_0x4c24e5)) {
    return "center";
  }
  return "unknown";
}
function normalizeDepth(_0x1b49ec) {
  const _0xa0a99e = normalizeText(_0x1b49ec).toLowerCase();
  if (/前景|foreground|near|close/iu.test(_0xa0a99e)) {
    return "foreground";
  }
  if (/后景|背景|background|far/iu.test(_0xa0a99e)) {
    return "background";
  }
  if (/中景|midground|middle/iu.test(_0xa0a99e)) {
    return "midground";
  }
  return "unknown";
}
function normalizeOcclusion(response_5952ed) {
  if (response_5952ed === true) {
    return "partial";
  }
  if (response_5952ed === false) {
    return "none";
  }
  const _0x3e3d35 = normalizeText(response_5952ed && typeof response_5952ed === "object" ? firstDefined(response_5952ed.level, response_5952ed.type, response_5952ed.status) : response_5952ed).toLowerCase();
  if (/heavy|severe|large|大面积|严重|高度/iu.test(_0x3e3d35)) {
    return "heavy";
  }
  if (/partial|partly|medium|局部|部分|遮挡/iu.test(_0x3e3d35)) {
    return "partial";
  }
  return "none";
}
function normalizeBoundingBox(node, node2 = {}) {
  if (!node) {
    return null;
  }
  let _0x5f3d84;
  let _0x194f1b;
  let _0x4d25e7;
  let _0x128173;
  if (Array.isArray(node)) {
    [_0x5f3d84, _0x194f1b, _0x4d25e7, _0x128173] = node;
  } else if (typeof node === "object") {
    _0x5f3d84 = firstDefined(node.x, node.left, node.xmin, node.xMin);
    _0x194f1b = firstDefined(node.y, node.top, node.ymin, node.yMin);
    _0x4d25e7 = firstDefined(node.width, node.w);
    _0x128173 = firstDefined(node.height, node.h);
    const _0x1b5e6a = firstDefined(node.right, node.xmax, node.xMax);
    const _0x580df7 = firstDefined(node.bottom, node.ymax, node.yMax);
    if (_0x4d25e7 === undefined && _0x1b5e6a !== undefined) {
      _0x4d25e7 = Number(_0x1b5e6a) - Number(_0x5f3d84);
    }
    if (_0x128173 === undefined && _0x580df7 !== undefined) {
      _0x128173 = Number(_0x580df7) - Number(_0x194f1b);
    }
  }
  const _0x266bc9 = [_0x5f3d84, _0x194f1b, _0x4d25e7, _0x128173].map(Number);
  if (_0x266bc9.some(_0x26805e => !Number.isFinite(_0x26805e))) {
    return null;
  }
  let [_0x2efabb, _0x2007b0, _0x250c85, _0x457235] = _0x266bc9;
  const _0x453a6a = Number(firstDefined(node2.width, node2.frameWidth, node2.imageWidth));
  const _0x53276b = Number(firstDefined(node2.height, node2.frameHeight, node2.imageHeight));
  if (_0x453a6a > 0 && _0x53276b > 0 && _0x266bc9.some(_0x662cba => _0x662cba > 1)) {
    _0x2efabb /= _0x453a6a;
    _0x250c85 /= _0x453a6a;
    _0x2007b0 /= _0x53276b;
    _0x457235 /= _0x53276b;
  } else if (_0x266bc9.every(_0x9c90a0 => _0x9c90a0 >= 0 && _0x9c90a0 <= 100) && _0x266bc9.some(_0x114254 => _0x114254 > 1)) {
    _0x2efabb /= 100;
    _0x2007b0 /= 100;
    _0x250c85 /= 100;
    _0x457235 /= 100;
  }
  return {
    x: Math.max(0, Math.min(1, _0x2efabb)),
    y: Math.max(0, Math.min(1, _0x2007b0)),
    width: Math.max(0, Math.min(1 - Math.max(0, _0x2efabb), _0x250c85)),
    height: Math.max(0, Math.min(1 - Math.max(0, _0x2007b0), _0x457235))
  };
}
function inferHorizontal(_0x22b9a1) {
  if (!_0x22b9a1) {
    return "unknown";
  }
  const _0x3fdb02 = _0x22b9a1.x + _0x22b9a1.width / 2;
  if (_0x3fdb02 < 0.4) {
    return "left";
  }
  if (_0x3fdb02 > 0.6) {
    return "right";
  }
  return "center";
}
function normalizeAnalysisStatus(_0x5066b0, _0x27f86f = "pending") {
  const _0x372736 = normalizeText(_0x5066b0).toLowerCase();
  if (["pending", "running", "succeeded", "failed", "needs_review"].includes(_0x372736)) {
    return _0x372736;
  } else {
    return _0x27f86f;
  }
}
function normalizeGenerationStatus(_0x472174) {
  const _0x11bc46 = normalizeText(_0x472174).toLowerCase();
  if (["pending", "queued", "submitting", "running", "succeeded", "failed", "cancelled", "needs_review"].includes(_0x11bc46)) {
    return _0x11bc46;
  } else {
    return "pending";
  }
}
function normalizeMaterializationStatus(_0x3a41e1, _0x4f518d = false) {
  const _0x46057a = normalizeText(_0x3a41e1).toLowerCase();
  if (["pending", "running", "succeeded", "failed"].includes(_0x46057a)) {
    return _0x46057a;
  }
  if (_0x4f518d) {
    return "succeeded";
  } else {
    return "pending";
  }
}
export function normalizePersonReplacementPerson(_0x58ca25 = {}, {
  shotId = "shot-1",
  index = 0,
  frame = {}
} = {}) {
  const boundingBox = normalizeBoundingBox(firstDefined(_0x58ca25.bbox, _0x58ca25.box, _0x58ca25.boundingBox, _0x58ca25.bounding_box, _0x58ca25.region, _0x58ca25.locator?.bbox), frame);
  const horizontal = normalizeHorizontal(firstDefined(_0x58ca25.horizontal, _0x58ca25.side, _0x58ca25.position, _0x58ca25.location, _0x58ca25.locator?.horizontal));
  const text = normalizeText(firstDefined(_0x58ca25.sourceCharacterId, _0x58ca25.source_character_id, _0x58ca25.identityId, _0x58ca25.identity_id, _0x58ca25.clusterId, _0x58ca25.cluster_id, _0x58ca25.trackId, _0x58ca25.track_id));
  return {
    id: normalizeText(firstDefined(_0x58ca25.id, _0x58ca25.personId, _0x58ca25.person_id)) || shotId + "-person-" + (index + 1),
    ...(Number.isSafeInteger(_0x58ca25.promptMarkerIndex) && _0x58ca25.promptMarkerIndex >= 0 ? {
      promptMarkerIndex: _0x58ca25.promptMarkerIndex
    } : {}),
    sourceCharacterId: text,
    targetCharacterId: normalizeText(firstDefined(_0x58ca25.targetCharacterId, _0x58ca25.target_character_id)),
    targetAppearanceId: normalizeText(firstDefined(_0x58ca25.targetAppearanceId, _0x58ca25.target_appearance_id)),
    ...(_0x58ca25.projectMappingDisabled === true || _0x58ca25.project_mapping_disabled === true ? {
      projectMappingDisabled: true
    } : {}),
    replacementScope: normalizePersonReplacementScope(firstDefined(_0x58ca25.replacementScope, _0x58ca25.replacement_scope)),
    detectionClass: normalizeText(firstDefined(_0x58ca25.detectionClass, _0x58ca25.detection_class, _0x58ca25.className)) || "person",
    detectionMethod: ["automatic", "manual"].includes(normalizeText(firstDefined(_0x58ca25.detectionMethod, _0x58ca25.detection_method))) ? normalizeText(firstDefined(_0x58ca25.detectionMethod, _0x58ca25.detection_method)) : "automatic",
    label: normalizeText(firstDefined(_0x58ca25.label, _0x58ca25.personLabel, _0x58ca25.name)),
    genderHint: normalizeText(firstDefined(_0x58ca25.genderHint, _0x58ca25.gender, _0x58ca25.perceivedGender, _0x58ca25.sex)),
    locator: {
      horizontal: horizontal === "unknown" ? inferHorizontal(boundingBox) : horizontal,
      depth: normalizeDepth(firstDefined(_0x58ca25.depth, _0x58ca25.layer, _0x58ca25.position, _0x58ca25.location, _0x58ca25.locator?.depth)),
      bbox: boundingBox
    },
    orientation: normalizePersonReplacementOrientation(firstDefined(_0x58ca25.orientation, _0x58ca25.facing, _0x58ca25.direction, _0x58ca25.pose?.orientation)),
    orientationModelId: normalizeText(firstDefined(_0x58ca25.orientationModelId, _0x58ca25.orientation_model_id)),
    identityConfidence: normalizeConfidence(firstDefined(_0x58ca25.identityConfidence, _0x58ca25.identity_confidence, _0x58ca25.characterConfidence, _0x58ca25.character_confidence)),
    detectionConfidence: normalizeConfidence(firstDefined(_0x58ca25.detectionConfidence, _0x58ca25.detection_confidence, _0x58ca25.detectorConfidence, _0x58ca25.detector_confidence)),
    identityMatchSimilarity: normalizeConfidence(firstDefined(_0x58ca25.identityMatchSimilarity, _0x58ca25.matchSimilarity, _0x58ca25.match_similarity)),
    identityReviewStatus: IDENTITY_REVIEW_STATUSES.has(normalizeText(_0x58ca25.identityReviewStatus)) ? normalizeText(_0x58ca25.identityReviewStatus) : firstDefined(_0x58ca25.reviewRequired, _0x58ca25.needsReview, false) ? "needs_review" : "auto",
    identityMethod: IDENTITY_METHODS.has(normalizeText(_0x58ca25.identityMethod)) ? normalizeText(_0x58ca25.identityMethod) : text ? "fallback" : "unassigned",
    identityReviewRequired: Boolean(firstDefined(_0x58ca25.identityReviewRequired, _0x58ca25.reviewRequired, _0x58ca25.needsReview, false)),
    ambiguousIdentityIds: toArray(firstDefined(_0x58ca25.ambiguousIdentityIds, _0x58ca25.ambiguous_identity_ids, [])).map(normalizeText).filter(Boolean),
    orientationConfidence: normalizeConfidence(firstDefined(_0x58ca25.orientationConfidence, _0x58ca25.orientation_confidence, _0x58ca25.facingConfidence, _0x58ca25.facing_confidence)),
    occlusion: normalizeOcclusion(firstDefined(_0x58ca25.occlusion, _0x58ca25.occluded, _0x58ca25.visibility)),
    notes: normalizeText(firstDefined(_0x58ca25.notes, _0x58ca25.note, _0x58ca25.description))
  };
}
function extractPeople(_0x181ea3) {
  return firstDefined(_0x181ea3.people, _0x181ea3.persons, _0x181ea3.characters, _0x181ea3.subjects, _0x181ea3.detections?.people, _0x181ea3.detection?.people, _0x181ea3.人物, []);
}
export function resolvePersonReplacementImageResultRef(asset = {}) {
  if (typeof asset === "string") {
    const text = normalizeText(asset);
    if (normalizeLocalPath(text)) {
      return text;
    } else {
      return "";
    }
  }
  if (!asset || typeof asset !== "object" || Array.isArray(asset)) {
    return "";
  }
  return [asset.originalLocalPath, asset.localPath, asset.sourceUrl, asset.imageUrl, asset.url, asset.resultUrl, asset.localUrl, asset.src, asset.displayLocalPath, asset.displayUrl, asset.ref].map(normalizeText).find(_0xa936d1 => normalizeLocalPath(_0xa936d1)) || "";
}
function normalizePersonReplacementImageResult(payload = {}) {
  if (typeof payload === "string") {
    const personReplacementImageResultRef = resolvePersonReplacementImageResultRef(payload);
    if (personReplacementImageResultRef) {
      return {
        imageUrl: personReplacementImageResultRef
      };
    } else {
      return null;
    }
  }
  if (!payload || typeof payload !== "object" || Array.isArray(payload)) {
    return null;
  }
  const personReplacementImageResultRef = resolvePersonReplacementImageResultRef(payload);
  if (!personReplacementImageResultRef) {
    return null;
  }
  return {
    ...payload,
    ...(payload.originalLocalPath !== undefined ? {
      originalLocalPath: resolvePersonReplacementImageResultRef(payload.originalLocalPath)
    } : {}),
    ...(payload.displayLocalPath !== undefined ? {
      displayLocalPath: resolvePersonReplacementImageResultRef(payload.displayLocalPath)
    } : {}),
    ...(payload.localPath !== undefined ? {
      localPath: resolvePersonReplacementImageResultRef(payload.localPath)
    } : {}),
    ...(payload.imageUrl !== undefined ? {
      imageUrl: resolvePersonReplacementImageResultRef(payload.imageUrl)
    } : {}),
    ...(payload.src !== undefined ? {
      src: resolvePersonReplacementImageResultRef(payload.src)
    } : {}),
    ...(payload.resultUrl !== undefined ? {
      resultUrl: resolvePersonReplacementImageResultRef(payload.resultUrl)
    } : {}),
    ...(payload.localUrl !== undefined ? {
      localUrl: resolvePersonReplacementImageResultRef(payload.localUrl)
    } : {}),
    ...(payload.sourceUrl !== undefined ? {
      sourceUrl: resolvePersonReplacementImageResultRef(payload.sourceUrl)
    } : {}),
    ...(payload.url !== undefined ? {
      url: resolvePersonReplacementImageResultRef(payload.url)
    } : {}),
    ...(payload.displayUrl !== undefined ? {
      displayUrl: resolvePersonReplacementImageResultRef(payload.displayUrl)
    } : {}),
    ...(payload.ref !== undefined ? {
      ref: resolvePersonReplacementImageResultRef(payload.ref)
    } : {}),
    ...(payload.remoteFallbackUrl !== undefined ? {
      remoteFallbackUrl: ""
    } : {}),
    ...(payload.localSaveError !== undefined ? {
      localSaveError: ""
    } : {}),
    ...(payload.prompt !== undefined ? {
      prompt: normalizeText(payload.prompt)
    } : {}),
    ...(payload.userPrompt !== undefined ? {
      userPrompt: normalizeText(payload.userPrompt)
    } : {}),
    ...(payload.modelId !== undefined ? {
      modelId: normalizeText(payload.modelId)
    } : {}),
    ...(payload.provider !== undefined ? {
      provider: normalizeText(payload.provider)
    } : {}),
    ...(payload.createdAt !== undefined ? {
      createdAt: normalizeText(payload.createdAt)
    } : {})
  };
}
export function getPersonReplacementImageResults(_0x142496 = {}) {
  const replacementImage = _0x142496?.replacementImage;
  const _0x4be969 = replacementImage && typeof replacementImage === "object" && !Array.isArray(replacementImage) ? replacementImage.results : [];
  if (Array.isArray(_0x4be969)) {
    return _0x4be969.map(normalizePersonReplacementImageResult).filter(Boolean);
  } else {
    return [];
  }
}
export function getPersonReplacementActiveImageResultIndex(_0x4490a2 = {}, _0x10560c = getPersonReplacementImageResults(_0x4490a2)) {
  if (!_0x10560c.length) {
    return 0;
  }
  const _0x1dbd20 = Math.trunc(Number(_0x4490a2?.replacementImage?.activeIndex) || 0);
  return Math.max(0, Math.min(_0x10560c.length - 1, _0x1dbd20));
}
export function getPersonReplacementActiveImageResult(_0x2a2e86 = {}, _0x2633e6 = getPersonReplacementImageResults(_0x2a2e86)) {
  return _0x2633e6[getPersonReplacementActiveImageResultIndex(_0x2a2e86, _0x2633e6)] || null;
}
export function resolvePersonReplacementImageSourceRef(_0x24ea1a = {}) {
  return normalizeText(_0x24ea1a?.imageIterationReferenceRef) || normalizeText(_0x24ea1a?.keyframeRef);
}
function normalizePersonReplacementImage(_0x345f17 = {}) {
  const _0x32ce3e = _0x345f17.replacementImage && typeof _0x345f17.replacementImage === "object" && !Array.isArray(_0x345f17.replacementImage) ? _0x345f17.replacementImage : {};
  const personReplacementImageResults = getPersonReplacementImageResults({
    replacementImage: _0x32ce3e
  });
  const personReplacementImageResultRef = resolvePersonReplacementImageResultRef(normalizeText(firstDefined(_0x345f17.replacementImageRef, _0x345f17.generatedKeyframeRef, _0x345f17.replacedFrameRef)));
  if (personReplacementImageResultRef && !personReplacementImageResults.length) {
    personReplacementImageResults.push({
      imageUrl: personReplacementImageResultRef
    });
  }
  const _0x7f0697 = Number(_0x32ce3e.activeIndex);
  const _0x43a2e7 = personReplacementImageResultRef ? personReplacementImageResults.findIndex(_0x1194e2 => resolvePersonReplacementImageResultRef(_0x1194e2) === personReplacementImageResultRef) : -1;
  const _0x98128a = personReplacementImageResults.length ? Number.isFinite(_0x7f0697) ? Math.max(0, Math.min(personReplacementImageResults.length - 1, Math.trunc(_0x7f0697))) : Math.max(0, _0x43a2e7) : 0;
  return {
    results: personReplacementImageResults,
    activeIndex: _0x98128a
  };
}
export function resolvePersonReplacementVideoResultRef(_0x205793 = {}) {
  if (typeof _0x205793 === "string") {
    const text = normalizeText(_0x205793);
    if (normalizeLocalPath(text)) {
      return text;
    } else {
      return "";
    }
  }
  if (!_0x205793 || typeof _0x205793 !== "object" || Array.isArray(_0x205793)) {
    return "";
  }
  return [_0x205793.displayLocalPath, _0x205793.localPath, _0x205793.videoUrl, _0x205793.url, _0x205793.displayUrl, _0x205793.ref].map(normalizeText).find(_0x428c13 => normalizeLocalPath(_0x428c13)) || "";
}
function normalizePersonReplacementVideoResult(payload = {}) {
  if (typeof payload === "string") {
    const personReplacementVideoResultRef = resolvePersonReplacementVideoResultRef(payload);
    if (personReplacementVideoResultRef) {
      return {
        videoUrl: personReplacementVideoResultRef
      };
    } else {
      return null;
    }
  }
  if (!payload || typeof payload !== "object" || Array.isArray(payload)) {
    return null;
  }
  const personReplacementVideoResultRef = resolvePersonReplacementVideoResultRef(payload);
  if (!personReplacementVideoResultRef) {
    return null;
  }
  return {
    ...payload,
    ...(payload.displayLocalPath !== undefined ? {
      displayLocalPath: resolvePersonReplacementVideoResultRef(payload.displayLocalPath)
    } : {}),
    ...(payload.localPath !== undefined ? {
      localPath: resolvePersonReplacementVideoResultRef(payload.localPath)
    } : {}),
    ...(payload.videoUrl !== undefined ? {
      videoUrl: resolvePersonReplacementVideoResultRef(payload.videoUrl)
    } : {}),
    ...(payload.src !== undefined ? {
      src: resolvePersonReplacementVideoResultRef(payload.src)
    } : {}),
    ...(payload.resultUrl !== undefined ? {
      resultUrl: resolvePersonReplacementVideoResultRef(payload.resultUrl)
    } : {}),
    ...(payload.localUrl !== undefined ? {
      localUrl: resolvePersonReplacementVideoResultRef(payload.localUrl)
    } : {}),
    ...(payload.sourceUrl !== undefined ? {
      sourceUrl: resolvePersonReplacementVideoResultRef(payload.sourceUrl)
    } : {}),
    ...(payload.url !== undefined ? {
      url: resolvePersonReplacementVideoResultRef(payload.url)
    } : {}),
    ...(payload.displayUrl !== undefined ? {
      displayUrl: resolvePersonReplacementVideoResultRef(payload.displayUrl)
    } : {}),
    ...(payload.ref !== undefined ? {
      ref: resolvePersonReplacementVideoResultRef(payload.ref)
    } : {}),
    ...(payload.remoteFallbackUrl !== undefined ? {
      remoteFallbackUrl: ""
    } : {}),
    ...(payload.localSaveError !== undefined ? {
      localSaveError: ""
    } : {}),
    ...(payload.thumbUrl !== undefined ? {
      thumbUrl: resolvePersonReplacementVideoResultRef(payload.thumbUrl)
    } : {}),
    ...(payload.posterUrl !== undefined ? {
      posterUrl: resolvePersonReplacementVideoResultRef(payload.posterUrl)
    } : {}),
    ...(payload.previewUrl !== undefined ? {
      previewUrl: resolvePersonReplacementVideoResultRef(payload.previewUrl)
    } : {}),
    ...(payload.thumbnailUrl !== undefined ? {
      thumbnailUrl: resolvePersonReplacementVideoResultRef(payload.thumbnailUrl)
    } : {}),
    ...(payload.prompt !== undefined ? {
      prompt: normalizeText(payload.prompt)
    } : {}),
    ...(payload.modelId !== undefined ? {
      modelId: normalizeText(payload.modelId)
    } : {}),
    ...(payload.provider !== undefined ? {
      provider: normalizeText(payload.provider)
    } : {}),
    ...(payload.createdAt !== undefined ? {
      createdAt: normalizeText(payload.createdAt)
    } : {})
  };
}
export function getPersonReplacementVideoResults(_0x144897 = {}) {
  const replacementVideo = _0x144897?.replacementVideo;
  const _0x14a2a8 = replacementVideo && typeof replacementVideo === "object" && !Array.isArray(replacementVideo) ? replacementVideo.results : [];
  if (Array.isArray(_0x14a2a8)) {
    return _0x14a2a8.map(normalizePersonReplacementVideoResult).filter(Boolean);
  } else {
    return [];
  }
}
export function getPersonReplacementActiveVideoResultIndex(_0x58d667 = {}, _0x7b40b4 = getPersonReplacementVideoResults(_0x58d667)) {
  if (!_0x7b40b4.length) {
    return 0;
  }
  const _0x1c58d7 = Math.trunc(Number(_0x58d667?.replacementVideo?.activeIndex) || 0);
  return Math.max(0, Math.min(_0x7b40b4.length - 1, _0x1c58d7));
}
export function getPersonReplacementActiveVideoResult(_0x338d19 = {}, _0x36811f = getPersonReplacementVideoResults(_0x338d19)) {
  return _0x36811f[getPersonReplacementActiveVideoResultIndex(_0x338d19, _0x36811f)] || null;
}
export function resolvePersonReplacementVideoSourceRef(_0x367c96 = {}) {
  const text = normalizeText(_0x367c96?.videoIterationReferenceRef);
  if (text) {
    return normalizeText(_0x367c96?.videoIterationInputRef) || text;
  } else {
    return normalizeText(_0x367c96?.videoRef);
  }
}
function normalizePersonReplacementVideo(_0x377b4c = {}) {
  const _0x257d13 = _0x377b4c.replacementVideo && typeof _0x377b4c.replacementVideo === "object" && !Array.isArray(_0x377b4c.replacementVideo) ? _0x377b4c.replacementVideo : {};
  const personReplacementVideoResults = getPersonReplacementVideoResults({
    replacementVideo: _0x257d13
  });
  const personReplacementVideoResultRef = resolvePersonReplacementVideoResultRef(normalizeText(firstDefined(_0x377b4c.resultVideoRef, _0x377b4c.outputVideoRef, _0x377b4c.resultRef)));
  if (personReplacementVideoResultRef && !personReplacementVideoResults.length) {
    personReplacementVideoResults.push({
      videoUrl: personReplacementVideoResultRef
    });
  }
  const _0x514847 = Number(_0x257d13.activeIndex);
  const _0x4b379a = personReplacementVideoResultRef ? personReplacementVideoResults.findIndex(_0x3f4309 => resolvePersonReplacementVideoResultRef(_0x3f4309) === personReplacementVideoResultRef) : -1;
  const _0x5cfb53 = personReplacementVideoResults.length ? Number.isFinite(_0x514847) ? Math.max(0, Math.min(personReplacementVideoResults.length - 1, Math.trunc(_0x514847))) : Math.max(0, _0x4b379a) : 0;
  return {
    results: personReplacementVideoResults,
    activeIndex: _0x5cfb53
  };
}
export function normalizePersonReplacementShot(payload = {}, _0x2772ad = 0) {
  const text7 = normalizeText(firstDefined(payload.id, payload.shotId, payload.shot_id, payload.segmentId, payload.clipId)) || "shot-" + (_0x2772ad + 1);
  const nonNegativeNumber = normalizeNonNegativeNumber(firstDefined(payload.startTimeSec, payload.start_time, payload.start, payload.in));
  const _0x232fa8 = Number(firstDefined(payload.endTimeSec, payload.end_time, payload.end, payload.out));
  const nonNegativeNumber2 = normalizeNonNegativeNumber(firstDefined(payload.durationSec, payload.duration, payload.length));
  const _0x57ef71 = Number.isFinite(_0x232fa8) && _0x232fa8 >= nonNegativeNumber ? _0x232fa8 : nonNegativeNumber + nonNegativeNumber2;
  const _0x111afa = firstDefined(payload.frame, payload.frameSize, payload.imageSize, {});
  const _0xa624e7 = assignPersonReplacementPromptIndexes(toArray(extractPeople(payload)).map((_0x1226dc, _0x30b5c6) => normalizePersonReplacementPerson(_0x1226dc, {
    shotId: text7,
    index: _0x30b5c6,
    frame: _0x111afa
  }))).map(_0x2f8082 => ({
    ..._0x2f8082,
    label: _0x2f8082.label || formatPersonReplacementPersonLabel(_0x2f8082.promptMarkerIndex)
  }));
  const text = normalizeText(firstDefined(payload.videoRef, payload.clipRef, payload.segmentRef, payload.video));
  const text2 = normalizeText(firstDefined(payload.keyframeRef, payload.keyFrameRef, payload.firstFrameRef, payload.frameRef, payload.imageRef));
  const text3 = normalizeText(payload.imageIterationOriginalKeyframeRef);
  const personReplacementImage = normalizePersonReplacementImage(payload);
  const text8 = normalizeText(payload.imageIterationReferenceRef) || (text3 ? text2 : "");
  const _0x1329fc = personReplacementImage.results.some(_0x207438 => resolvePersonReplacementImageResultRef(_0x207438) === text8) ? text8 : "";
  const personReplacementActiveImageResult = getPersonReplacementActiveImageResult({
    replacementImage: personReplacementImage
  }, personReplacementImage.results);
  const text4 = normalizeText(payload.replacementVideoReferenceSourceShotId);
  const text5 = normalizeText(payload.replacementVideoReferencePersonId);
  const personReplacementImageResultRef = resolvePersonReplacementImageResultRef(payload.replacementVideoReferenceImageRef);
  const personReplacementVideo = normalizePersonReplacementVideo(payload);
  const text6 = normalizeText(payload.videoIterationReferenceRef);
  const _0x891271 = personReplacementVideo.results.some(_0x4e2466 => resolvePersonReplacementVideoResultRef(_0x4e2466) === text6) ? text6 : "";
  const personReplacementActiveVideoResult = getPersonReplacementActiveVideoResult({
    replacementVideo: personReplacementVideo
  }, personReplacementVideo.results);
  return {
    id: text7,
    sourceId: normalizeText(firstDefined(payload.sourceId, payload.source_id)),
    index: Number.isInteger(Number(payload.index)) ? Number(payload.index) : _0x2772ad,
    frame: {
      width: normalizeNonNegativeNumber(firstDefined(_0x111afa.width, _0x111afa.frameWidth, _0x111afa.imageWidth)),
      height: normalizeNonNegativeNumber(firstDefined(_0x111afa.height, _0x111afa.frameHeight, _0x111afa.imageHeight))
    },
    startTimeSec: nonNegativeNumber,
    endTimeSec: _0x57ef71,
    durationSec: Math.max(0, _0x57ef71 - nonNegativeNumber),
    sourceVideoRef: normalizeText(firstDefined(payload.sourceVideoRef, payload.sourceRef, payload.originalVideoRef)),
    videoRef: text,
    ...(_0x891271 ? {
      videoIterationReferenceRef: _0x891271,
      ...(resolvePersonReplacementVideoResultRef(payload.videoIterationInputRef) ? {
        videoIterationInputRef: resolvePersonReplacementVideoResultRef(payload.videoIterationInputRef),
        ...(payload.videoIterationInputIsReversed === true ? {
          videoIterationInputIsReversed: true
        } : {})
      } : {})
    } : {}),
    ...(payload.videoRefIsCropped === true ? {
      videoRefIsCropped: true
    } : {}),
    ...(payload.isReversed === true ? {
      isReversed: true
    } : {}),
    materializedIsReversed: typeof payload.materializedIsReversed === "boolean" ? payload.materializedIsReversed : Boolean(text) && payload.isReversed === true,
    keyframeRef: text3 || text2,
    ...(_0x1329fc ? {
      imageIterationReferenceRef: _0x1329fc
    } : {}),
    keyframeIndex: Math.max(0, Math.trunc(normalizeNonNegativeNumber(firstDefined(payload.keyframeIndex, payload.frameIndex)))),
    keyframeTimeSec: normalizeNonNegativeNumber(firstDefined(payload.keyframeTimeSec, payload.frameTimeSec, nonNegativeNumber)),
    ...(payload.keyframeManuallySelected === true ? {
      keyframeManuallySelected: true
    } : {}),
    outputFps: normalizeNonNegativeNumber(firstDefined(payload.outputFps, payload.fps, payload.frameRate)),
    materializationStatus: normalizeMaterializationStatus(firstDefined(payload.materializationStatus, payload.clipStatus), Boolean(text)),
    materializationProgress: Math.max(0, Math.min(100, normalizeNonNegativeNumber(payload.materializationProgress))),
    replacementImage: personReplacementImage,
    replacementImageRef: resolvePersonReplacementImageResultRef(personReplacementActiveImageResult),
    replacementVideoReferenceKind: normalizeText(payload.replacementVideoReferenceKind) === PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_CHARACTER_IMAGE ? PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_CHARACTER_IMAGE : PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_REPLACEMENT_IMAGE,
    ...(text4 ? {
      replacementVideoReferenceSourceShotId: text4
    } : {}),
    ...(personReplacementImageResultRef ? {
      replacementVideoReferenceImageRef: personReplacementImageResultRef
    } : {}),
    ...(text5 ? {
      replacementVideoReferencePersonId: text5
    } : {}),
    people: _0xa624e7,
    analysisStatus: normalizeAnalysisStatus(firstDefined(payload.analysisStatus, payload.analysis_status), _0xa624e7.length ? "succeeded" : "pending"),
    reviewRequired: Boolean(firstDefined(payload.reviewRequired, payload.needsReview, payload.needs_review, false)),
    replacementPromptMode: normalizePersonReplacementPromptMode(payload.replacementPromptMode),
    ...(Array.isArray(payload.imagePromptReferences) ? {
      imagePromptReferences: payload.imagePromptReferences.filter(_0x2efbae => Number.isSafeInteger(_0x2efbae?.slot) && _0x2efbae.slot > 0).map(_0x59d721 => ({
        slot: _0x59d721.slot,
        key: normalizeText(_0x59d721.key)
      }))
    } : {}),
    imagePrompt: normalizeText(firstDefined(payload.imagePrompt, payload.replacementImagePrompt, payload.prompt, payload.replacementPrompt)),
    sceneReference: {
      sceneId: normalizeText(firstDefined(payload.sceneReference?.sceneId, payload.sceneReferenceId)),
      appearanceId: normalizeText(firstDefined(payload.sceneReference?.appearanceId, payload.sceneReferenceAppearanceId))
    },
    videoPrompt: normalizeText(firstDefined(payload.videoPrompt, payload.replacementVideoPrompt)),
    replacementVideoInputsBySlot: Object.fromEntries(Object.entries(normalizePlainObject(payload.replacementVideoInputsBySlot)).map(([_0xd6dc89, _0x360b04]) => {
      const _0x4b0d34 = typeof _0x360b04 === "string" ? {
        url: _0x360b04
      } : normalizePlainObject(_0x360b04);
      const text7 = normalizeText(_0xd6dc89);
      const text8 = normalizeText(firstDefined(_0x4b0d34.url, _0x4b0d34.localUrl, _0x4b0d34.imageUrl, _0x4b0d34.videoUrl, _0x4b0d34.localPath));
      const text9 = normalizeText(_0x4b0d34.kind);
      if (!text7 || !text8 || !["image", "video", "audio"].includes(text9)) {
        return null;
      }
      return [text7, {
        kind: text9,
        url: text8,
        modelId: normalizeText(_0x4b0d34.modelId),
        fileName: normalizeText(firstDefined(_0x4b0d34.fileName, _0x4b0d34.name)),
        mimeType: normalizeText(_0x4b0d34.mimeType),
        thumbUrl: normalizeText(_0x4b0d34.thumbUrl)
      }];
    }).filter(Boolean)),
    generationStatus: normalizeGenerationStatus(firstDefined(payload.generationStatus, payload.generation_status, payload.status)),
    replacementVideo: personReplacementVideo,
    resultVideoRef: resolvePersonReplacementVideoResultRef(personReplacementActiveVideoResult),
    error: normalizeText(firstDefined(payload.error, payload.errorMessage))
  };
}
function clearPersonReplacementVideoReferenceSelection(_0x1cc4a5 = {}) {
  const {
    replacementVideoReferenceSourceShotId: replacementVideoReferenceSourceShotId,
    replacementVideoReferenceImageRef: replacementVideoReferenceImageRef,
    ..._0x11eff2
  } = _0x1cc4a5;
  return _0x11eff2;
}
function reconcilePersonReplacementVideoReferenceSelections(_0x313dea = []) {
  const map = new Map(_0x313dea.map(_0x8b3b9e => [normalizeText(_0x8b3b9e?.id), _0x8b3b9e]));
  return _0x313dea.map(_0x52c7a8 => {
    const text = normalizeText(_0x52c7a8?.replacementVideoReferenceSourceShotId);
    const personReplacementImageResultRef = resolvePersonReplacementImageResultRef(_0x52c7a8?.replacementVideoReferenceImageRef);
    if (!text && !personReplacementImageResultRef) {
      return _0x52c7a8;
    }
    const _0x5bc89e = map.get(text);
    const personReplacementImageResults = getPersonReplacementImageResults(_0x5bc89e);
    if (!_0x5bc89e || !personReplacementImageResults.length) {
      return clearPersonReplacementVideoReferenceSelection(_0x52c7a8);
    }
    const _0x10c675 = personReplacementImageResultRef ? personReplacementImageResults.find(_0x2d0ae8 => resolvePersonReplacementImageResultRef(_0x2d0ae8) === personReplacementImageResultRef) : null;
    const personReplacementImageResultRef2 = resolvePersonReplacementImageResultRef(_0x10c675 || personReplacementImageResults[getPersonReplacementActiveImageResultIndex(_0x5bc89e, personReplacementImageResults)]);
    if (!personReplacementImageResultRef2) {
      return clearPersonReplacementVideoReferenceSelection(_0x52c7a8);
    }
    return {
      ..._0x52c7a8,
      replacementVideoReferenceSourceShotId: text,
      replacementVideoReferenceImageRef: personReplacementImageResultRef2
    };
  });
}
function normalizeVoiceReference(_0x35b010, _0x5979d0 = "") {
  const _0x4a72c5 = _0x35b010 && typeof _0x35b010 === "object" ? _0x35b010 : {};
  const text2 = normalizeText(_0x4a72c5.source) || "upload";
  const text = normalizeText(firstDefined(_0x4a72c5.audioUrl, _0x4a72c5.localPath, _0x4a72c5.url, _0x5979d0, typeof _0x35b010 === "string" ? _0x35b010 : ""));
  if (!text) {
    return null;
  }
  return {
    audioUrl: normalizeText(firstDefined(_0x4a72c5.audioUrl, _0x4a72c5.url, text)),
    localPath: normalizeText(firstDefined(_0x4a72c5.localPath, text)),
    fileName: normalizeText(firstDefined(_0x4a72c5.fileName, _0x4a72c5.name, "上传声音")),
    source: text2,
    ...(text2 === "library" ? {
      libraryAssetId: normalizeText(_0x4a72c5.libraryAssetId),
      sourceAssetId: normalizeText(_0x4a72c5.sourceAssetId),
      sourceItemIndex: Math.max(0, Math.trunc(Number(_0x4a72c5.sourceItemIndex) || 0))
    } : {}),
    updatedAt: normalizeNonNegativeNumber(_0x4a72c5.updatedAt, Date.now())
  };
}
function normalizeCharacterAppearances(_0x2f0a86 = {}) {
  const _0x2d0455 = Array.isArray(_0x2f0a86.appearances) ? _0x2f0a86.appearances : normalizeImageRefs(firstDefined(_0x2f0a86.imageRefs, _0x2f0a86.referenceImages, _0x2f0a86.images, _0x2f0a86.imageRef)).map((_0x502874, _0x500b9e) => ({
    id: (normalizeText(_0x2f0a86.id) || "target-character") + "-appearance-" + (_0x500b9e + 1),
    name: _0x500b9e === 0 ? "基础形象" : "形象 " + (_0x500b9e + 1),
    imageUrl: _0x502874
  }));
  return _0x2d0455.map((payload, _0x3b6121) => ({
    ...(payload && typeof payload === "object" ? payload : {}),
    id: normalizeText(payload?.id) || (normalizeText(_0x2f0a86.id) || "target-character") + "-appearance-" + (_0x3b6121 + 1),
    name: normalizeText(payload?.name) || (_0x3b6121 === 0 ? "基础形象" : "形象 " + (_0x3b6121 + 1)),
    imageUrl: normalizeText(firstDefined(payload?.imageUrl, payload?.imageRef, payload?.url, typeof payload === "string" ? payload : "")),
    prompt: normalizeText(firstDefined(payload?.prompt, _0x2f0a86.description)),
    occurrences: normalizeText(payload?.occurrences) || "当前项目",
    generationStatus: normalizeGenerationStatus(payload?.generationStatus),
    error: normalizeText(payload?.error)
  }));
}
function normalizeTargetCharacter(payload = {}, _0x5c51f6 = 0) {
  const text = normalizeText(firstDefined(payload.id, payload.ref, payload.characterId)) || "target-character-" + (_0x5c51f6 + 1);
  const characterAppearances = normalizeCharacterAppearances({
    ...payload,
    id: text
  });
  const _0x4076fb = characterAppearances.some(_0xc85970 => _0xc85970.id === normalizeText(payload.baseAppearanceId)) ? normalizeText(payload.baseAppearanceId) : characterAppearances[0]?.id || "";
  const voiceReference = normalizeVoiceReference(payload.voiceReference, firstDefined(payload.voiceRef, payload.audioRef));
  return {
    ...normalizePlainObject(payload),
    id: text,
    kind: "character",
    name: normalizeText(firstDefined(payload.name, payload.label, payload.title)) || "目标角色" + (_0x5c51f6 + 1),
    role: normalizeText(payload.role) || "人物",
    appearances: characterAppearances,
    baseAppearanceId: _0x4076fb,
    imageRefs: characterAppearances.map(_0x278fd5 => _0x278fd5.imageUrl).filter(Boolean),
    voiceReference: voiceReference,
    voiceRef: normalizeText(firstDefined(voiceReference?.localPath, voiceReference?.audioUrl)),
    description: normalizeText(firstDefined(payload.description, payload.prompt))
  };
}
function normalizeTargetScene(payload = {}, _0xfbc007 = 0) {
  const text = normalizeText(firstDefined(payload.id, payload.ref, payload.sceneId)) || "target-scene-" + (_0xfbc007 + 1);
  const characterAppearances = normalizeCharacterAppearances({
    ...payload,
    id: text
  });
  const _0x21149e = characterAppearances.some(_0x141893 => _0x141893.id === normalizeText(payload.baseAppearanceId)) ? normalizeText(payload.baseAppearanceId) : characterAppearances[0]?.id || "";
  return {
    ...normalizePlainObject(payload),
    id: text,
    kind: "scene",
    name: normalizeText(firstDefined(payload.name, payload.label, payload.title)) || "场景" + (_0xfbc007 + 1),
    role: normalizeText(payload.role) || "场景",
    appearances: characterAppearances,
    baseAppearanceId: _0x21149e,
    imageRefs: characterAppearances.map(_0x1c952b => _0x1c952b.imageUrl).filter(Boolean),
    description: normalizeText(firstDefined(payload.description, payload.prompt))
  };
}
function normalizeProjectAudioAsset(asset = {}, _0x3df057 = 0) {
  const plainObject = normalizePlainObject(asset);
  const text = normalizeText(firstDefined(asset.sourceAssetId, asset.assetId));
  const _0x2284b5 = Math.max(0, Math.trunc(Number(firstDefined(asset.sourceItemIndex, asset.itemIndex, 0)) || 0));
  const text2 = normalizeText(firstDefined(asset.audioUrl, asset.sourceUrl, asset.url, asset.localPath));
  const text3 = normalizeText(asset.description);
  const text4 = normalizeText(text3.match(/^来自画布素材「(.+)」$/u)?.[1]);
  const text5 = normalizeText(asset.savedName) || text4;
  const text6 = text5 || normalizeText(firstDefined(asset.name, asset.assetName, asset.fileName)) || "音频 " + (_0x3df057 + 1);
  return {
    ...plainObject,
    id: normalizeText(firstDefined(asset.id, asset.audioAssetId)) || "project-audio-" + (_0x3df057 + 1),
    kind: "audio",
    mediaKind: "audio",
    name: text6,
    ...(text5 ? {
      savedName: text5
    } : {}),
    role: "音频素材",
    sourceOrigin: normalizeText(asset.sourceOrigin) || (text ? "library" : "project"),
    sourceAssetId: text,
    sourceItemIndex: _0x2284b5,
    sourceUrl: text2,
    audioUrl: text2,
    assetName: normalizeText(asset.assetName) || text6,
    occurrences: normalizeText(asset.occurrences) || "当前项目",
    description: text3,
    isLibraryAsset: false
  };
}
export function getPersonReplacementCharacterBaseImageRef(_0x3f4cd6 = {}) {
  const characterAppearances = normalizeCharacterAppearances(_0x3f4cd6);
  const text = normalizeText(_0x3f4cd6.baseAppearanceId);
  const _0x303f13 = characterAppearances.find(_0x443add => _0x443add.id === text) || characterAppearances[0];
  if (_0x303f13?.imageUrl) {
    return _0x303f13.imageUrl;
  }
  return normalizeImageRefs(firstDefined(_0x3f4cd6.imageRefs, _0x3f4cd6.referenceImages, _0x3f4cd6.images, _0x3f4cd6.imageRef))[0] || "";
}
export function getPersonReplacementShotCharacterReferences(_0x713749 = {}, _0x13c365 = {}) {
  const _0x511023 = Array.isArray(_0x713749?.characters) ? _0x713749.characters : [];
  const map = new Map(_0x511023.map(_0x3a2543 => [normalizeText(_0x3a2543?.id), _0x3a2543]));
  const map2 = new Map((Array.isArray(_0x713749?.mappings) ? _0x713749.mappings : []).map(_0x48be55 => [normalizeText(_0x48be55?.sourceCharacterId), normalizeText(_0x48be55?.targetCharacterId)]).filter(([_0x33887c, _0x201dd6]) => _0x33887c && _0x201dd6));
  return (Array.isArray(_0x13c365?.people) ? _0x13c365.people : []).map(_0x5026bd => {
    const text = normalizeText(_0x5026bd?.targetCharacterId);
    const _0x2eb6fb = text || (_0x5026bd?.projectMappingDisabled === true ? "" : map2.get(normalizeText(_0x5026bd?.sourceCharacterId))) || "";
    if (!_0x2eb6fb) {
      return null;
    }
    const _0x40d0eb = map.get(_0x2eb6fb);
    if (!_0x40d0eb) {
      return null;
    }
    const characterAppearances = normalizeCharacterAppearances(_0x40d0eb);
    const text2 = normalizeText(_0x5026bd?.targetAppearanceId);
    const _0x3f1d2d = characterAppearances.find(_0x570e0 => normalizeText(_0x570e0?.id) === text2) || characterAppearances.find(_0x4e7931 => normalizeText(_0x4e7931?.id) === normalizeText(_0x40d0eb.baseAppearanceId)) || characterAppearances[0] || null;
    return {
      personId: normalizeText(_0x5026bd?.id),
      characterId: _0x2eb6fb,
      characterName: normalizeText(_0x40d0eb.name) || "人物参考",
      appearanceId: normalizeText(_0x3f1d2d?.id),
      appearanceName: normalizeText(_0x3f1d2d?.name) || "基础形象",
      imageRef: normalizeText(_0x3f1d2d?.imageUrl || getPersonReplacementCharacterBaseImageRef(_0x40d0eb))
    };
  }).filter(Boolean);
}
export function resolvePersonReplacementVideoImageInput(_0x3c73d0 = {}, _0x4e0869 = {}, _0x57cd8d = _0x3c73d0?.settings?.replacementVideoInputMode) {
  const personReplacementVideoInputMode = normalizePersonReplacementVideoInputMode(_0x57cd8d);
  const text = normalizeText(_0x4e0869?.id);
  const personReplacementImageResults = getPersonReplacementImageResults(_0x4e0869);
  const personReplacementActiveImageResultIndex = getPersonReplacementActiveImageResultIndex(_0x4e0869, personReplacementImageResults);
  const personReplacementImageResultRef = resolvePersonReplacementImageResultRef(personReplacementImageResults[personReplacementActiveImageResultIndex]);
  const text2 = normalizeText(_0x4e0869?.replacementImageRef || personReplacementImageResultRef);
  const text3 = normalizeText(_0x4e0869?.replacementVideoReferenceSourceShotId);
  const personReplacementImageResultRef2 = resolvePersonReplacementImageResultRef(_0x4e0869?.replacementVideoReferenceImageRef);
  const _0x2832dd = toArray(_0x3c73d0?.shots);
  const _0x260d98 = _0x2832dd.some(_0x4ca872 => normalizeText(_0x4ca872?.id) === text) ? _0x2832dd : [..._0x2832dd, _0x4e0869];
  const _0x34214a = _0x260d98.map((_0x31c963, _0x9f50f4) => {
    const text4 = normalizeText(_0x31c963?.id);
    const personReplacementImageResults2 = getPersonReplacementImageResults(_0x31c963);
    const text5 = normalizeText(_0x31c963?.replacementImageRef);
    const _0x70b494 = personReplacementImageResults2.length ? personReplacementImageResults2 : text5 ? [{
      imageUrl: text5
    }] : [];
    if (!_0x70b494.length) {
      return null;
    }
    const _0x521bff = text4 && text4 === text3 && personReplacementImageResultRef2 ? _0x70b494.findIndex(_0x18bb31 => resolvePersonReplacementImageResultRef(_0x18bb31) === personReplacementImageResultRef2) : -1;
    const _0x30e97f = _0x521bff >= 0 ? _0x521bff : getPersonReplacementActiveImageResultIndex(_0x31c963, _0x70b494);
    const _0x5993f2 = personReplacementImageResults2.length ? resolvePersonReplacementImageResultRef(_0x70b494[_0x30e97f]) : text5;
    if (_0x5993f2) {
      return {
        kind: PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_REPLACEMENT_IMAGE,
        imageRef: _0x5993f2,
        sourceShotId: text4,
        sourceShotIndex: _0x9f50f4,
        resultIndex: _0x30e97f,
        resultCount: _0x70b494.length
      };
    } else {
      return null;
    }
  }).filter(Boolean);
  const _0x5dfc07 = text3 && personReplacementImageResultRef2 ? _0x34214a.find(_0x12b58c => _0x12b58c.sourceShotId === text3 && _0x12b58c.imageRef === personReplacementImageResultRef2) || null : null;
  const _0x5daeb9 = _0x34214a.find(_0x5add0a => _0x5add0a.sourceShotId === text && _0x5add0a.imageRef === text2) || null;
  const _0x73d1e5 = _0x5dfc07 || _0x5daeb9;
  if (personReplacementVideoInputMode === PERSON_REPLACEMENT_VIDEO_INPUT_MODE_CHARACTER_REFERENCE) {
    const personReplacementShotCharacterReferences = getPersonReplacementShotCharacterReferences(_0x3c73d0, _0x4e0869);
    const _0xfa3d60 = personReplacementShotCharacterReferences.filter(_0x500cca => normalizeText(_0x500cca?.imageRef)).map(_0x4788e3 => ({
      kind: PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_CHARACTER_IMAGE,
      imageRef: _0x4788e3.imageRef,
      reference: _0x4788e3
    }));
    const _0x3bf0ce = [..._0x34214a, ..._0xfa3d60];
    const text4 = normalizeText(_0x4e0869?.replacementVideoReferenceKind);
    const text5 = normalizeText(_0x4e0869?.replacementVideoReferencePersonId);
    const _0x229a89 = text5 ? _0xfa3d60.find(_0x41b530 => normalizeText(_0x41b530.reference?.personId) === text5) || null : null;
    const _0x469d4d = Boolean(text4 === PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_CHARACTER_IMAGE && text5 && !_0x229a89);
    const _0xa6a13d = _0x229a89 || (!text5 ? _0xfa3d60[0] : null) || null;
    const _0x1ef0c5 = _0x469d4d ? null : (text4 === PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_CHARACTER_IMAGE ? _0xa6a13d : _0x73d1e5) || _0x73d1e5 || _0xa6a13d || null;
    const _0x404d43 = _0x3bf0ce.indexOf(_0x1ef0c5);
    const imageRef = _0x1ef0c5?.imageRef || "";
    const _0x3a15a8 = _0x1ef0c5?.kind === PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_CHARACTER_IMAGE;
    const _0x4466b7 = _0x469d4d ? null : _0xa6a13d?.reference || personReplacementShotCharacterReferences[0] || null;
    return {
      mode: personReplacementVideoInputMode,
      status: imageRef ? "ready" : "missing",
      imageRef: imageRef,
      selectedImageRef: imageRef,
      referenceKind: _0x1ef0c5?.kind || (_0x469d4d ? PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_CHARACTER_IMAGE : ""),
      referenceOptions: _0x3bf0ce,
      activeReferenceIndex: _0x404d43,
      reference: _0x4466b7,
      references: personReplacementShotCharacterReferences,
      message: _0x469d4d ? "原选中的人物参考图已失效，请重新选择" : _0x3a15a8 ? (_0x4466b7?.characterName || "人物参考") + " · " + (_0x4466b7?.appearanceName || "基础形象") : imageRef ? "替换首帧" : personReplacementShotCharacterReferences.length ? "当前人物缺少可用参考图" : "未绑定人物参考图"
    };
  }
  const _0x17ea8c = _0x34214a;
  const _0xb0afbc = _0x73d1e5;
  const imageRef = _0xb0afbc?.imageRef || "";
  const _0x1eb325 = _0x17ea8c.indexOf(_0xb0afbc);
  return {
    mode: personReplacementVideoInputMode,
    status: imageRef ? "ready" : "missing",
    imageRef: imageRef,
    selectedImageRef: imageRef,
    referenceKind: _0xb0afbc?.kind || PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_REPLACEMENT_IMAGE,
    referenceOptions: _0x17ea8c,
    activeReferenceIndex: _0x1eb325,
    references: [],
    message: imageRef ? "替换首帧" : "缺少替换首帧"
  };
}
function normalizeSource(_0x57b883 = {}, _0x2e19f2 = 0) {
  const text = normalizeText(firstDefined(_0x57b883.videoRef, _0x57b883.ref, _0x57b883.url));
  return {
    id: normalizeText(_0x57b883.id) || "source-" + (_0x2e19f2 + 1),
    assetId: normalizeText(_0x57b883.assetId),
    videoRef: text,
    playbackVideoRef: normalizeText(firstDefined(_0x57b883.playbackVideoRef, _0x57b883.displayLocalPath, _0x57b883.displayUrl)),
    thumbnailRef: normalizeText(firstDefined(_0x57b883.thumbnailRef, _0x57b883.posterLocalPath, _0x57b883.thumbLocalPath, _0x57b883.posterUrl, _0x57b883.thumbUrl)),
    fileName: normalizeText(firstDefined(_0x57b883.fileName, _0x57b883.name)),
    durationSec: normalizeNonNegativeNumber(_0x57b883.durationSec),
    processingStatus: normalizeText(firstDefined(_0x57b883.processingStatus, _0x57b883.analysisStatus)) || "idle",
    processingProgress: Math.max(0, Math.min(100, normalizeNonNegativeNumber(firstDefined(_0x57b883.processingProgress, _0x57b883.analysisProgress)))),
    order: Number.isInteger(Number(_0x57b883.order)) ? Number(_0x57b883.order) : _0x2e19f2,
    error: normalizeText(_0x57b883.error)
  };
}
function normalizeSourceCharacter(_0x3d6ce0 = {}, _0x512f2d = 0) {
  return {
    id: normalizeText(firstDefined(_0x3d6ce0.id, _0x3d6ce0.ref, _0x3d6ce0.sourceCharacterId)) || "source-character-" + (_0x512f2d + 1),
    name: normalizeText(firstDefined(_0x3d6ce0.name, _0x3d6ce0.label, _0x3d6ce0.title)) || "原人物" + (_0x512f2d + 1),
    imageRefs: normalizeImageRefs(firstDefined(_0x3d6ce0.imageRefs, _0x3d6ce0.keyframeRefs, _0x3d6ce0.images)),
    confidence: normalizeConfidence(firstDefined(_0x3d6ce0.confidence, _0x3d6ce0.identityConfidence)),
    reviewRequired: Boolean(firstDefined(_0x3d6ce0.reviewRequired, _0x3d6ce0.needsReview, false)),
    identityReviewStatus: IDENTITY_REVIEW_STATUSES.has(normalizeText(_0x3d6ce0.identityReviewStatus)) ? normalizeText(_0x3d6ce0.identityReviewStatus) : firstDefined(_0x3d6ce0.reviewRequired, _0x3d6ce0.needsReview, false) ? "needs_review" : "auto",
    memberCount: Math.max(0, Math.trunc(normalizeNonNegativeNumber(_0x3d6ce0.memberCount))),
    exemplarShotId: normalizeText(_0x3d6ce0.exemplarShotId),
    exemplarPersonId: normalizeText(_0x3d6ce0.exemplarPersonId),
    ambiguousIdentityIds: toArray(_0x3d6ce0.ambiguousIdentityIds).map(normalizeText).filter(Boolean),
    notes: normalizeText(firstDefined(_0x3d6ce0.notes, _0x3d6ce0.description))
  };
}
function normalizeMappings(_0xf0a54b) {
  const _0x1e3265 = Array.isArray(_0xf0a54b) ? _0xf0a54b : _0xf0a54b && typeof _0xf0a54b === "object" ? Object.entries(_0xf0a54b).map(([_0x78448c, _0x19326e]) => ({
    sourceCharacterId: _0x78448c,
    targetCharacterId: _0x19326e
  })) : [];
  const map = new Map();
  _0x1e3265.forEach(_0x2097b1 => {
    const text = normalizeText(firstDefined(_0x2097b1?.sourceCharacterId, _0x2097b1?.source_character_id, _0x2097b1?.source));
    const text2 = normalizeText(firstDefined(_0x2097b1?.targetCharacterId, _0x2097b1?.target_character_id, _0x2097b1?.target));
    if (!text || !text2) {
      return;
    }
    map.set(text, {
      sourceCharacterId: text,
      targetCharacterId: text2
    });
  });
  return [...map.values()];
}
function normalizeAudio(_0x3ad7fe = {}) {
  return {
    strategy: "full_replace",
    originalAudioRef: normalizeText(_0x3ad7fe.originalAudioRef),
    replacementAudioRef: normalizeText(_0x3ad7fe.replacementAudioRef),
    previewTrack: AUDIO_TRACKS.has(_0x3ad7fe.previewTrack) ? _0x3ad7fe.previewTrack : "replacement",
    exportTrack: AUDIO_TRACKS.has(_0x3ad7fe.exportTrack) ? _0x3ad7fe.exportTrack : "replacement",
    composeStatus: normalizeGenerationStatus(_0x3ad7fe.composeStatus),
    selectedSourceId: normalizeText(_0x3ad7fe.selectedSourceId),
    voiceStudioState: normalizePlainObject(_0x3ad7fe.voiceStudioState),
    voiceSeparationsBySourceId: normalizePersonReplacementVoiceSeparationsBySourceId(_0x3ad7fe.voiceSeparationsBySourceId)
  };
}
export function normalizePersonReplacementProject(response_5a6362 = {}) {
  const text = normalizeText(response_5a6362.status);
  const _0x2a0222 = toArray(firstDefined(response_5a6362.characters, response_5a6362.targetCharacters, [])).map(normalizeTargetCharacter);
  const source = normalizeSource({
    ...(response_5a6362.source || {}),
    videoRef: firstDefined(response_5a6362.source?.videoRef, response_5a6362.videoRef, response_5a6362.sourceVideoRef),
    fileName: firstDefined(response_5a6362.source?.fileName, response_5a6362.source?.name, response_5a6362.fileName),
    durationSec: firstDefined(response_5a6362.source?.durationSec, response_5a6362.durationSec)
  });
  const _0x458dbb = (Array.isArray(response_5a6362.sources) && response_5a6362.sources.length ? response_5a6362.sources : source.videoRef || source.fileName ? [source] : []).map(normalizeSource).sort((_0x5dcfe7, _0x1346b2) => _0x5dcfe7.order - _0x1346b2.order);
  const _0x246378 = _0x458dbb[0] || source;
  const text3 = normalizeText(response_5a6362.settings?.replacementImageModelId) || PERSON_REPLACEMENT_DEFAULT_IMAGE_MODEL_ID;
  const modelProvider = resolveModelProvider(text3, normalizeText(response_5a6362.settings?.replacementImageProvider));
  const modelProviderProfileSelectionPatch = buildModelProviderProfileSelectionPatch({
    model: text3,
    providerProfileId: response_5a6362.settings?.replacementImageProviderProfileId,
    providerProfileIdByModel: response_5a6362.settings?.replacementImageProviderProfileIdByModel
  }, text3, response_5a6362.settings?.replacementImageProviderProfileId);
  const text4 = normalizeText(response_5a6362.settings?.characterImageModelId) || PERSON_REPLACEMENT_DEFAULT_IMAGE_MODEL_ID;
  const modelProviderProfileSelectionPatch2 = buildModelProviderProfileSelectionPatch({
    model: text4,
    providerProfileId: response_5a6362.settings?.characterImageProviderProfileId,
    providerProfileIdByModel: response_5a6362.settings?.characterImageProviderProfileIdByModel
  }, text4, response_5a6362.settings?.characterImageProviderProfileId);
  const text2 = normalizeText(response_5a6362.settings?.replacementModelId);
  const personReplacementVideoModelId = resolvePersonReplacementVideoModelId(text2);
  const _0x5197fa = Boolean(text2 && text2 !== personReplacementVideoModelId);
  const personReplacementVideoInputMode = normalizePersonReplacementVideoInputMode(response_5a6362.settings?.replacementVideoInputMode);
  const personReplacementVideoParameterPolicy = resolvePersonReplacementVideoParameterPolicy({
    modelId: personReplacementVideoModelId,
    inputMode: personReplacementVideoInputMode,
    generationParams: _0x5197fa ? {} : normalizePlainObject(response_5a6362.settings?.replacementVideoGenerationParams)
  });
  const modelProviderProfileSelectionPatch3 = buildModelProviderProfileSelectionPatch({
    model: personReplacementVideoModelId,
    providerProfileId: response_5a6362.settings?.replacementVideoProviderProfileId,
    providerProfileIdByModel: response_5a6362.settings?.replacementVideoProviderProfileIdByModel
  }, personReplacementVideoModelId, response_5a6362.settings?.replacementVideoProviderProfileId);
  const _0x449c7b = reconcilePersonReplacementVideoReferenceSelections(toArray(response_5a6362.shots).map(normalizePersonReplacementShot));
  return {
    schemaVersion: PERSON_REPLACEMENT_SCHEMA_VERSION,
    id: normalizeText(response_5a6362.id),
    title: normalizeText(response_5a6362.title) || "未命名人物替换项目",
    status: STATUS_INDEX.has(text) ? text : "draft",
    source: _0x246378,
    sources: _0x458dbb,
    settings: {
      replacementModelId: personReplacementVideoModelId,
      replacementVideoInputMode: personReplacementVideoInputMode,
      replacementImageModelId: text3,
      replacementImageProvider: modelProvider,
      replacementImageProviderProfileId: modelProviderProfileSelectionPatch.providerProfileId,
      replacementImageProviderProfileIdByModel: modelProviderProfileSelectionPatch.providerProfileIdByModel,
      replacementVideoProviderProfileId: modelProviderProfileSelectionPatch3.providerProfileId,
      replacementVideoProviderProfileIdByModel: modelProviderProfileSelectionPatch3.providerProfileIdByModel,
      characterImageModelId: text4,
      characterImageProvider: normalizeText(response_5a6362.settings?.characterImageProvider) || "apimart",
      characterImageProviderProfileId: modelProviderProfileSelectionPatch2.providerProfileId,
      characterImageProviderProfileIdByModel: modelProviderProfileSelectionPatch2.providerProfileIdByModel,
      characterImageGenerationParams: normalizePlainObject(response_5a6362.settings?.characterImageGenerationParams),
      characterImageGenerationParamsByModel: normalizeParamsByModel(response_5a6362.settings?.characterImageGenerationParamsByModel),
      replacementImageGenerationParams: normalizePlainObject(response_5a6362.settings?.replacementImageGenerationParams),
      replacementImageGenerationParamsByModel: normalizeParamsByModel(response_5a6362.settings?.replacementImageGenerationParamsByModel),
      replacementPromptEnhancementEnabled: response_5a6362.settings?.replacementPromptEnhancementEnabled === true,
      replacementVideoGenerationParams: personReplacementVideoParameterPolicy.generationParams,
      smartClipMode: normalizeSmartClipMode(firstDefined(response_5a6362.settings?.smartClipMode, "balanced")),
      smartClipFps: normalizeSmartClipFps(response_5a6362.settings?.smartClipFps),
      processingMode: response_5a6362.settings?.processingMode === "skip" ? "skip" : "cut",
      automationMode: response_5a6362.settings?.automationMode === "auto" ? "auto" : "review",
      confidenceThreshold: normalizeConfidence(firstDefined(response_5a6362.settings?.confidenceThreshold, 0.75)),
      identityAutoThreshold: normalizeConfidence(firstDefined(response_5a6362.settings?.identityAutoThreshold, 0.78)),
      identityReviewThreshold: normalizeConfidence(firstDefined(response_5a6362.settings?.identityReviewThreshold, 0.68)),
      identityAmbiguityMargin: normalizeConfidence(firstDefined(response_5a6362.settings?.identityAmbiguityMargin, 0.06))
    },
    characters: _0x2a0222,
    scenes: toArray(response_5a6362.scenes).map(normalizeTargetScene),
    audioAssets: toArray(response_5a6362.audioAssets).map(normalizeProjectAudioAsset).filter(_0x414ea0 => _0x414ea0.audioUrl),
    sourceCharacters: toArray(response_5a6362.sourceCharacters).map(normalizeSourceCharacter),
    mappings: normalizeMappings(response_5a6362.mappings),
    shots: _0x449c7b,
    audio: normalizeAudio(response_5a6362.audio),
    output: {
      originalMasterRef: normalizeText(response_5a6362.output?.originalMasterRef),
      visualMasterRef: normalizeText(response_5a6362.output?.visualMasterRef),
      finalVideoRef: normalizeText(response_5a6362.output?.finalVideoRef),
      finalAudioTrack: AUDIO_TRACKS.has(response_5a6362.output?.finalAudioTrack) ? response_5a6362.output.finalAudioTrack : "",
      composeStatus: normalizeGenerationStatus(response_5a6362.output?.composeStatus),
      composedShotIds: toArray(response_5a6362.output?.composedShotIds).map(normalizeText).filter(Boolean),
      canvasBinding: normalizePlainObject(response_5a6362.output?.canvasBinding)
    },
    archivedAt: normalizeNonNegativeNumber(response_5a6362.archivedAt),
    createdAt: normalizeText(response_5a6362.createdAt),
    updatedAt: normalizeText(response_5a6362.updatedAt)
  };
}
export function createPersonReplacementProject(_0x3e49b1 = {}) {
  return normalizePersonReplacementProject(_0x3e49b1);
}
export function canTransitionPersonReplacementProject(_0x475724, _0x42340f) {
  const _0x3c4b4b = STATUS_INDEX.get(normalizeText(_0x475724));
  const _0x147911 = STATUS_INDEX.get(normalizeText(_0x42340f));
  if (_0x3c4b4b === undefined || _0x147911 === undefined) {
    return false;
  }
  return _0x147911 === _0x3c4b4b || _0x147911 === _0x3c4b4b + 1;
}
export function transitionPersonReplacementProject(_0x310a4c, _0x3d7dd1) {
  const personReplacementProject = normalizePersonReplacementProject(_0x310a4c);
  if (!canTransitionPersonReplacementProject(personReplacementProject.status, _0x3d7dd1)) {
    throw new Error("[personReplacementProject] invalid status transition: " + personReplacementProject.status + " -> " + normalizeText(_0x3d7dd1));
  }
  return {
    ...personReplacementProject,
    status: normalizeText(_0x3d7dd1)
  };
}
export function setPersonReplacementCharacterMapping(_0x2d1856, {
  sourceCharacterId: _0x5729c9,
  targetCharacterId: _0x157898
} = {}) {
  const personReplacementProject = normalizePersonReplacementProject(_0x2d1856);
  const text = normalizeText(_0x5729c9);
  const text2 = normalizeText(_0x157898);
  if (!text) {
    throw new Error("[personReplacementProject] sourceCharacterId is required");
  }
  const _0x383e0f = personReplacementProject.mappings.filter(_0x1c2133 => _0x1c2133.sourceCharacterId !== text);
  if (text2) {
    _0x383e0f.push({
      sourceCharacterId: text,
      targetCharacterId: text2
    });
  }
  return {
    ...personReplacementProject,
    mappings: _0x383e0f
  };
}
export function resolvePersonReplacementTargetCharacterId(_0x541a59, _0x1bd01e) {
  const personReplacementProject = normalizePersonReplacementProject(_0x541a59);
  const _0x1ad678 = _0x1bd01e && typeof _0x1bd01e === "object" ? _0x1bd01e : null;
  const text = normalizeText(_0x1ad678?.targetCharacterId);
  if (text) {
    return text;
  }
  if (_0x1ad678?.projectMappingDisabled === true) {
    return "";
  }
  const text2 = normalizeText(_0x1ad678 ? _0x1ad678.sourceCharacterId : _0x1bd01e);
  return personReplacementProject.mappings.find(_0x55a5ff => _0x55a5ff.sourceCharacterId === text2)?.targetCharacterId || "";
}
export function getPersonReplacementCrossRoleSourceCharacterIds(_0x5c66ba = {}) {
  const map = new Map();
  toArray(_0x5c66ba?.shots).forEach(_0x48f4cb => {
    toArray(_0x48f4cb?.people).forEach(_0xec854c => {
      const text = normalizeText(_0xec854c?.sourceCharacterId);
      const text2 = normalizeText(_0xec854c?.label);
      if (!text || !text2) {
        return;
      }
      const set = map.get(text) || new Set();
      set.add(text2);
      map.set(text, set);
    });
  });
  return new Set([...map.entries()].filter(([, _0x179aff]) => _0x179aff.size > 1).map(([_0xceb2e]) => _0xceb2e));
}
export function getPersonReplacementBindingOccurrences(_0x44a098, {
  shotId = "",
  personId = ""
} = {}) {
  const text = normalizeText(shotId);
  const text2 = normalizeText(personId);
  const _0x6618f0 = toArray(_0x44a098?.shots);
  const _0x2cfd15 = _0x6618f0.find(_0x4c0011 => normalizeText(_0x4c0011?.id) === text);
  const _0x5677da = toArray(_0x2cfd15?.people).find(_0x94e772 => normalizeText(_0x94e772?.id) === text2);
  if (!_0x5677da) {
    return [];
  }
  const text3 = normalizeText(_0x5677da.sourceCharacterId);
  const text4 = normalizeText(_0x5677da.label);
  return _0x6618f0.flatMap(_0x5c2a39 => toArray(_0x5c2a39?.people).flatMap(_0x3b97ca => {
    const text5 = normalizeText(_0x5c2a39?.id);
    const text6 = normalizeText(_0x3b97ca?.id);
    const _0x1c23e6 = text5 === text && text6 === text2;
    const _0x1f1a70 = text4 ? normalizeText(_0x3b97ca?.label) === text4 : Boolean(text3 && normalizeText(_0x3b97ca?.sourceCharacterId) === text3);
    if (!_0x1c23e6 && !_0x1f1a70) {
      return [];
    }
    return [{
      shotId: text5,
      personId: text6,
      sourceCharacterId: normalizeText(_0x3b97ca?.sourceCharacterId)
    }];
  }));
}
function collectSourceIdentityOccurrences(_0x5d1315, _0x15cf37) {
  const text = normalizeText(_0x15cf37);
  return toArray(_0x5d1315?.shots).flatMap(_0x23d421 => toArray(_0x23d421?.people).filter(_0x5bc12f => normalizeText(_0x5bc12f?.sourceCharacterId) === text).map(_0x594d7a => ({
    shot: _0x23d421,
    person: _0x594d7a
  })));
}
export function mergePersonReplacementSourceCharacters(_0x3ed110, {
  sourceCharacterIds = [],
  keepSourceCharacterId = ""
} = {}) {
  const _0x1ef65c = [...new Set(toArray(sourceCharacterIds).map(normalizeText).filter(Boolean))];
  if (_0x1ef65c.length < 2) {
    throw new Error("合并人物至少需要选择两个身份");
  }
  const set = new Set(_0x1ef65c);
  const _0x41c4b7 = set.has(normalizeText(keepSourceCharacterId)) ? normalizeText(keepSourceCharacterId) : _0x1ef65c[0];
  for (const _0x576176 of toArray(_0x3ed110?.shots)) {
    const _0x364896 = toArray(_0x576176?.people).filter(_0x4f7714 => set.has(normalizeText(_0x4f7714?.sourceCharacterId)));
    if (_0x364896.length > 1) {
      throw new Error("同一镜头中同时出现的人物不能合并为同一身份");
    }
  }
  const set2 = new Set();
  toArray(_0x3ed110?.mappings).forEach(_0x30dec1 => {
    if (set.has(normalizeText(_0x30dec1?.sourceCharacterId)) && _0x30dec1?.targetCharacterId) {
      set2.add(normalizeText(_0x30dec1.targetCharacterId));
    }
  });
  toArray(_0x3ed110?.shots).forEach(_0x41be5e => toArray(_0x41be5e?.people).forEach(_0x59c56b => {
    if (set.has(normalizeText(_0x59c56b?.sourceCharacterId)) && _0x59c56b?.targetCharacterId) {
      set2.add(normalizeText(_0x59c56b.targetCharacterId));
    }
  }));
  if (set2.size > 1) {
    throw new Error("所选人物已经映射到不同目标人物，请先统一映射后再合并");
  }
  const _0x52a36a = [...set2][0] || "";
  const _0x1c355c = toArray(_0x3ed110?.sourceCharacters);
  const _0x73fc53 = _0x1c355c.filter(_0x51e06f => set.has(_0x51e06f.id));
  const _0x217a22 = _0x73fc53.find(_0xdfceda => _0xdfceda.id === _0x41c4b7) || _0x73fc53[0] || {
    id: _0x41c4b7,
    name: "原人物"
  };
  const _0x4706e0 = {
    ..._0x217a22,
    id: _0x41c4b7,
    imageRefs: [...new Set(_0x73fc53.flatMap(_0x145f14 => toArray(_0x145f14.imageRefs)))],
    confidence: _0x73fc53.length ? Math.min(..._0x73fc53.map(_0x4e3e3b => normalizeConfidence(_0x4e3e3b.confidence))) : 0,
    reviewRequired: false,
    identityReviewStatus: "confirmed",
    memberCount: _0x73fc53.reduce((_0x5e27cc, _0x125cdf) => _0x5e27cc + Math.max(0, Number(_0x125cdf.memberCount) || 0), 0),
    ambiguousIdentityIds: [...new Set(_0x73fc53.flatMap(_0x5e1695 => toArray(_0x5e1695.ambiguousIdentityIds)))].filter(_0x32c1d5 => !set.has(_0x32c1d5)),
    notes: "人工合并人物身份"
  };
  const _0x17aec6 = toArray(_0x3ed110?.mappings).filter(_0xf16b47 => !set.has(normalizeText(_0xf16b47?.sourceCharacterId)));
  if (_0x52a36a) {
    _0x17aec6.push({
      sourceCharacterId: _0x41c4b7,
      targetCharacterId: _0x52a36a
    });
  }
  return {
    ..._0x3ed110,
    shots: toArray(_0x3ed110?.shots).map(_0x425881 => ({
      ..._0x425881,
      people: toArray(_0x425881?.people).map(_0x4656a2 => set.has(normalizeText(_0x4656a2?.sourceCharacterId)) ? {
        ..._0x4656a2,
        sourceCharacterId: _0x41c4b7,
        label: _0x217a22.name || _0x4656a2.label,
        targetCharacterId: _0x52a36a || _0x4656a2.targetCharacterId || "",
        identityReviewStatus: "confirmed",
        identityReviewRequired: false,
        identityMethod: "manual",
        ambiguousIdentityIds: toArray(_0x4656a2.ambiguousIdentityIds).filter(_0x3a3374 => !set.has(_0x3a3374))
      } : _0x4656a2)
    })),
    sourceCharacters: [..._0x1c355c.filter(_0x1b0060 => !set.has(_0x1b0060.id)), _0x4706e0],
    mappings: _0x17aec6
  };
}
export function splitPersonReplacementSourceCharacter(_0x48e039, {
  sourceCharacterId: _0x1e0b00,
  occurrences = [],
  newSourceCharacterId = ""
} = {}) {
  const text = normalizeText(_0x1e0b00);
  if (!text) {
    throw new Error("拆分人物缺少原身份");
  }
  const set = new Set(toArray(occurrences).map(_0x4bf57e => normalizeText(_0x4bf57e?.shotId) + ":" + normalizeText(_0x4bf57e?.personId)).filter(_0x1f3610 => _0x1f3610 !== ":"));
  if (!set.size) {
    throw new Error("请先选择要拆分的人物框");
  }
  const sourceIdentityOccurrences = collectSourceIdentityOccurrences(_0x48e039, text);
  const _0x2caa53 = sourceIdentityOccurrences.filter(({
    shot: _0x324691,
    person: _0x4e7332
  }) => set.has(_0x324691.id + ":" + _0x4e7332.id));
  if (!_0x2caa53.length) {
    throw new Error("没有找到要拆分的人物框");
  }
  if (_0x2caa53.length >= sourceIdentityOccurrences.length && sourceIdentityOccurrences.length > 1) {
    throw new Error("不能把该身份的全部人物框拆分出去");
  }
  if (sourceIdentityOccurrences.length === 1) {
    const person = _0x2caa53[0].person;
    const text2 = normalizeText(person.label) || formatPersonReplacementPersonLabel(0);
    return {
      ..._0x48e039,
      shots: toArray(_0x48e039?.shots).map(_0x53ab3b => ({
        ..._0x53ab3b,
        people: toArray(_0x53ab3b?.people).map(_0x2cedad => normalizeText(_0x2cedad?.sourceCharacterId) === text ? {
          ..._0x2cedad,
          label: text2,
          identityReviewStatus: "needs_review",
          identityReviewRequired: true,
          identityMethod: "manual",
          ambiguousIdentityIds: []
        } : _0x2cedad)
      })),
      sourceCharacters: toArray(_0x48e039?.sourceCharacters).map(_0x2a7a39 => _0x2a7a39.id === text ? {
        ..._0x2a7a39,
        name: text2,
        reviewRequired: true,
        identityReviewStatus: "needs_review",
        ambiguousIdentityIds: [],
        notes: "人工纠正人物身份"
      } : _0x2a7a39)
    };
  }
  const set2 = new Set(toArray(_0x48e039?.sourceCharacters).map(_0x3e91e2 => _0x3e91e2.id));
  let text2 = normalizeText(newSourceCharacterId) || text + "-split-" + (set2.size + 1);
  let _0x1553a9 = 2;
  while (set2.has(text2)) {
    text2 = text + "-split-" + (set2.size + _0x1553a9);
    _0x1553a9 += 1;
  }
  const _0x1141d4 = toArray(_0x48e039?.sourceCharacters).find(_0x3023ba => _0x3023ba.id === text) || {
    id: text,
    name: "原人物"
  };
  const _0x1fe6ea = [...new Set(_0x2caa53.map(({
    shot: _0x18ef6d
  }) => _0x18ef6d.keyframeRef).filter(Boolean))];
  const text3 = normalizeText(_0x2caa53[0].person.label) || normalizeText(_0x1141d4.name) || formatPersonReplacementPersonLabel(0);
  return {
    ..._0x48e039,
    shots: toArray(_0x48e039?.shots).map(_0x35ad59 => ({
      ..._0x35ad59,
      people: toArray(_0x35ad59?.people).map(_0x51c7d9 => normalizeText(_0x51c7d9?.sourceCharacterId) === text && set.has(_0x35ad59.id + ":" + _0x51c7d9.id) ? {
        ..._0x51c7d9,
        sourceCharacterId: text2,
        label: text3,
        targetCharacterId: "",
        targetAppearanceId: "",
        identityReviewStatus: "needs_review",
        identityReviewRequired: true,
        identityMethod: "manual",
        ambiguousIdentityIds: []
      } : _0x51c7d9)
    })),
    sourceCharacters: [...toArray(_0x48e039?.sourceCharacters).map(_0x2bc7c0 => _0x2bc7c0.id === text ? {
      ..._0x2bc7c0,
      memberCount: Math.max(0, (Number(_0x2bc7c0.memberCount) || sourceIdentityOccurrences.length) - _0x2caa53.length)
    } : _0x2bc7c0), {
      id: text2,
      name: text3,
      imageRefs: _0x1fe6ea,
      confidence: Math.min(..._0x2caa53.map(({
        person: _0x1ecdbe
      }) => normalizeConfidence(_0x1ecdbe.identityConfidence))),
      reviewRequired: true,
      identityReviewStatus: "needs_review",
      memberCount: _0x2caa53.length,
      exemplarShotId: _0x2caa53[0].shot.id,
      exemplarPersonId: _0x2caa53[0].person.id,
      ambiguousIdentityIds: [],
      notes: "人工拆分人物身份"
    }],
    mappings: toArray(_0x48e039?.mappings).filter(_0x5ae8b4 => normalizeText(_0x5ae8b4?.sourceCharacterId) !== text2)
  };
}
export function confirmPersonReplacementSourceCharacter(_0x44b463, {
  sourceCharacterId: _0x2d04ce,
  targetSourceCharacterId = "",
  shotId = "",
  personId = "",
  label = "",
  orientation = ""
} = {}) {
  const text = normalizeText(_0x2d04ce);
  if (!text) {
    throw new Error("确认人物缺少身份");
  }
  const text5 = normalizeText(targetSourceCharacterId) || text;
  const text2 = normalizeText(shotId);
  const text3 = normalizeText(personId);
  const text4 = normalizeText(label);
  const personReplacementOrientation = normalizePersonReplacementOrientation(orientation);
  const _0x5cd1b2 = text5 !== text;
  if (_0x5cd1b2 && (!text2 || !text3)) {
    throw new Error("切换人物身份时必须指定当前人物框");
  }
  const _0x7f4e70 = toArray(_0x44b463?.sourceCharacters);
  const _0x35ab15 = _0x7f4e70.some(_0x129a71 => normalizeText(_0x129a71?.id) === text5) || toArray(_0x44b463?.shots).some(_0x450888 => toArray(_0x450888?.people).some(_0x19efb2 => normalizeText(_0x19efb2?.sourceCharacterId) === text5));
  if (_0x5cd1b2 && !_0x35ab15) {
    throw new Error("选择的人物身份不存在");
  }
  const _0x9fd966 = toArray(_0x44b463?.shots).find(_0x5d0ef4 => normalizeText(_0x5d0ef4?.id) === text2);
  const _0xcd9b1e = toArray(_0x9fd966?.people).find(_0x4ae610 => normalizeText(_0x4ae610?.id) === text3);
  if (_0x5cd1b2 && (!_0xcd9b1e || normalizeText(_0xcd9b1e.sourceCharacterId) !== text)) {
    throw new Error("没有找到要切换身份的人物框");
  }
  const _0x126044 = _0x5cd1b2 && toArray(_0x9fd966?.people).some(_0xf339fb => normalizeText(_0xf339fb?.id) !== text3 && normalizeText(_0xf339fb?.sourceCharacterId) === text5);
  const _0x2437a4 = toArray(_0x44b463?.mappings).find(_0x5d376c => normalizeText(_0x5d376c?.sourceCharacterId) === text5);
  const _0x5940da = toArray(_0x44b463?.shots).flatMap(_0x57b6ea => toArray(_0x57b6ea?.people)).find(_0x20abe9 => normalizeText(_0x20abe9?.sourceCharacterId) === text5 && normalizeText(_0x20abe9?.targetCharacterId));
  const text6 = normalizeText(_0x2437a4?.targetCharacterId) || normalizeText(_0x5940da?.targetCharacterId);
  const _0x16c6d6 = text6 ? normalizeText(toArray(_0x44b463?.shots).flatMap(_0x2250fa => toArray(_0x2250fa?.people)).find(_0x6ff4be => normalizeText(_0x6ff4be?.sourceCharacterId) === text5 && normalizeText(_0x6ff4be?.targetCharacterId) === text6 && normalizeText(_0x6ff4be?.targetAppearanceId))?.targetAppearanceId) : "";
  const _0x345a21 = toArray(_0x44b463?.shots).map(_0x93fc11 => ({
    ..._0x93fc11,
    people: toArray(_0x93fc11?.people).map(_0x694286 => {
      const _0x524cca = normalizeText(_0x694286?.sourceCharacterId) === text;
      if (!_0x524cca) {
        return _0x694286;
      }
      const _0x3fe7af = (!text2 || _0x93fc11.id === text2) && (!text3 || _0x694286.id === text3);
      if (_0x5cd1b2 && !_0x3fe7af) {
        return _0x694286;
      }
      const _0x4371ef = _0x5cd1b2 && !_0x126044;
      return {
        ..._0x694286,
        ...(_0x3fe7af ? {
          sourceCharacterId: _0x4371ef ? text5 : _0x694286.sourceCharacterId,
          label: text4 || _0x694286.label,
          ...(_0x4371ef ? {
            targetCharacterId: text6,
            targetAppearanceId: _0x16c6d6,
            identityMethod: "manual"
          } : {})
        } : {}),
        orientation: orientation && _0x3fe7af ? personReplacementOrientation : _0x694286.orientation,
        orientationConfidence: orientation && _0x3fe7af ? 1 : _0x694286.orientationConfidence,
        orientationModelId: orientation && _0x3fe7af ? "" : _0x694286.orientationModelId,
        identityReviewStatus: "confirmed",
        identityReviewRequired: false,
        ambiguousIdentityIds: []
      };
    })
  }));
  const set = new Set(_0x345a21.flatMap(_0x43be38 => toArray(_0x43be38.people).map(_0x3f7ef0 => normalizeText(_0x3f7ef0?.sourceCharacterId))).filter(Boolean));
  return {
    ..._0x44b463,
    shots: _0x345a21,
    sourceCharacters: _0x7f4e70.map(_0x3fca22 => normalizeText(_0x3fca22?.id) === text5 ? {
      ..._0x3fca22,
      name: text4 || _0x3fca22.name,
      reviewRequired: false,
      identityReviewStatus: "confirmed",
      ambiguousIdentityIds: []
    } : _0x3fca22).filter(_0x1ec027 => !_0x5cd1b2 || normalizeText(_0x1ec027?.id) !== text || set.has(text)),
    mappings: toArray(_0x44b463?.mappings).filter(_0x183701 => !_0x5cd1b2 || normalizeText(_0x183701?.sourceCharacterId) !== text || set.has(text))
  };
}
export function normalizePersonReplacementAiAnalysis(_0x4a4bb3, {
  existingShots = []
} = {}) {
  const _0x42c55f = unwrapAiAnalysis(_0x4a4bb3);
  let _0x22bb68;
  if (Array.isArray(_0x42c55f)) {
    _0x22bb68 = _0x42c55f;
  } else {
    _0x22bb68 = firstDefined(_0x42c55f?.shots, _0x42c55f?.segments, _0x42c55f?.clips, _0x42c55f?.keyframes);
    if (!Array.isArray(_0x22bb68)) {
      _0x22bb68 = _0x42c55f && typeof _0x42c55f === "object" ? [_0x42c55f] : [];
    }
  }
  const _0x19232a = toArray(existingShots).map(normalizePersonReplacementShot);
  return _0x22bb68.map((_0x1a8762, _0x1ee029) => {
    const text = normalizeText(firstDefined(_0x1a8762?.id, _0x1a8762?.shotId, _0x1a8762?.shot_id, _0x1a8762?.segmentId, _0x1a8762?.clipId));
    const _0x2c3d97 = _0x19232a.find(_0x2c9405 => _0x2c9405.id === text) || _0x19232a[_0x1ee029] || {};
    return normalizePersonReplacementShot({
      ..._0x2c3d97,
      ..._0x1a8762,
      id: text || _0x2c3d97.id,
      people: extractPeople(_0x1a8762),
      analysisStatus: "succeeded"
    }, _0x1ee029);
  });
}
