import { getAssetInputRefsFromPromptAndNode } from "./promptAssetInputRefs.js";
import { getModelManifest, resolveModelExecution } from "../manifests/index.js";
const FIXED_ASSET_INPUT_KINDS = new Set(["image", "video", "audio"]);
export const RH_V54_ASSET_SLOT_ORDER = Object.freeze({
  video: Object.freeze(["sourceVideo", "videoMask"]),
  image: Object.freeze(["refImage", "firstFrame"])
});
export const RH_BASIC_ASSET_SLOT_ORDER = Object.freeze({
  video: Object.freeze(["sourceVideo"]),
  image: Object.freeze(["refImage"])
});
export const RH_LTX_ASSET_SLOT_ORDER = Object.freeze({
  image: Object.freeze(["refImage"]),
  audio: Object.freeze(["audio"])
});
export const RH_LIPSYNC_ASSET_SLOT_ORDER = Object.freeze({
  video: Object.freeze(["sourceVideo"]),
  image: Object.freeze(["refImage"]),
  audio: Object.freeze(["audio"])
});
export const RH_LIPSYNC_VISUAL_EXCLUSIVE_GROUPS = Object.freeze([Object.freeze({
  id: "lipsyncVisualInput",
  slots: Object.freeze(["sourceVideo", "refImage"]),
  min: 1,
  max: 1
})]);
export function getRhV54VisibleSlots({
  hideExtraSlots = false
} = {}) {
  if (hideExtraSlots) {
    return ["sourceVideo", "refImage"];
  } else {
    return ["sourceVideo", "refImage", "firstFrame", "videoMask"];
  }
}
function normalizeFixedSlotId(_0x177dfb) {
  const _0x2a1770 = String(_0x177dfb || "").trim();
  if (_0x2a1770 === "maskVideo") {
    return "videoMask";
  }
  return _0x2a1770;
}
export function normalizeFixedInputExclusiveGroups(_0x5752a7 = [], _0x461217 = null) {
  const _0x202be7 = Array.isArray(_0x461217) && _0x461217.length ? new Set(_0x461217.map(_0x14ddd6 => normalizeFixedSlotId(_0x14ddd6))) : null;
  return (Array.isArray(_0x5752a7) ? _0x5752a7 : []).map((_0x1f9daa, _0x2ec049) => {
    const _0x5bd405 = Array.isArray(_0x1f9daa?.slots) ? _0x1f9daa.slots : Array.isArray(_0x1f9daa) ? _0x1f9daa : [];
    const _0x190264 = Array.from(new Set(_0x5bd405.map(_0x286ead => normalizeFixedSlotId(_0x286ead)).filter(_0x9ba51b => _0x9ba51b && (!_0x202be7 || _0x202be7.has(_0x9ba51b)))));
    if (_0x190264.length < 2) {
      return null;
    }
    return {
      id: String(_0x1f9daa?.id || "exclusive:" + _0x2ec049).trim() || "exclusive:" + _0x2ec049,
      slots: _0x190264,
      min: Number.isFinite(Number(_0x1f9daa?.min)) ? Number(_0x1f9daa.min) : 0,
      max: Number.isFinite(Number(_0x1f9daa?.max)) ? Number(_0x1f9daa.max) : 1,
      required: _0x1f9daa?.required === true
    };
  }).filter(Boolean);
}
export function getExclusiveSlotsForFixedSlot(_0x19ace8 = [], _0x16d65d = "") {
  const fixedSlotId = normalizeFixedSlotId(_0x16d65d);
  if (!fixedSlotId) {
    return [];
  }
  const fixedInputExclusiveGroups = normalizeFixedInputExclusiveGroups(_0x19ace8);
  const _0xe110e6 = fixedInputExclusiveGroups.find(_0x4f462e => _0x4f462e.slots.includes(fixedSlotId));
  if (_0xe110e6) {
    return _0xe110e6.slots.slice();
  } else {
    return [fixedSlotId];
  }
}
function resolveManifestForFixedInputNode(payload = {}) {
  const _0x1ee9e1 = [payload?.audioWorkflowKey, payload?.workflowKey, payload?.model].map(_0x1e609f => String(_0x1e609f || "").trim()).filter(Boolean);
  for (const _0x149889 of _0x1ee9e1) {
    const modelManifest = getModelManifest(_0x149889) || resolveModelExecution(_0x149889, {
      providerHint: payload?.provider
    })?.modelManifest || resolveModelExecution(_0x149889)?.modelManifest;
    if (modelManifest) {
      return modelManifest;
    }
  }
  return null;
}
function getNodeFieldValue(_0x4569f9 = {}, _0x2a7fbf = "") {
  const _0x37ae66 = String(_0x2a7fbf || "").trim();
  if (!_0x37ae66) {
    return undefined;
  }
  const _0x5a66f1 = _0x4569f9?.generationParams && typeof _0x4569f9.generationParams === "object" ? _0x4569f9.generationParams : {};
  if (Object.prototype.hasOwnProperty.call(_0x5a66f1, _0x37ae66)) {
    return _0x5a66f1[_0x37ae66];
  }
  if (Object.prototype.hasOwnProperty.call(_0x4569f9 || {}, _0x37ae66)) {
    return _0x4569f9[_0x37ae66];
  }
  const _0x183d1b = _0x37ae66.split(".").filter(Boolean);
  if (_0x183d1b.length <= 1) {
    return undefined;
  }
  let _0x613060 = _0x4569f9;
  for (const _0x172fcf of _0x183d1b) {
    if (!_0x613060 || typeof _0x613060 !== "object") {
      return undefined;
    }
    _0x613060 = _0x613060[_0x172fcf];
  }
  return _0x613060;
}
function fixedSlotConditionMatches(_0x2a7945, _0xb6cbbb = {}) {
  if (Array.isArray(_0x2a7945)) {
    return _0x2a7945.some(_0x5aec92 => fixedSlotConditionMatches(_0x5aec92, _0xb6cbbb));
  }
  if (!_0x2a7945 || typeof _0x2a7945 !== "object") {
    return false;
  }
  if (Array.isArray(_0x2a7945.any)) {
    return _0x2a7945.any.some(_0x21eacf => fixedSlotConditionMatches(_0x21eacf, _0xb6cbbb));
  }
  if (Array.isArray(_0x2a7945.all)) {
    return _0x2a7945.all.every(_0x4a1f83 => fixedSlotConditionMatches(_0x4a1f83, _0xb6cbbb));
  }
  const _0x18f020 = String(_0x2a7945.field || "").trim();
  if (!_0x18f020) {
    return false;
  }
  const nodeFieldValue = getNodeFieldValue(_0xb6cbbb, _0x18f020);
  const _0x2b100d = Array.isArray(_0x2a7945.values) ? _0x2a7945.values : Object.prototype.hasOwnProperty.call(_0x2a7945, "value") ? [_0x2a7945.value] : [];
  if (_0x2b100d.length === 0) {
    return Boolean(nodeFieldValue);
  }
  return _0x2b100d.some(_0x1f23f0 => nodeFieldValue === _0x1f23f0 || String(nodeFieldValue ?? "") === String(_0x1f23f0 ?? ""));
}
function getConditionFieldIds(_0xe3c7ac, _0x5a6415 = new Set()) {
  if (Array.isArray(_0xe3c7ac)) {
    _0xe3c7ac.forEach(_0x354e46 => getConditionFieldIds(_0x354e46, _0x5a6415));
    return _0x5a6415;
  }
  if (!_0xe3c7ac || typeof _0xe3c7ac !== "object") {
    return _0x5a6415;
  }
  if (Array.isArray(_0xe3c7ac.any)) {
    _0xe3c7ac.any.forEach(_0x5afc29 => getConditionFieldIds(_0x5afc29, _0x5a6415));
  }
  if (Array.isArray(_0xe3c7ac.all)) {
    _0xe3c7ac.all.forEach(_0x47ada0 => getConditionFieldIds(_0x47ada0, _0x5a6415));
  }
  const _0x2551d3 = String(_0xe3c7ac.field || "").trim();
  if (_0x2551d3) {
    _0x5a6415.add(_0x2551d3);
  }
  return _0x5a6415;
}
function getHiddenFixedSlotReasonFields(_0x13c8e0, _0x419702 = {}, _0x83aa03 = null, {
  useRhVisibilityFlags = false
} = {}) {
  const set = new Set();
  if (useRhVisibilityFlags && _0x419702?.rhSpecialMode === "cameraMove") {
    if (_0x13c8e0 === "firstFrame" || _0x13c8e0 === "videoMask") {
      set.add("rhSpecialMode");
    }
  }
  if (useRhVisibilityFlags && _0x419702?.rhSubtractSubject === true) {
    if (_0x13c8e0 === "firstFrame" || _0x13c8e0 === "videoMask") {
      set.add("rhSubtractSubject");
    }
  }
  if (_0x83aa03?.showWhen && !fixedSlotConditionMatches(_0x83aa03.showWhen, _0x419702)) {
    getConditionFieldIds(_0x83aa03.showWhen, set);
  }
  if (_0x83aa03?.hideWhen && fixedSlotConditionMatches(_0x83aa03.hideWhen, _0x419702)) {
    getConditionFieldIds(_0x83aa03.hideWhen, set);
  }
  return Array.from(set);
}
export function getFixedInputSlotConfigFromManifest(_0x919029 = {}, {
  manifest = null,
  includeHiddenSlots = false
} = {}) {
  const manifestForFixedInputNode = manifest || resolveManifestForFixedInputNode(_0x919029);
  const fixedSlots = manifestForFixedInputNode?.inputSlots?.fixedSlots;
  if (!Array.isArray(fixedSlots) || fixedSlots.length === 0) {
    return null;
  }
  const _0x2ea586 = {};
  const _0x1029a0 = {};
  const _0x54a0c7 = {};
  const _0x20c0a8 = {};
  const _0x4383bb = [];
  let _0x20b033 = false;
  const set = new Set(fixedSlots.map(_0x290541 => normalizeFixedSlotId(_0x290541?.id)).filter(Boolean));
  const _0x4ccb8f = set.has("sourceVideo") && set.has("refImage") && set.has("videoMask");
  fixedSlots.forEach((_0x42aa3a, _0x298212) => {
    const fixedSlotId = normalizeFixedSlotId(_0x42aa3a?.id);
    const _0x15cffb = String(_0x42aa3a?.kind || "").trim();
    if (!fixedSlotId || !FIXED_ASSET_INPUT_KINDS.has(_0x15cffb)) {
      return;
    }
    if (_0x42aa3a?.showWhen || _0x42aa3a?.hideWhen) {
      _0x20b033 = true;
    }
    if (!Array.isArray(_0x2ea586[_0x15cffb])) {
      _0x2ea586[_0x15cffb] = [];
    }
    _0x2ea586[_0x15cffb].push(fixedSlotId);
    _0x1029a0[fixedSlotId] = _0x15cffb;
    const _0x4c7fd8 = Number(_0x42aa3a?.displayOrder);
    _0x54a0c7[fixedSlotId] = {
      ..._0x42aa3a,
      id: fixedSlotId,
      kind: _0x15cffb,
      displayOrder: Number.isFinite(_0x4c7fd8) ? _0x4c7fd8 : _0x298212
    };
    const hiddenFixedSlotReasonFields = getHiddenFixedSlotReasonFields(fixedSlotId, _0x919029, _0x42aa3a, {
      useRhVisibilityFlags: _0x4ccb8f
    });
    if (hiddenFixedSlotReasonFields.length > 0) {
      _0x20c0a8[fixedSlotId] = hiddenFixedSlotReasonFields;
    }
    if (includeHiddenSlots || hiddenFixedSlotReasonFields.length === 0) {
      _0x4383bb.push(fixedSlotId);
    }
  });
  if (_0x4383bb.length === 0) {
    return null;
  }
  const _0x1c2ea9 = (_0x4f6076, _0x29fcc0) => Number(_0x54a0c7[_0x4f6076]?.displayOrder ?? 0) - Number(_0x54a0c7[_0x29fcc0]?.displayOrder ?? 0);
  _0x4383bb.sort(_0x1c2ea9);
  const fixedInputExclusiveGroups = normalizeFixedInputExclusiveGroups(manifestForFixedInputNode?.inputSlots?.exclusiveGroups, _0x4383bb);
  return {
    manifest: manifestForFixedInputNode,
    inputSurfaceHidden: shouldHideFixedInputSlots(manifestForFixedInputNode, _0x919029),
    fixedSlots: Object.values(_0x54a0c7),
    slotById: _0x54a0c7,
    slotKindById: _0x1029a0,
    hiddenReasonFieldsBySlot: _0x20c0a8,
    slotOrderByType: _0x2ea586,
    visibleSlots: _0x4383bb,
    visibilityLayoutKey: _0x20b033 ? _0x4383bb.join("|") : "",
    exclusiveGroups: fixedInputExclusiveGroups
  };
}
export function shouldHideFixedInputSlots(_0x25c29b = null, _0x57d5b3 = {}) {
  if (_0x25c29b?.inputSurfaceHidden === true) {
    return true;
  }
  const manifest = _0x25c29b?.manifest || _0x25c29b;
  const videoInputSurface = manifest?.extensions?.videoInputSurface;
  if (videoInputSurface?.hideFixedInputSlots === true) {
    return true;
  }
  return fixedSlotConditionMatches(videoInputSurface?.hideFixedInputSlotsWhen, _0x57d5b3);
}
function getSlotsFromOrder(_0x2058f3 = {}) {
  return Array.from(new Set(Object.values(_0x2058f3).flat().map(_0x36ff78 => String(_0x36ff78 || "")).filter(Boolean)));
}
function normalizeOccupiedSlots(_0xb7536b = null) {
  const _0x1ef393 = (_0x1fd5c9 = []) => new Set(_0x1fd5c9.map(_0x547618 => normalizeFixedSlotId(_0x547618)).filter(Boolean));
  if (_0xb7536b instanceof Set) {
    return _0x1ef393(Array.from(_0xb7536b));
  }
  if (Array.isArray(_0xb7536b)) {
    return _0x1ef393(_0xb7536b);
  }
  if (_0xb7536b && typeof _0xb7536b === "object") {
    return _0x1ef393(Object.entries(_0xb7536b).filter(([, _0x67e55]) => !!_0x67e55).map(([_0xae6dbb]) => _0xae6dbb));
  }
  return new Set();
}
export function createFixedSlotOccupancyTracker({
  exclusiveGroups = [],
  occupiedSlots = null
} = {}) {
  const set = new Set(normalizeOccupiedSlots(occupiedSlots));
  const fixedInputExclusiveGroups = normalizeFixedInputExclusiveGroups(exclusiveGroups);
  const map = new Map();
  fixedInputExclusiveGroups.forEach(_0x456f5a => {
    _0x456f5a.slots.forEach(_0x2e1f8f => {
      map.set(_0x2e1f8f, _0x456f5a);
    });
  });
  const set2 = new Set();
  set.forEach(_0x339f58 => {
    const _0x2f0101 = map.get(_0x339f58);
    if (_0x2f0101) {
      set2.add(_0x2f0101.id);
    }
  });
  return {
    isSlotAvailable(_0xbed35b) {
      const fixedSlotId = normalizeFixedSlotId(_0xbed35b);
      if (!fixedSlotId || set.has(fixedSlotId)) {
        return false;
      }
      const _0xca129f = map.get(fixedSlotId);
      return !_0xca129f || !set2.has(_0xca129f.id);
    },
    occupySlot(_0x23f943) {
      const fixedSlotId = normalizeFixedSlotId(_0x23f943);
      if (!fixedSlotId) {
        return;
      }
      set.add(fixedSlotId);
      const _0x2c427b = map.get(fixedSlotId);
      if (_0x2c427b) {
        set2.add(_0x2c427b.id);
      }
    },
    getExclusiveSlots(_0x575b97) {
      const fixedSlotId = normalizeFixedSlotId(_0x575b97);
      const _0x5dc8e1 = map.get(fixedSlotId);
      if (_0x5dc8e1) {
        return _0x5dc8e1.slots.slice();
      } else if (fixedSlotId) {
        return [fixedSlotId];
      } else {
        return [];
      }
    }
  };
}
function getFixedInputSlotKind(_0x563ae4 = {}, _0x1dcd12 = "") {
  const fixedSlotId = normalizeFixedSlotId(_0x1dcd12);
  if (!fixedSlotId) {
    return "";
  }
  const _0x5236aa = String(_0x563ae4?.slotKindById?.[fixedSlotId] || "").trim();
  if (_0x5236aa) {
    return _0x5236aa;
  }
  const _0x8b2007 = _0x563ae4?.slotOrderByType && typeof _0x563ae4.slotOrderByType === "object" ? _0x563ae4.slotOrderByType : {};
  for (const [_0x35ba28, _0x1e91ef] of Object.entries(_0x8b2007)) {
    if ((Array.isArray(_0x1e91ef) ? _0x1e91ef : []).includes(fixedSlotId)) {
      return String(_0x35ba28 || "").trim();
    }
  }
  return "";
}
function isKnownFixedInputSlot(_0x5eaa64 = {}, _0x3c8dba = "") {
  const fixedSlotId = normalizeFixedSlotId(_0x3c8dba);
  if (!fixedSlotId) {
    return false;
  }
  if (_0x5eaa64?.slotById?.[fixedSlotId]) {
    return true;
  }
  return !!getFixedInputSlotKind(_0x5eaa64, fixedSlotId);
}
function sourceHasMaskImage(_0x26ad9f = null) {
  const _0x5cb537 = _0x26ad9f?.nodeData && typeof _0x26ad9f.nodeData === "object" ? _0x26ad9f.nodeData : _0x26ad9f;
  return !!String(_0x5cb537?.mask || _0x5cb537?.maskImageDataUrl || _0x5cb537?.maskImageUrl || _0x5cb537?.maskUrl || _0x5cb537?.maskLocalPath || "").trim();
}
export function fixedInputSlotAcceptsSource(_0x552e7b = {}, _0x2a98fe = "", _0x3b08d9 = null) {
  const fixedSlotId = normalizeFixedSlotId(_0x2a98fe);
  if (!fixedSlotId) {
    return false;
  }
  const _0x310dfe = _0x552e7b?.slotById?.[fixedSlotId] || {};
  if (_0x310dfe?.requiresMask === true) {
    if (_0x3b08d9) {
      return sourceHasMaskImage(_0x3b08d9);
    } else {
      return false;
    }
  }
  return true;
}
export function resolveFixedInputSlotForRef({
  fixedInputConfig = null,
  refSlot = "",
  kind = "",
  occupiedSlots = null,
  sourceNode = null,
  source = null
} = {}) {
  const _0x17cfd1 = fixedInputConfig || {};
  const _0x2ac9b6 = String(kind || "").trim();
  const _0x1528a2 = sourceNode || source || null;
  if (!_0x2ac9b6 || _0x2ac9b6 === "text") {
    return {
      slot: "",
      reason: "unsupported"
    };
  }
  const set = new Set(Array.isArray(_0x17cfd1.visibleSlots) && _0x17cfd1.visibleSlots.length ? _0x17cfd1.visibleSlots.map(_0x6244f7 => normalizeFixedSlotId(_0x6244f7)).filter(Boolean) : getSlotsFromOrder(_0x17cfd1.slotOrderByType).map(_0x5d2fea => normalizeFixedSlotId(_0x5d2fea)));
  if (set.size === 0) {
    return {
      slot: "",
      reason: "noVisibleSlots"
    };
  }
  const fixedSlotOccupancyTracker = createFixedSlotOccupancyTracker({
    exclusiveGroups: _0x17cfd1.exclusiveGroups,
    occupiedSlots: occupiedSlots
  });
  const fixedSlotId = normalizeFixedSlotId(refSlot);
  if (fixedSlotId && set.has(fixedSlotId)) {
    const fixedInputSlotKind = getFixedInputSlotKind(_0x17cfd1, fixedSlotId);
    if (fixedInputSlotKind !== _0x2ac9b6) {
      return {
        slot: "",
        reason: "kindMismatch",
        explicitSlot: fixedSlotId
      };
    }
    if (!fixedInputSlotAcceptsSource(_0x17cfd1, fixedSlotId, _0x1528a2)) {
      return {
        slot: "",
        reason: "slotConstraint",
        explicitSlot: fixedSlotId
      };
    }
    if (!fixedSlotOccupancyTracker.isSlotAvailable(fixedSlotId)) {
      return {
        slot: "",
        reason: "occupied",
        explicitSlot: fixedSlotId
      };
    }
    return {
      slot: fixedSlotId,
      reason: "explicit",
      explicitSlot: fixedSlotId
    };
  }
  if (fixedSlotId && isKnownFixedInputSlot(_0x17cfd1, fixedSlotId)) {
    const fixedInputSlotKind = getFixedInputSlotKind(_0x17cfd1, fixedSlotId);
    const _0x46d177 = Array.isArray(_0x17cfd1?.manifest?.inputSlots?.preserveHiddenInputsByKindFields) ? _0x17cfd1.manifest.inputSlots.preserveHiddenInputsByKindFields : [];
    const set2 = new Set(_0x46d177.map(_0x919f50 => String(_0x919f50 || "").trim()).filter(Boolean));
    const _0x4dff6d = Array.isArray(_0x17cfd1?.hiddenReasonFieldsBySlot?.[fixedSlotId]) ? _0x17cfd1.hiddenReasonFieldsBySlot[fixedSlotId] : [];
    const _0x305365 = set2.size === 0 || _0x4dff6d.length > 0 && _0x4dff6d.every(_0x5db115 => set2.has(String(_0x5db115 || "").trim()));
    const _0x4aa9d6 = (Array.isArray(_0x17cfd1.slotOrderByType?.[_0x2ac9b6]) ? _0x17cfd1.slotOrderByType[_0x2ac9b6] : []).some(_0x21dcc7 => set.has(normalizeFixedSlotId(_0x21dcc7)) && fixedInputSlotAcceptsSource(_0x17cfd1, _0x21dcc7, _0x1528a2));
    const _0x550ecd = _0x17cfd1?.manifest?.inputSlots?.preserveHiddenInputsByKind === true && fixedInputSlotKind === _0x2ac9b6 && _0x305365 && _0x4aa9d6;
    if (!_0x550ecd) {
      return {
        slot: "",
        reason: "hidden",
        explicitSlot: fixedSlotId,
        hidden: true,
        knownSlot: true
      };
    }
  }
  const _0x733720 = Array.isArray(_0x17cfd1.slotOrderByType?.[_0x2ac9b6]) ? _0x17cfd1.slotOrderByType[_0x2ac9b6].map(_0x2bb148 => normalizeFixedSlotId(_0x2bb148)) : [];
  const _0x302cac = _0x733720.find(_0x328a1e => set.has(_0x328a1e) && fixedSlotOccupancyTracker.isSlotAvailable(_0x328a1e) && fixedInputSlotAcceptsSource(_0x17cfd1, _0x328a1e, _0x1528a2)) || "";
  return {
    slot: _0x302cac,
    reason: _0x302cac ? fixedSlotId ? "stale" : "auto" : "overflow",
    explicitSlot: fixedSlotId
  };
}
export function buildFixedInputAssetSlotMapFromRefs(_0xdf4ddd = [], {
  slotOrderByType = {},
  visibleSlots = null,
  occupiedSlots = null,
  exclusiveGroups = [],
  slotById = {}
} = {}) {
  const set = new Set(Array.isArray(visibleSlots) && visibleSlots.length ? visibleSlots.map(String) : getSlotsFromOrder(slotOrderByType));
  const occupiedSlots2 = normalizeOccupiedSlots(occupiedSlots);
  const _0x50e5b7 = {};
  set.forEach(_0x525012 => {
    _0x50e5b7[_0x525012] = null;
  });
  (Array.isArray(_0xdf4ddd) ? _0xdf4ddd : []).forEach(_0x1a5e31 => {
    const _0x46a698 = String(_0x1a5e31?.type || "").trim();
    const set2 = new Set(occupiedSlots2);
    Object.entries(_0x50e5b7).forEach(([_0x48be92, _0x5c8486]) => {
      if (_0x5c8486) {
        set2.add(_0x48be92);
      }
    });
    const fixedInputSlotForRef = resolveFixedInputSlotForRef({
      fixedInputConfig: {
        slotOrderByType: slotOrderByType,
        visibleSlots: Array.from(set),
        exclusiveGroups: exclusiveGroups,
        slotById: slotById
      },
      refSlot: _0x1a5e31?.refSlot,
      kind: _0x46a698,
      occupiedSlots: set2,
      sourceNode: _0x1a5e31?.nodeData || _0x1a5e31
    });
    const slot = fixedInputSlotForRef.slot;
    if (!slot) {
      return;
    }
    _0x50e5b7[slot] = {
      ..._0x1a5e31,
      refSlot: slot,
      virtual: true
    };
  });
  return _0x50e5b7;
}
export function buildFixedInputAssetSlotMap(_0xe66fb1 = null, {
  slotOrderByType = {},
  visibleSlots = null,
  occupiedSlots = null,
  exclusiveGroups = [],
  slotById = {},
  nodeData = null
} = {}) {
  const assetInputRefsFromPromptAndNode = getAssetInputRefsFromPromptAndNode(_0xe66fb1, {
    nodeData: nodeData,
    allowedTypes: Object.keys(slotOrderByType)
  });
  return buildFixedInputAssetSlotMapFromRefs(assetInputRefsFromPromptAndNode, {
    slotOrderByType: slotOrderByType,
    visibleSlots: visibleSlots,
    occupiedSlots: occupiedSlots,
    exclusiveGroups: exclusiveGroups,
    slotById: slotById
  });
}
export function buildRhV54AssetSlotMapFromRefs(_0x36b756 = [], {
  hideExtraSlots = false,
  occupiedSlots = null
} = {}) {
  return buildFixedInputAssetSlotMapFromRefs(_0x36b756, {
    slotOrderByType: RH_V54_ASSET_SLOT_ORDER,
    visibleSlots: getRhV54VisibleSlots({
      hideExtraSlots: hideExtraSlots
    }),
    occupiedSlots: occupiedSlots
  });
}
export function buildRhV54AssetSlotMap(_0x509c0d = null, {
  hideExtraSlots = false,
  occupiedSlots = null,
  nodeData = null
} = {}) {
  return buildFixedInputAssetSlotMap(_0x509c0d, {
    slotOrderByType: RH_V54_ASSET_SLOT_ORDER,
    visibleSlots: getRhV54VisibleSlots({
      hideExtraSlots: hideExtraSlots
    }),
    occupiedSlots: occupiedSlots,
    nodeData: nodeData
  });
}
export function buildRhBasicAssetSlotMap(_0x5c774d = null, _0x42dc83 = {}) {
  return buildFixedInputAssetSlotMap(_0x5c774d, {
    slotOrderByType: RH_BASIC_ASSET_SLOT_ORDER,
    visibleSlots: ["sourceVideo", "refImage"],
    occupiedSlots: _0x42dc83.occupiedSlots,
    nodeData: _0x42dc83.nodeData
  });
}
export function buildRhLtxAssetSlotMap(_0x79a617 = null, _0x2853ec = {}) {
  return buildFixedInputAssetSlotMap(_0x79a617, {
    slotOrderByType: RH_LTX_ASSET_SLOT_ORDER,
    visibleSlots: ["refImage", "audio"],
    occupiedSlots: _0x2853ec.occupiedSlots,
    nodeData: _0x2853ec.nodeData
  });
}
export function buildRhLipSyncAssetSlotMap(_0x484de4 = null, _0x154463 = {}) {
  return buildFixedInputAssetSlotMap(_0x484de4, {
    slotOrderByType: RH_LIPSYNC_ASSET_SLOT_ORDER,
    visibleSlots: ["sourceVideo", "refImage", "audio"],
    occupiedSlots: _0x154463.occupiedSlots,
    exclusiveGroups: RH_LIPSYNC_VISUAL_EXCLUSIVE_GROUPS,
    nodeData: _0x154463.nodeData
  });
}
