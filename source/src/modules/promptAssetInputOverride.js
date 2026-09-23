import AppStoreDefault from "../core/stores/appStore.js";
import { buildFixedInputAssetSlotMapFromRefs, getExclusiveSlotsForFixedSlot, getFixedInputSlotConfigFromManifest, resolveFixedInputSlotForRef } from "./fixedInputAssetRefs.js";
import { getAssetInputRefsFromNodeData, isRunningHubWorkflowNode, removeAssetInputRefFromNodeData } from "./nodePromptShared.js";
import { getTargetInputPolicy, normalizeInputKind, resolveEffectiveInputKind, isRhPersonReplaceWorkflowModel } from "./modelInputPolicy.js";
import { getModelManifest } from "../manifests/index.js";
const RH_PERSON_REPLACE_ASSET_SLOT_ORDER = Object.freeze({
  image: Object.freeze(["replaceTarget", "replacedImage"])
});
function getAudioWorkflowKey(_0x33ee8e = {}) {
  const _0x135658 = String(_0x33ee8e?.audioWorkflowKey || "").trim();
  if (_0x135658) {
    return _0x135658;
  }
  const _0x1875c9 = String(_0x33ee8e?.model || "").trim();
  return _0x1875c9;
}
function getSlotsFromOrder(_0x168a7f = {}) {
  return Array.from(new Set(Object.values(_0x168a7f).flat().map(_0x48f65f => String(_0x48f65f || "")).filter(Boolean)));
}
function getFixedAssetSlotConfig(_0x8faf86 = {}) {
  const _0x3663c2 = String(_0x8faf86?.type || "").trim();
  const _0x21923e = String(_0x8faf86?.model || "").trim();
  if (_0x3663c2 === "ai-video" || _0x3663c2 === "ai-image") {
    const fixedInputSlotConfigFromManifest = getFixedInputSlotConfigFromManifest(_0x8faf86);
    if (fixedInputSlotConfigFromManifest) {
      return {
        slotOrderByType: fixedInputSlotConfigFromManifest.slotOrderByType,
        visibleSlots: fixedInputSlotConfigFromManifest.visibleSlots,
        slotKindById: fixedInputSlotConfigFromManifest.slotKindById,
        exclusiveGroups: fixedInputSlotConfigFromManifest.exclusiveGroups
      };
    }
  }
  if (_0x3663c2 === "ai-image" && isRhPersonReplaceWorkflowModel(_0x21923e)) {
    return {
      slotOrderByType: RH_PERSON_REPLACE_ASSET_SLOT_ORDER,
      visibleSlots: ["replaceTarget", "replacedImage"]
    };
  }
  if (_0x3663c2 === "ai-audio") {
    const audioWorkflowKey = getAudioWorkflowKey(_0x8faf86);
    const fixedInputSlotConfigFromManifest = getFixedInputSlotConfigFromManifest({
      ..._0x8faf86,
      audioWorkflowKey: audioWorkflowKey,
      model: audioWorkflowKey
    });
    if (fixedInputSlotConfigFromManifest) {
      return {
        slotOrderByType: fixedInputSlotConfigFromManifest.slotOrderByType,
        visibleSlots: fixedInputSlotConfigFromManifest.visibleSlots,
        slotKindById: fixedInputSlotConfigFromManifest.slotKindById,
        exclusiveGroups: fixedInputSlotConfigFromManifest.exclusiveGroups
      };
    }
    const fixedSlots = getModelManifest(audioWorkflowKey)?.inputSlots?.fixedSlots;
    const _0x27f6fa = Array.isArray(fixedSlots) && fixedSlots.length ? fixedSlots.map(_0x1ef0fd => String(_0x1ef0fd?.id || "").trim()).filter(Boolean) : ["audioRef"];
    return {
      slotOrderByType: {
        audio: _0x27f6fa
      },
      visibleSlots: _0x27f6fa
    };
  }
  return null;
}
function getIncomingEdges(_0xd6f481 = "", _0x1b3a31 = null) {
  if (Array.isArray(_0x1b3a31)) {
    return _0x1b3a31;
  }
  if (!_0xd6f481) {
    return [];
  }
  return AppStoreDefault.getIncomingEdges?.(_0xd6f481) || [];
}
function assignOccupiedFixedSlots({
  incomingEdges = [],
  nodes = {},
  slotOrderByType = {},
  visibleSlots = null,
  slotKindById = {},
  exclusiveGroups = [],
  slotById = {}
} = {}) {
  const set = new Set(Array.isArray(visibleSlots) && visibleSlots.length ? visibleSlots.map(String) : getSlotsFromOrder(slotOrderByType));
  const _0x2c8188 = {};
  (Array.isArray(incomingEdges) ? incomingEdges : []).forEach(_0x2224ef => {
    const effectiveInputKind = resolveEffectiveInputKind(nodes?.[_0x2224ef?.sourceId], _0x2224ef);
    const {
      slot: slot
    } = resolveFixedInputSlotForRef({
      fixedInputConfig: {
        slotOrderByType: slotOrderByType,
        visibleSlots: Array.from(set),
        slotKindById: slotKindById,
        exclusiveGroups: exclusiveGroups,
        slotById: slotById
      },
      refSlot: _0x2224ef?.refSlot,
      kind: effectiveInputKind,
      occupiedSlots: _0x2c8188,
      sourceNode: nodes?.[_0x2224ef?.sourceId]
    });
    if (slot) {
      _0x2c8188[slot] = _0x2224ef;
    }
  });
  return new Set(Object.keys(_0x2c8188));
}
function removeGenericOverflowAssetRefs({
  targetId: _0x1c5e5f,
  targetNode: _0x205c48,
  sourceKind: _0x438390,
  incomingEdges: _0x537f65,
  nodes: _0x396bc1
} = {}) {
  const targetInputPolicy = getTargetInputPolicy(_0x205c48);
  const _0x3c038c = Number(targetInputPolicy?.maxByKind?.[_0x438390]);
  if (!Number.isFinite(_0x3c038c) || _0x3c038c <= 0) {
    return false;
  }
  const _0x57f884 = (Array.isArray(_0x537f65) ? _0x537f65 : []).filter(_0x2d9708 => resolveEffectiveInputKind(_0x396bc1?.[_0x2d9708?.sourceId], _0x2d9708) === _0x438390).length;
  let _0x162668 = _0x57f884 + getAssetInputRefsFromNodeData(_0x205c48, {
    allowedTypes: [_0x438390]
  }).length + 1 - _0x3c038c;
  let _0x129c88 = false;
  while (_0x162668 > 0) {
    const _0x17e442 = AppStoreDefault.getState?.()?.nodes?.[_0x1c5e5f] || _0x205c48;
    const _0x3fa018 = getAssetInputRefsFromNodeData(_0x17e442, {
      allowedTypes: [_0x438390]
    })[0];
    if (!_0x3fa018) {
      break;
    }
    _0x129c88 = removeAssetInputRefFromNodeData(_0x1c5e5f, _0x3fa018) || _0x129c88;
    _0x162668 -= 1;
  }
  return _0x129c88;
}
export function removeCoveredAssetInputRefForConnection({
  targetId = "",
  targetNode = null,
  sourceNode = null,
  sourceKind = "",
  refSlot = "",
  incomingEdges = null,
  nodes = null
} = {}) {
  const _0xc738c3 = String(targetId || targetNode?.id || "").trim();
  if (!_0xc738c3) {
    return false;
  }
  const _0x5bee63 = AppStoreDefault.getState?.() || {};
  const nodes2 = nodes || _0x5bee63.nodes || {};
  const _0x16b16c = _0x5bee63.nodes?.[_0xc738c3] || targetNode || {};
  const fixedAssetSlotConfig = getFixedAssetSlotConfig(_0x16b16c);
  if (!isRunningHubWorkflowNode(_0x16b16c) && !fixedAssetSlotConfig) {
    return false;
  }
  const effectiveInputKind = resolveEffectiveInputKind(sourceNode) || normalizeInputKind(sourceKind || "");
  if (effectiveInputKind !== "image" && effectiveInputKind !== "video" && effectiveInputKind !== "audio") {
    return false;
  }
  const incomingEdges2 = getIncomingEdges(_0xc738c3, incomingEdges);
  const _0x25d43f = String(refSlot || "").trim();
  if (fixedAssetSlotConfig && _0x25d43f) {
    const _0x119aa1 = fixedAssetSlotConfig.slotOrderByType?.[effectiveInputKind];
    if (Array.isArray(_0x119aa1) && _0x119aa1.includes(_0x25d43f)) {
      const _0x52ecfe = assignOccupiedFixedSlots({
        incomingEdges: incomingEdges2,
        nodes: nodes2,
        slotOrderByType: fixedAssetSlotConfig.slotOrderByType,
        visibleSlots: fixedAssetSlotConfig.visibleSlots,
        slotKindById: fixedAssetSlotConfig.slotKindById,
        exclusiveGroups: fixedAssetSlotConfig.exclusiveGroups,
        slotById: fixedAssetSlotConfig.slotById
      });
      const assetInputRefsFromNodeData = getAssetInputRefsFromNodeData(_0x16b16c, {
        allowedTypes: Object.keys(fixedAssetSlotConfig.slotOrderByType || {})
      });
      const fixedInputAssetSlotMapFromRefs = buildFixedInputAssetSlotMapFromRefs(assetInputRefsFromNodeData, {
        slotOrderByType: fixedAssetSlotConfig.slotOrderByType,
        visibleSlots: fixedAssetSlotConfig.visibleSlots,
        exclusiveGroups: fixedAssetSlotConfig.exclusiveGroups,
        slotById: fixedAssetSlotConfig.slotById,
        occupiedSlots: _0x52ecfe
      });
      const exclusiveSlotsForFixedSlot = getExclusiveSlotsForFixedSlot(fixedAssetSlotConfig.exclusiveGroups, _0x25d43f);
      for (const _0x5c0511 of exclusiveSlotsForFixedSlot) {
        const _0x274a92 = fixedInputAssetSlotMapFromRefs[_0x5c0511];
        const type = fixedAssetSlotConfig.slotKindById?.[_0x5c0511] || _0x274a92?.type || "";
        if (_0x274a92 && _0x274a92.type === type) {
          return removeAssetInputRefFromNodeData(_0xc738c3, _0x274a92);
        }
      }
    }
  }
  return removeGenericOverflowAssetRefs({
    targetId: _0xc738c3,
    targetNode: _0x16b16c,
    sourceKind: effectiveInputKind,
    incomingEdges: incomingEdges2,
    nodes: nodes2
  });
}
