import { emitGenerationTaskCenterUpdate } from "../modules/generationTaskCenterEvents.js";
import { getModelManifest } from "../manifests/index.js";
import { getProviderConfig } from "../../api/configApi.js";
import { translateManifestText } from "../i18n/manifestText.js";
import { resolveTaskCenterThumbnail } from "../modules/taskCenterThumbnail.js";
const storeIds = new WeakMap();
let storeSequence = 0;
export function reportRuntimeTask(_0x20da8d, response_2a9ec4 = {}) {
  if (!_0x20da8d) {
    return;
  }
  const spec = _0x20da8d.spec || {};
  const _0x5a18b6 = _0x20da8d.getTaskNode?.() || {};
  const modelManifest = getModelManifest(spec.modelId);
  _0x20da8d.taskCenterProviderProfileId ??= spec.providerProfileId || spec.payload?.providerProfileId || spec.payload?.rhProviderProfileId || getProviderConfig(spec.provider)?.providerProfileId || "";
  const _0x3938be = {
    queued: "waiting",
    running: "processing",
    pending: "processing",
    paused: "waiting",
    success: "complete",
    failed: "failed",
    cancelled: "cancelled"
  }[response_2a9ec4.status];
  if (!_0x3938be) {
    return;
  }
  if (_0x20da8d.store && !storeIds.has(_0x20da8d.store)) {
    storeIds.set(_0x20da8d.store, "store-" + ++storeSequence);
  }
  _0x20da8d.taskCenterTaskId ||= "generation:" + (_0x20da8d.taskScopeId || storeIds.get(_0x20da8d.store) || _0x20da8d.projectId) + ":" + _0x20da8d.targetNodeId + ":" + _0x20da8d.startedAt;
  const _0x585e0e = ["complete", "failed", "cancelled"].includes(_0x3938be);
  emitGenerationTaskCenterUpdate({
    taskId: _0x20da8d.taskCenterTaskId,
    source: "generation",
    nodeId: _0x20da8d.targetNodeId,
    kind: modelManifest?.kind || spec.taskType,
    title: _0x5a18b6.name || _0x5a18b6.title || translateManifestText(modelManifest?.displayName) || spec.modelId,
    provider: spec.provider,
    modelId: spec.modelId,
    adapterType: spec.adapterType,
    providerProfileId: _0x20da8d.taskCenterProviderProfileId,
    projectId: _0x20da8d.projectId,
    canvasId: _0x20da8d.taskScopeId,
    navigation: {
      source: "canvas",
      projectId: _0x20da8d.projectId,
      canvasId: _0x20da8d.taskScopeId,
      nodeId: _0x20da8d.targetNodeId
    },
    status: _0x3938be,
    progress: _0x585e0e && _0x3938be === "complete" ? 1 : null,
    message: response_2a9ec4.message || (response_2a9ec4.status === "paused" ? "等待恢复" : String(_0x5a18b6.statusMessage || _0x5a18b6.rhStatusMessage || "")),
    error: _0x3938be === "failed" ? String(_0x5a18b6.jobError || _0x5a18b6.asyncTaskError || _0x5a18b6.rhTaskError || "") : "",
    remoteTaskId: _0x20da8d.taskId,
    cancellable: !_0x585e0e && response_2a9ec4.status !== "paused" && spec.cancellable === true,
    result: _0x3938be === "complete" ? {
      localPath: _0x5a18b6.localPath,
      images: _0x5a18b6.images,
      videos: _0x5a18b6.videos,
      audios: _0x5a18b6.audios
    } : null,
    thumbnail: _0x3938be === "complete" ? resolveTaskCenterThumbnail(_0x5a18b6, modelManifest?.kind || spec.taskType) : null,
    createdAt: _0x20da8d.startedAt,
    startedAt: _0x20da8d.startedAt,
    finishedAt: _0x585e0e ? Date.now() : 0
  });
}
