import { formatPersonReplacementPersonLabel, isGeneratedPersonReplacementLabel, PERSON_REPLACEMENT_ORIENTATIONS } from "./personReplacementProject.js";
import { assignPersonReplacementPromptIndexes } from "./personReplacementPromptIdentity.js";
export const PERSON_REPLACEMENT_CUSTOM_LABEL_VALUE = "__person_replacement_custom_label__";
function normalizeText(_0x84ec08) {
  return String(_0x84ec08 ?? "").trim();
}
function getPersonReplacementBoundingBox(_0x5bcd3d = {}) {
  return _0x5bcd3d.locator?.bbox || _0x5bcd3d.bbox || null;
}
function comparePersonReplacementPeopleByPosition(_0x5713f4, _0x4c0fbb) {
  const personReplacementBoundingBox = getPersonReplacementBoundingBox(_0x5713f4);
  const personReplacementBoundingBox2 = getPersonReplacementBoundingBox(_0x4c0fbb);
  const _0x5be378 = personReplacementBoundingBox ? Number(personReplacementBoundingBox.x) + Number(personReplacementBoundingBox.width) / 2 : Infinity;
  const _0x46c7e0 = personReplacementBoundingBox2 ? Number(personReplacementBoundingBox2.x) + Number(personReplacementBoundingBox2.width) / 2 : Infinity;
  const _0x3003c8 = personReplacementBoundingBox ? Number(personReplacementBoundingBox.y) + Number(personReplacementBoundingBox.height) / 2 : Infinity;
  const _0x35b841 = personReplacementBoundingBox2 ? Number(personReplacementBoundingBox2.y) + Number(personReplacementBoundingBox2.height) / 2 : Infinity;
  return _0x5be378 - _0x46c7e0 || _0x3003c8 - _0x35b841 || normalizeText(_0x5713f4.id).localeCompare(normalizeText(_0x4c0fbb.id), "zh-CN");
}
export function getPersonReplacementIdentityCorrectionDraftKey(_0x3cf7e1, _0x414ef6) {
  const text = normalizeText(_0x3cf7e1);
  const text2 = normalizeText(_0x414ef6);
  if (text && text2) {
    return text + ":" + text2;
  } else {
    return "";
  }
}
export function normalizePersonReplacementIdentityCorrectionDrafts(_0x7c8b26 = {}, _0x5a7661 = [], _0x5ec5da = []) {
  const _0xb66b70 = _0x7c8b26 && typeof _0x7c8b26 === "object" && !Array.isArray(_0x7c8b26) ? _0x7c8b26 : {};
  const set = new Set((Array.isArray(_0x5a7661) ? _0x5a7661 : []).flatMap(_0x3dd037 => (Array.isArray(_0x3dd037?.people) ? _0x3dd037.people : []).map(_0x12cae9 => getPersonReplacementIdentityCorrectionDraftKey(_0x3dd037.id, _0x12cae9.id))).filter(Boolean));
  const set2 = new Set([...(Array.isArray(_0x5ec5da) ? _0x5ec5da : []).map(_0x30eb11 => normalizeText(_0x30eb11?.id)), ...(Array.isArray(_0x5a7661) ? _0x5a7661 : []).flatMap(_0x293c2b => (Array.isArray(_0x293c2b?.people) ? _0x293c2b.people : []).map(_0xa6112 => normalizeText(_0xa6112?.sourceCharacterId)))].filter(Boolean));
  return Object.fromEntries(Object.entries(_0xb66b70).flatMap(([_0x4dd07d, _0x154fb9]) => {
    if (!set.has(_0x4dd07d) || !_0x154fb9 || typeof _0x154fb9 !== "object") {
      return [];
    }
    const text = normalizeText(_0x154fb9.label);
    const text2 = normalizeText(_0x154fb9.sourceCharacterId);
    const _0x533648 = PERSON_REPLACEMENT_ORIENTATIONS.includes(normalizeText(_0x154fb9.orientation)) && normalizeText(_0x154fb9.orientation) !== "unknown" ? normalizeText(_0x154fb9.orientation) : "";
    if (!text && !_0x533648 && !set2.has(text2)) {
      return [];
    }
    return [[_0x4dd07d, {
      ...(text ? {
        label: text
      } : {}),
      ...(set2.has(text2) ? {
        sourceCharacterId: text2
      } : {}),
      ...(_0x533648 ? {
        orientation: _0x533648
      } : {})
    }]];
  }));
}
export function getPersonReplacementReusableLabels(_0x488a64 = {}) {
  const _0x231564 = [];
  const set = new Set();
  const set2 = new Set(Array.isArray(_0x488a64.workspace?.removedCustomPersonLabels) ? _0x488a64.workspace.removedCustomPersonLabels.map(normalizeText).filter(Boolean) : []);
  (Array.isArray(_0x488a64.shots) ? _0x488a64.shots : []).forEach(_0x12c201 => {
    (Array.isArray(_0x12c201?.people) ? _0x12c201.people : []).forEach(_0x2d5d76 => {
      const text = normalizeText(_0x2d5d76?.label);
      if (!text || set2.has(text) || set.has(text)) {
        return;
      }
      set.add(text);
      _0x231564.push(text);
    });
  });
  return _0x231564;
}
export function resolvePersonReplacementLabelSourceCharacterId(_0x3d18f4 = {}, _0x816f91 = "") {
  const text = normalizeText(_0x816f91);
  if (!text) {
    return "";
  }
  for (const _0xb3abe8 of Array.isArray(_0x3d18f4.shots) ? _0x3d18f4.shots : []) {
    for (const _0xf5e790 of Array.isArray(_0xb3abe8?.people) ? _0xb3abe8.people : []) {
      if (normalizeText(_0xf5e790?.label) !== text) {
        continue;
      }
      const text2 = normalizeText(_0xf5e790?.sourceCharacterId);
      if (text2) {
        return text2;
      }
    }
  }
  return normalizeText((Array.isArray(_0x3d18f4.sourceCharacters) ? _0x3d18f4.sourceCharacters : []).find(_0x4de23a => normalizeText(_0x4de23a?.name) === text)?.id);
}
export function getPersonReplacementLabelOptions({
  labels = [],
  selectedLabel = "",
  removedLabels = [],
  project = {}
} = {}) {
  const text = normalizeText(selectedLabel);
  const set = new Set((Array.isArray(removedLabels) ? removedLabels : []).map(normalizeText).filter(Boolean));
  const _0xb25598 = [...new Set((Array.isArray(labels) ? labels : []).map(normalizeText).filter(Boolean))].filter(_0x3cd647 => !set.has(_0x3cd647));
  if (text && !set.has(text) && !_0xb25598.includes(text)) {
    _0xb25598.push(text);
  }
  return [..._0xb25598.map(_0x2102db => ({
    value: _0x2102db,
    label: _0x2102db,
    sourceCharacterId: resolvePersonReplacementLabelSourceCharacterId(project, _0x2102db),
    deletable: !isGeneratedPersonReplacementLabel(_0x2102db)
  })), {
    value: PERSON_REPLACEMENT_CUSTOM_LABEL_VALUE,
    label: "自定义"
  }];
}
export function getPersonReplacementBoxedPeople(_0x3befad = {}) {
  return (Array.isArray(_0x3befad?.people) ? _0x3befad.people : []).filter(_0x4487d4 => getPersonReplacementBoundingBox(_0x4487d4)).sort(comparePersonReplacementPeopleByPosition);
}
export function resolvePersonReplacementDetectionLabel(_0x553201, _0x48d1ef, _0x4738e9, _0x42930e) {
  const personReplacementIdentityCorrectionDraftKey = getPersonReplacementIdentityCorrectionDraftKey(_0x42930e, _0x553201?.id);
  const _0x3ba967 = _0x4738e9?.workspace?.identityCorrectionDrafts?.[personReplacementIdentityCorrectionDraftKey] || {};
  return normalizeText(_0x3ba967.label) || normalizeText(_0x553201?.label) || formatPersonReplacementPersonLabel(_0x48d1ef);
}
export function getPersonReplacementDuplicateRoleLabels(_0x17d846 = {}, _0x585797 = {}) {
  const text = normalizeText(_0x17d846?.id) || normalizeText(_0x585797?.workspace?.selectedShotId);
  const map = new Map();
  getPersonReplacementBoxedPeople(_0x17d846).forEach((_0x45ad23, _0x2928d4) => {
    const personReplacementDetectionLabel = resolvePersonReplacementDetectionLabel(_0x45ad23, _0x2928d4, _0x585797, text);
    map.set(personReplacementDetectionLabel, (map.get(personReplacementDetectionLabel) || 0) + 1);
  });
  return [...map.entries()].filter(([, _0x586fd3]) => _0x586fd3 > 1).map(([_0x186888]) => _0x186888);
}
export function buildPersonReplacementSourceCharacters(_0x5667a5, _0x5dfbe0 = []) {
  const map = new Map((Array.isArray(_0x5dfbe0) ? _0x5dfbe0 : []).map(_0xe18c40 => [normalizeText(_0xe18c40?.id), _0xe18c40]).filter(([_0x299875]) => _0x299875));
  const map2 = new Map();
  (Array.isArray(_0x5667a5) ? _0x5667a5 : []).forEach(_0x38a353 => {
    (Array.isArray(_0x38a353?.people) ? _0x38a353.people : []).forEach(_0x2d0f6d => {
      const text = normalizeText(_0x2d0f6d?.sourceCharacterId);
      if (!text) {
        return;
      }
      const _0x906246 = map.get(text) || {};
      const _0x2e1440 = map2.get(text) || {
        id: text,
        name: normalizeText(_0x906246.name) || normalizeText(_0x2d0f6d.label) || "原人物" + (map2.size + 1),
        imageRefs: [],
        confidenceValues: [],
        reviewRequired: false,
        identityReviewStatus: "auto",
        memberCount: 0,
        exemplarShotId: normalizeText(_0x906246.exemplarShotId) || _0x38a353.id,
        exemplarPersonId: normalizeText(_0x906246.exemplarPersonId) || _0x2d0f6d.id,
        ambiguousIdentityIds: new Set(_0x906246.ambiguousIdentityIds || []),
        notes: normalizeText(_0x906246.notes)
      };
      if (_0x38a353.keyframeRef && !_0x2e1440.imageRefs.includes(_0x38a353.keyframeRef)) {
        _0x2e1440.imageRefs.push(_0x38a353.keyframeRef);
      }
      _0x2e1440.memberCount += 1;
      _0x2e1440.confidenceValues.push(Number(_0x2d0f6d.identityConfidence) || 0);
      (_0x2d0f6d.ambiguousIdentityIds || []).forEach(_0x3b976d => {
        if (_0x3b976d) {
          _0x2e1440.ambiguousIdentityIds.add(_0x3b976d);
        }
      });
      if (_0x2d0f6d.identityReviewStatus === "needs_review" || _0x2d0f6d.identityReviewRequired === true) {
        _0x2e1440.reviewRequired = true;
        _0x2e1440.identityReviewStatus = "needs_review";
      } else if (_0x2e1440.identityReviewStatus !== "needs_review" && (_0x2d0f6d.identityReviewStatus === "confirmed" || _0x906246.identityReviewStatus === "confirmed")) {
        _0x2e1440.identityReviewStatus = "confirmed";
      }
      if (!_0x2e1440.notes) {
        _0x2e1440.notes = _0x2d0f6d.identityMethod === "osnet" ? "OSNet 跨镜头人物身份聚类" : _0x2d0f6d.identityMethod === "manual" ? "人工调整人物身份" : "自动检测人物身份";
      }
      map2.set(text, _0x2e1440);
    });
  });
  return [...map2.values()].map(_0x1b0cd3 => ({
    id: _0x1b0cd3.id,
    name: _0x1b0cd3.name,
    imageRefs: _0x1b0cd3.imageRefs,
    confidence: _0x1b0cd3.confidenceValues.length ? Math.min(..._0x1b0cd3.confidenceValues) : 0,
    reviewRequired: _0x1b0cd3.reviewRequired,
    identityReviewStatus: _0x1b0cd3.identityReviewStatus,
    memberCount: _0x1b0cd3.memberCount,
    exemplarShotId: _0x1b0cd3.exemplarShotId,
    exemplarPersonId: _0x1b0cd3.exemplarPersonId,
    ambiguousIdentityIds: [..._0x1b0cd3.ambiguousIdentityIds],
    notes: _0x1b0cd3.notes
  }));
}
export function normalizePersonReplacementBoundingBox(node = {}) {
  const _0x568c50 = Math.max(0, Math.min(1, Number(node.x) || 0));
  const _0x446d10 = Math.max(0, Math.min(1, Number(node.y) || 0));
  return {
    x: _0x568c50,
    y: _0x446d10,
    width: Math.max(0, Math.min(1 - _0x568c50, Number(node.width) || 0)),
    height: Math.max(0, Math.min(1 - _0x446d10, Number(node.height) || 0))
  };
}
export function orderAndRelabelPersonReplacementPeople(_0x52d4c0 = []) {
  return assignPersonReplacementPromptIndexes(_0x52d4c0).sort((_0x66fba2, _0x4170ee) => _0x66fba2.promptMarkerIndex - _0x4170ee.promptMarkerIndex).map(_0x5e5eb2 => ({
    ..._0x5e5eb2,
    label: _0x5e5eb2.identityMethod === "manual" && normalizeText(_0x5e5eb2.label) ? normalizeText(_0x5e5eb2.label) : formatPersonReplacementPersonLabel(_0x5e5eb2.promptMarkerIndex)
  }));
}
