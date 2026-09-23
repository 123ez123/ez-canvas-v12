import { getGenerationDisplayRatioSourceConfig, getGenerationRatioSizeWithDom } from "../../modules/generationRatioSource.js";
import { applyVideoAdaptiveAspectRatio } from "../../modules/videoAspectRatioExecution.js";
function getAdaptiveSourceKind(_0x47da3b = "") {
  const _0xb305f7 = String(_0x47da3b || "").toLowerCase();
  if (_0xb305f7.includes("image")) {
    return "image";
  }
  if (_0xb305f7.includes("video")) {
    return "video";
  }
  return "";
}
function pickAdaptiveSourceSize({
  inEdges = [],
  nodes = {},
  nodeData = {},
  preferConfiguredSource = false
} = {}) {
  const _0x1a0c1e = [];
  for (const _0x3151e8 of inEdges) {
    const _0x38a78d = nodes?.[_0x3151e8?.sourceId];
    if (!_0x38a78d) {
      continue;
    }
    const adaptiveSourceKind = getAdaptiveSourceKind(_0x38a78d?.type);
    if (!adaptiveSourceKind) {
      continue;
    }
    const generationRatioSizeWithDom = getGenerationRatioSizeWithDom({
      nodeId: _0x3151e8?.sourceId,
      nodeData: _0x38a78d,
      edge: _0x3151e8,
      includeNodeFrame: true
    });
    if (!(generationRatioSizeWithDom?.width > 0) || !(generationRatioSizeWithDom?.height > 0)) {
      continue;
    }
    _0x1a0c1e.push({
      edge: _0x3151e8,
      kind: adaptiveSourceKind,
      size: generationRatioSizeWithDom
    });
  }
  if (preferConfiguredSource) {
    const generationDisplayRatioSourceConfig = getGenerationDisplayRatioSourceConfig(nodeData);
    const _0x540cc1 = generationDisplayRatioSourceConfig?.kind ? _0x1a0c1e.filter(_0x4e86c8 => _0x4e86c8.kind === generationDisplayRatioSourceConfig.kind) : _0x1a0c1e;
    const _0x2fa5cd = Array.isArray(generationDisplayRatioSourceConfig?.slots) ? generationDisplayRatioSourceConfig.slots : generationDisplayRatioSourceConfig?.slot ? [generationDisplayRatioSourceConfig.slot] : [];
    for (const _0x22647f of _0x2fa5cd) {
      const _0x2b5b77 = _0x540cc1.find(_0x115f7c => String(_0x115f7c.edge?.refSlot || "").trim() === _0x22647f);
      if (_0x2b5b77?.size) {
        return _0x2b5b77.size;
      }
    }
    const _0x1a5589 = generationDisplayRatioSourceConfig?.inputIndex !== undefined ? generationDisplayRatioSourceConfig.inputIndex : generationDisplayRatioSourceConfig?.fallbackIndex;
    if (Number.isInteger(_0x1a5589) && _0x1a5589 >= 0 && _0x1a5589 < _0x540cc1.length) {
      return _0x540cc1[_0x1a5589]?.size || null;
    }
    if (_0x540cc1[0]?.size) {
      return _0x540cc1[0].size;
    }
  }
  return _0x1a0c1e.find(_0x1c42a2 => _0x1c42a2.kind === "image")?.size || _0x1a0c1e.find(_0x5427f7 => _0x5427f7.kind === "video")?.size || null;
}
export function applyVideoNodeAdaptiveAspectRatio(_0x9498d3, {
  inEdges = [],
  nodes = {},
  nodeData = {},
  provider = "",
  model = "",
  modelManifest = null
} = {}) {
  const adaptiveSourceSize = pickAdaptiveSourceSize({
    inEdges: inEdges,
    nodes: nodes,
    nodeData: nodeData,
    preferConfiguredSource: Boolean(modelManifest?.inputSlots?.displayAspectRatioSource)
  });
  return applyVideoAdaptiveAspectRatio(_0x9498d3, {
    nodeData: nodeData,
    modelManifest: modelManifest,
    provider: provider,
    model: model,
    displayWidth: 0,
    displayHeight: 0,
    sourceWidth: adaptiveSourceSize?.width || 0,
    sourceHeight: adaptiveSourceSize?.height || 0
  });
}
