import { publishTaskCenterSnapshot } from "../generationTaskCenterEvents.js";
import { normalizeTaskCenterStatus } from "../taskCenterModel.js";
import { getModelManifest } from "../../manifests/index.js";
import { resolveTaskCenterThumbnail } from "../taskCenterThumbnail.js";
function latestBatch(_0xed307 = []) {
  const _0x1a1a27 = _0xed307.at(-1);
  if (!_0x1a1a27) {
    return [];
  }
  if (_0x1a1a27.createdAt) {
    return _0xed307.filter(_0x46d994 => _0x46d994.createdAt === _0x1a1a27.createdAt);
  } else {
    return [_0x1a1a27];
  }
}
export function reportReplacementTaskCenter(_0x5ae4b4 = {}) {
  if (!_0x5ae4b4.id) {
    return;
  }
  const workspace = _0x5ae4b4.workspace || {};
  const _0x228698 = [];
  const _0x1d3276 = (_0x30d0f2, _0x3d8946, response_1c8e2e = {}, _0x5dfa99 = {}, _0x174e27 = null) => {
    const taskCenterStatus = normalizeTaskCenterStatus(response_1c8e2e.status);
    if (!taskCenterStatus) {
      return;
    }
    const modelManifest = getModelManifest(response_1c8e2e.modelId);
    _0x228698.push({
      taskId: "replacement:" + _0x5ae4b4.id + ":" + _0x30d0f2 + ":" + (response_1c8e2e.requestId || response_1c8e2e.startedAt || "current"),
      source: "replacement-studio",
      kind: _0x30d0f2.split(":")[0],
      title: _0x3d8946,
      projectId: _0x5ae4b4.id,
      projectTitle: _0x5ae4b4.name || _0x5ae4b4.title || "",
      modelId: response_1c8e2e.modelId || "",
      provider: response_1c8e2e.provider || modelManifest?.provider || "",
      providerProfileId: response_1c8e2e.providerProfileId || "",
      adapterType: modelManifest?.adapterType || "",
      remoteTaskId: response_1c8e2e.taskId || "",
      status: taskCenterStatus,
      message: response_1c8e2e.message || "",
      error: response_1c8e2e.error || "",
      progress: Number.isFinite(response_1c8e2e.progress) ? response_1c8e2e.progress / 100 : null,
      createdAt: Number(response_1c8e2e.startedAt) || 0,
      startedAt: Number(response_1c8e2e.startedAt) || 0,
      finishedAt: Number(response_1c8e2e.finishedAt) || 0,
      cancellable: false,
      thumbnail: taskCenterStatus === "complete" ? resolveTaskCenterThumbnail(_0x174e27, _0x30d0f2.split(":")[0]) : null,
      navigation: {
        source: "replacement-studio",
        projectId: _0x5ae4b4.id,
        ..._0x5dfa99
      }
    });
  };
  for (const [_0xfba7f, _0xc4eb3c] of [["image", workspace.imageGenerationsByShotId], ["video", workspace.videoGenerationsByShotId]]) {
    for (const [_0x54ffaf, _0x2ef99e] of Object.entries(_0xc4eb3c || {})) {
      const _0x42be8e = _0x5ae4b4.shots?.find(_0x1297ea => _0x1297ea.id === _0x54ffaf);
      const _0x4afe8d = latestBatch(_0x42be8e?.[_0xfba7f === "image" ? "replacementImage" : "replacementVideo"]?.results);
      _0x1d3276(_0xfba7f + ":" + _0x54ffaf, (_0x42be8e?.name || _0x42be8e?.title || _0x54ffaf) + " · " + (_0xfba7f === "image" ? "图片生成" : "视频生成"), _0x2ef99e, {
        shotId: _0x54ffaf,
        step: _0xfba7f === "image" ? 2 : 3
      }, _0x4afe8d.length ? {
        [_0xfba7f === "image" ? "images" : "videos"]: _0x4afe8d
      } : null);
    }
  }
  _0x1d3276("analysis", "原片分析", workspace.sourceAnalysis);
  _0x1d3276("identity", "人物识别", workspace.identityAnalysis);
  _0x1d3276("preparation", "镜头准备", workspace.videoPreparation);
  for (const _0x255ce4 of _0x5ae4b4.characters || []) {
    for (const _0x678805 of _0x255ce4.appearances || []) {
      _0x1d3276("appearance:" + _0x255ce4.id + ":" + _0x678805.id, (_0x255ce4.name || "角色") + " · " + (_0x678805.name || "形象生成"), {
        status: _0x678805.generationStatus,
        error: _0x678805.error
      }, {
        characterId: _0x255ce4.id,
        appearanceId: _0x678805.id
      }, _0x678805.generatedImage || _0x678805);
    }
  }
  publishTaskCenterSnapshot({
    source: "replacement-studio",
    projectId: _0x5ae4b4.id
  }, _0x228698);
}
