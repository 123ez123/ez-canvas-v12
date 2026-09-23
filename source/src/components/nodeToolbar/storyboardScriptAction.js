import { generateId } from "../../core/math.js";
import { createStoryboardScriptNodeData, STORYBOARD_SCRIPT_DEFAULT_SIZE } from "../../core/storyboardScriptFactory.js";
import AppStoreDefault from "../../core/stores/appStore.js";
import { addEdgeWithPolicies, isValidConnection } from "../../modules/interaction/EdgeController.js";
import { commit } from "../../modules/history.js";
import { calcSafeSpawnPosNearNode } from "../../modules/nodeSpawn.js";
import { t } from "../../i18n/index.js";
export function getVideoStoryboardScriptDefaultPrompt() {
  return storyboardActionText("videoDefaultPrompt");
}
export const VIDEO_STORYBOARD_SCRIPT_DEFAULT_PROMPT = getVideoStoryboardScriptDefaultPrompt();
function getGraphStore(_0x3583de) {
  return _0x3583de?.graphStore || _0x3583de || AppStoreDefault;
}
function readStateSnapshot({
  storeInstance: _0x1b451a,
  getStateSnapshot: _0x1c14f6
} = {}) {
  if (typeof _0x1c14f6 === "function") {
    const _0x3950a7 = _0x1c14f6();
    if (_0x3950a7 && typeof _0x3950a7 === "object") {
      return _0x3950a7;
    }
  }
  const graphStore = getGraphStore(_0x1b451a);
  if (typeof graphStore?.getStateRaw === "function") {
    return graphStore.getStateRaw();
  }
  if (typeof graphStore?.getState === "function") {
    return graphStore.getState();
  }
  if (typeof _0x1b451a?.getStateRaw === "function") {
    return _0x1b451a.getStateRaw();
  }
  if (typeof _0x1b451a?.getState === "function") {
    return _0x1b451a.getState();
  }
  return {};
}
function notify(_0x2e5d1e, _0x2c8748 = "warn") {
  const showToast = globalThis.window?.showToast;
  if (typeof showToast === "function") {
    showToast(_0x2e5d1e, _0x2c8748);
  }
}
function storyboardActionText(_0x5c4fa4, _0x5878a6 = {}) {
  return t("nodeToolbar.storyboardScriptAction." + _0x5c4fa4, _0x5878a6);
}
function isVideoSourceNode(_0x480e2d) {
  const _0x26e4e2 = String(_0x480e2d?.type || "").trim();
  return _0x26e4e2 === "source-video" || _0x26e4e2 === "ai-video" || _0x26e4e2 === "video";
}
export function createConnectedStoryboardScriptNode({
  sourceNodeId: _0x3de506,
  sourceNode: _0x245d9f,
  storeInstance = AppStoreDefault,
  getStateSnapshot: _0x4854c7,
  addEdgeWithPolicies = addEdgeWithPolicies,
  isValidConnectionFn = isValidConnection,
  commit = commit,
  generateId = generateId,
  calcSafeSpawnPosNearNode = calcSafeSpawnPosNearNode
} = {}) {
  const graphStore = getGraphStore(storeInstance);
  const stateSnapshot = readStateSnapshot({
    storeInstance: graphStore,
    getStateSnapshot: _0x4854c7
  });
  const nodes = stateSnapshot?.nodes || {};
  const _0x3cfd26 = String(_0x3de506 || _0x245d9f?.id || "").trim();
  const _0x102c2c = nodes[_0x3cfd26] || _0x245d9f || null;
  const _0x426dd9 = String(_0x102c2c?.id || _0x3cfd26 || "").trim();
  if (!_0x426dd9 || !_0x102c2c) {
    notify(storyboardActionText("missingSource"));
    return {
      ok: false,
      reason: "missing-source"
    };
  }
  const id = generateId("storyboard-script");
  const width = STORYBOARD_SCRIPT_DEFAULT_SIZE.width;
  const height = STORYBOARD_SCRIPT_DEFAULT_SIZE.height;
  const _0x5411c4 = calcSafeSpawnPosNearNode(nodes, _0x102c2c, width, height);
  const _0x4d4382 = isVideoSourceNode(_0x102c2c) ? getVideoStoryboardScriptDefaultPrompt() : "";
  const storyboardScriptNodeData = createStoryboardScriptNodeData({
    id: id,
    x: _0x5411c4.x,
    y: _0x5411c4.y,
    width: width,
    height: height,
    storyboardScript: _0x4d4382 ? {
      prompt: _0x4d4382,
      sourceMode: "video"
    } : {}
  });
  if (_0x4d4382) {
    storyboardScriptNodeData.prompt = _0x4d4382;
  }
  if (typeof isValidConnectionFn === "function" && !isValidConnectionFn(_0x102c2c, storyboardScriptNodeData)) {
    notify(storyboardActionText("invalidConnection"));
    return {
      ok: false,
      reason: "invalid-connection"
    };
  }
  if (typeof graphStore?.addNode !== "function") {
    notify(storyboardActionText("missingAddNode"), "error");
    return {
      ok: false,
      reason: "missing-add-node"
    };
  }
  graphStore.addNode(storyboardScriptNodeData);
  const _0x5d34ca = addEdgeWithPolicies({
    sourceId: _0x426dd9,
    targetId: id
  });
  if (!_0x5d34ca) {
    graphStore.deleteNodes?.([id]);
    notify(storyboardActionText("connectFailed"), "error");
    return {
      ok: false,
      reason: "connect-failed"
    };
  }
  graphStore.setSelectedNodes?.([id]);
  commit?.();
  return {
    ok: true,
    nodeId: id
  };
}
export function bindStoryboardScriptToolbarAction({
  toolbarEl: _0x4eb83e,
  nodeData: _0x301a45,
  store: _0x224f5c = AppStoreDefault,
  getStateSnapshot: _0x451424,
  buttonSelector = ".act-storyboard-script",
  addEdgeWithPolicies: _0x3cae8e,
  isValidConnectionFn: _0x555747,
  commit: _0x1d70c8,
  generateId: _0x3b7442,
  calcSafeSpawnPosNearNode: _0x14cad7
} = {}) {
  const element_52d574 = _0x4eb83e?.querySelector?.(buttonSelector);
  if (!element_52d574) {
    return;
  }
  element_52d574.addEventListener("click", event_590009 => {
    event_590009.preventDefault();
    event_590009.stopPropagation();
    createConnectedStoryboardScriptNode({
      sourceNodeId: _0x301a45?.id,
      sourceNode: _0x301a45,
      storeInstance: _0x224f5c,
      getStateSnapshot: _0x451424,
      addEdgeWithPolicies: _0x3cae8e,
      isValidConnectionFn: _0x555747,
      commit: _0x1d70c8,
      generateId: _0x3b7442,
      calcSafeSpawnPosNearNode: _0x14cad7
    });
  });
}
