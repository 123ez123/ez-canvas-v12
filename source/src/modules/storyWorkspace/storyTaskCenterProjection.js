import { emitGenerationTaskCenterUpdate } from "../generationTaskCenterEvents.js";
import { normalizeTaskCenterStatus } from "../taskCenterModel.js";
import { getModelManifest } from "../../manifests/index.js";
import { resolveTaskCenterThumbnail } from "../taskCenterThumbnail.js";
import { getStoryAssetAppearances } from "./storyAssetAppearances.js";
function resultThumbnail(_0x2415a1, _0x21c56e) {
  if (_0x21c56e.type === "asset-image") {
    const _0x528336 = _0x2415a1.assets?.find(_0x554203 => _0x554203.id === _0x21c56e.scope?.assetId);
    const _0x2d0f6b = _0x528336 && getStoryAssetAppearances(_0x528336).find(_0x4f6ab4 => _0x4f6ab4.id === _0x21c56e.scope?.appearanceId);
    if (_0x2d0f6b) {
      return resolveTaskCenterThumbnail({
        images: _0x2d0f6b.generatedImages?.length ? _0x2d0f6b.generatedImages : [_0x2d0f6b.generatedImage || _0x2d0f6b]
      }, "image");
    } else {
      return null;
    }
  }
  if (_0x21c56e.type === "clip-video") {
    const _0x4b9e07 = _0x2415a1.episodes?.find(_0x2a65c6 => _0x2a65c6.id === _0x21c56e.scope?.episodeId);
    const _0x2fff80 = _0x4b9e07?.clips?.find(_0x5ba94b => _0x5ba94b.id === _0x21c56e.scope?.clipId);
    return resolveTaskCenterThumbnail(_0x2fff80?.video?.results?.at(-1), "video");
  }
  return null;
}
export function reportStoryTaskCenter(_0x168ed7 = {}) {
  const project = _0x168ed7.project;
  if (!project?.id) {
    return;
  }
  for (const response_303a03 of project.backgroundTasks || []) {
    const taskCenterStatus = normalizeTaskCenterStatus(response_303a03.status);
    if (!taskCenterStatus) {
      continue;
    }
    const modelManifest = getModelManifest(response_303a03.modelId);
    emitGenerationTaskCenterUpdate({
      taskId: "story:" + project.id + ":" + response_303a03.id + ":" + response_303a03.startedAt,
      source: "story-workspace",
      kind: response_303a03.type,
      title: response_303a03.label,
      projectId: project.id,
      projectTitle: project.title || project.name || "",
      provider: response_303a03.provider || modelManifest?.provider || "",
      modelId: response_303a03.modelId,
      providerProfileId: response_303a03.providerProfileId || "",
      adapterType: modelManifest?.adapterType || "",
      remoteTaskId: response_303a03.remoteTaskId,
      status: taskCenterStatus,
      message: response_303a03.message,
      error: response_303a03.error,
      startedAt: response_303a03.startedAt,
      createdAt: response_303a03.startedAt,
      finishedAt: response_303a03.finishedAt,
      progress: null,
      cancellable: false,
      thumbnail: taskCenterStatus === "complete" ? resultThumbnail(_0x168ed7, response_303a03) : null,
      navigation: {
        source: "story-workspace",
        projectId: project.id,
        ...response_303a03.scope
      }
    });
  }
}
