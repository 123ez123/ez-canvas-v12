import AppStoreDefault from "../../core/stores/appStore.js";
import { getFixedInputSlotConfigFromManifest } from "../../modules/fixedInputAssetRefs.js";
import { buildVideoFixedSlotEntriesForSummary } from "./fixedInputSlotHelpers.js";
import { buildRunningHubVideoFixedSlotSummaryPatch } from "./runningHubVideoSubmitPayload.js";
function readStoreState() {
  if (typeof AppStoreDefault.getStateRaw === "function") {
    return AppStoreDefault.getStateRaw();
  } else {
    return AppStoreDefault.getState();
  }
}
function buildStorePatch(_0x161787, _0x3bdae3) {
  const _0xaf6e56 = {
    ..._0x3bdae3
  };
  if (!_0x3bdae3.rhBerniniFunction) {
    return _0xaf6e56;
  }
  const _0x191f09 = {
    ...(_0x161787?.generationParams || {}),
    rhBerniniFunction: _0x3bdae3.rhBerniniFunction
  };
  _0xaf6e56.generationParams = _0x191f09;
  const _0x420ed5 = String(_0x161787?.model || "").trim();
  if (_0x420ed5) {
    _0xaf6e56.generationParamsByModel = {
      ...(_0x161787?.generationParamsByModel || {}),
      [_0x420ed5]: _0x191f09
    };
  }
  return _0xaf6e56;
}
export function syncVideoNodeFixedInputSummary({
  nodeId: _0x57d700,
  nodeData = {},
  promptEl = null,
  syncStore = false
} = {}) {
  const fixedInputSlotConfigFromManifest = getFixedInputSlotConfigFromManifest(nodeData || {});
  let incomingEdges = AppStoreDefault.getIncomingEdges(_0x57d700);
  if (!fixedInputSlotConfigFromManifest) {
    return {
      nodeData: nodeData,
      fixedInputConfig: null,
      inEdges: incomingEdges,
      changed: false
    };
  }
  incomingEdges = incomingEdges.filter(_0x5825c2 => _0x5825c2?.targetId === _0x57d700);
  const _0x7ae081 = String(nodeData?.model || "").trim();
  const runningHubVideoFixedSlotSummaryPatch = buildRunningHubVideoFixedSlotSummaryPatch({
    model: _0x7ae081,
    nodeData: nodeData,
    slotEntries: buildVideoFixedSlotEntriesForSummary({
      fixedInputConfig: fixedInputSlotConfigFromManifest,
      inEdges: incomingEdges,
      nodes: readStoreState().nodes || {},
      promptEl: promptEl,
      nodeData: nodeData
    })
  });
  const rhBerniniFunction = Object.entries(runningHubVideoFixedSlotSummaryPatch).some(([_0x80cc98, _0x51e143]) => nodeData?.[_0x80cc98] !== _0x51e143) || runningHubVideoFixedSlotSummaryPatch.rhBerniniFunction && nodeData?.generationParams?.rhBerniniFunction !== runningHubVideoFixedSlotSummaryPatch.rhBerniniFunction;
  if (!rhBerniniFunction) {
    return {
      nodeData: nodeData,
      fixedInputConfig: fixedInputSlotConfigFromManifest,
      inEdges: incomingEdges,
      changed: false
    };
  }
  const storePatch = buildStorePatch(nodeData, runningHubVideoFixedSlotSummaryPatch);
  if (syncStore) {
    AppStoreDefault.updateNodeData(_0x57d700, storePatch);
  }
  return {
    nodeData: {
      ...nodeData,
      ...storePatch
    },
    fixedInputConfig: fixedInputSlotConfigFromManifest,
    inEdges: incomingEdges,
    changed: true,
    patch: storePatch
  };
}
