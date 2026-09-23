import { STORY_CLIP_MEDIA_TYPE_IMAGE, STORY_CLIP_MEDIA_TYPE_VIDEO, getStoryClipFrameMediaType, normalizeStoryClipFrame, normalizeStoryClipFrames, resolveStoryClipFrameImageUrl, resolveStoryClipFrameMediaUrl, upsertStoryClipFrame } from "./storyClipFrames.js";
const IMAGE_NODE_TYPES = new Set(["source-image", "ai-image", "image"]);
const VIDEO_NODE_TYPES = new Set(["source-video", "ai-video", "video"]);
function asObject(_0x1b948b) {
  if (_0x1b948b && typeof _0x1b948b === "object" && !Array.isArray(_0x1b948b)) {
    return _0x1b948b;
  } else {
    return {};
  }
}
function normalizeText(_0x207241) {
  return String(_0x207241 || "").trim();
}
function normalizeIndex(_0x500ba0, _0x4efd3e) {
  const _0x170f54 = Math.trunc(Number(_0x500ba0));
  if (!Number.isFinite(_0x170f54) || _0x4efd3e <= 0) {
    return 0;
  }
  return Math.max(0, Math.min(_0x4efd3e - 1, _0x170f54));
}
function firstText(..._0x19ee4f) {
  return _0x19ee4f.map(normalizeText).find(Boolean) || "";
}
function hashText(_0x350e98) {
  let _0x4a78be = 2166136261;
  for (const _0x11f1a5 of String(_0x350e98 || "")) {
    _0x4a78be ^= _0x11f1a5.charCodeAt(0);
    _0x4a78be = Math.imul(_0x4a78be, 16777619);
  }
  return (_0x4a78be >>> 0).toString(36);
}
function withoutNodeType(_0x5ae6c1) {
  const _0x213b30 = {
    ...asObject(_0x5ae6c1)
  };
  delete _0x213b30.type;
  return _0x213b30;
}
function getActiveMediaItem(_0x390b47, _0x5c8298, _0xe6be8d) {
  const _0x597f57 = Array.isArray(_0x390b47?.[_0x5c8298]) ? _0x390b47[_0x5c8298] : [];
  const _0x3c6313 = _0xe6be8d.map(_0x12fe7d => _0x390b47?.[_0x12fe7d]).find(_0x39d704 => _0x39d704 !== undefined);
  return asObject(_0x597f57[normalizeIndex(_0x3c6313, _0x597f57.length)]);
}
function buildCanvasMediaFrameId(_0x13e39b, _0x145e13) {
  return "story-canvas-media-" + hashText(normalizeText(_0x13e39b) + ":" + normalizeText(_0x145e13));
}
function findEpisodeContext(_0x43cd4b, {
  binding = {},
  existingFrame = null,
  episodeId = "",
  clipId = ""
} = {}) {
  const _0x4094b7 = Array.isArray(_0x43cd4b?.episodes) ? _0x43cd4b.episodes : [];
  const _0x5477ed = firstText(binding.clipFrameClipId, binding.clipId, existingFrame?.clipId, clipId);
  const _0x289da7 = firstText(binding.clipFrameEpisodeId, binding.episodeId, existingFrame?.episodeId, episodeId);
  let _0x5e1e54 = _0x4094b7.find(_0x409e5b => normalizeText(_0x409e5b?.id) === _0x289da7);
  if (!_0x5e1e54 && _0x5477ed) {
    _0x5e1e54 = _0x4094b7.find(_0x791ee1 => Array.isArray(_0x791ee1?.clips) && _0x791ee1.clips.some(_0x27768a => normalizeText(_0x27768a?.id) === _0x5477ed));
  }
  _0x5e1e54 ||= _0x4094b7[0] || null;
  const _0x1cf869 = Array.isArray(_0x5e1e54?.clips) ? _0x5e1e54.clips : [];
  const _0x2c7313 = _0x1cf869.find(_0x34b333 => normalizeText(_0x34b333?.id) === _0x5477ed) || _0x1cf869[0] || null;
  return {
    episode: _0x5e1e54,
    clip: _0x2c7313
  };
}
export function isStoryCanvasMediaNode(_0x48d70a = {}) {
  const text = normalizeText(_0x48d70a.type);
  return IMAGE_NODE_TYPES.has(text) || VIDEO_NODE_TYPES.has(text);
}
function isStoryWorkspaceClipVideoNode(_0x2f99ef = {}) {
  return VIDEO_NODE_TYPES.has(normalizeText(_0x2f99ef.type)) && normalizeText(_0x2f99ef.storyWorkspaceBinding?.kind) === "clip-video";
}
export function resolveStoryCanvasNodeMedia(asset = {}) {
  const text = normalizeText(asset.type);
  if (IMAGE_NODE_TYPES.has(text)) {
    const activeMediaItem = getActiveMediaItem(asset, "images", ["mainImageIndex", "activeImageIndex"]);
    const _0x56cabb = firstText(activeMediaItem.imageUrl, activeMediaItem.url, asset.imageUrl, asset.src, asset.url, activeMediaItem.sourceUrl, asset.sourceUrl, activeMediaItem.thumbUrl, asset.thumbUrl);
    const _0x1a0c3f = firstText(activeMediaItem.localPath, asset.localPath);
    const _0x5cff86 = firstText(activeMediaItem.originalLocalPath, asset.originalLocalPath);
    const _0xfb083f = firstText(activeMediaItem.displayLocalPath, asset.displayLocalPath);
    const _0x6c18bd = firstText(activeMediaItem.thumbLocalPath, asset.thumbLocalPath);
    if (![_0x56cabb, _0x1a0c3f, _0x5cff86, _0xfb083f, _0x6c18bd].some(Boolean)) {
      return null;
    }
    return {
      mediaType: STORY_CLIP_MEDIA_TYPE_IMAGE,
      imageUrl: _0x56cabb,
      sourceUrl: firstText(activeMediaItem.sourceUrl, asset.sourceUrl, _0x56cabb),
      localPath: _0x1a0c3f,
      originalLocalPath: _0x5cff86,
      displayLocalPath: _0xfb083f,
      thumbLocalPath: _0x6c18bd,
      fileName: firstText(activeMediaItem.fileName, activeMediaItem.filename, asset.fileName, asset.filename),
      width: Number(activeMediaItem.width || activeMediaItem.originalWidth || asset.originalWidth || asset.width) || 0,
      height: Number(activeMediaItem.height || activeMediaItem.originalHeight || asset.originalHeight || asset.height) || 0
    };
  }
  if (VIDEO_NODE_TYPES.has(text)) {
    const activeMediaItem = getActiveMediaItem(asset, "videos", ["mainVideoIndex", "activeVideoIndex"]);
    const _0x110357 = firstText(activeMediaItem.videoUrl, activeMediaItem.url, asset.videoUrl, asset.src, asset.url, activeMediaItem.sourceUrl, asset.sourceUrl);
    const _0x26f0b3 = firstText(activeMediaItem.localPath, asset.localPath);
    const _0x25f905 = firstText(activeMediaItem.originalLocalPath, asset.originalLocalPath);
    const _0x366b83 = firstText(activeMediaItem.displayLocalPath, asset.displayLocalPath);
    if (![_0x110357, _0x26f0b3, _0x25f905, _0x366b83].some(Boolean)) {
      return null;
    }
    return {
      mediaType: STORY_CLIP_MEDIA_TYPE_VIDEO,
      videoUrl: _0x110357,
      sourceUrl: firstText(activeMediaItem.sourceUrl, asset.sourceUrl, _0x110357),
      localPath: _0x26f0b3,
      originalLocalPath: _0x25f905,
      displayLocalPath: _0x366b83,
      thumbUrl: firstText(activeMediaItem.thumbUrl, activeMediaItem.posterUrl, asset.thumbUrl, asset.posterUrl),
      posterUrl: firstText(activeMediaItem.posterUrl, asset.posterUrl),
      thumbLocalPath: firstText(activeMediaItem.thumbLocalPath, activeMediaItem.posterLocalPath, asset.thumbLocalPath, asset.posterLocalPath),
      posterLocalPath: firstText(activeMediaItem.posterLocalPath, asset.posterLocalPath),
      fileName: firstText(activeMediaItem.fileName, activeMediaItem.filename, asset.fileName, asset.filename),
      width: Number(activeMediaItem.videoWidth || activeMediaItem.width || asset.videoWidth || asset.width) || 0,
      height: Number(activeMediaItem.videoHeight || activeMediaItem.height || asset.videoHeight || asset.height) || 0,
      videoDuration: Math.max(0, Number(activeMediaItem.videoDuration || activeMediaItem.duration || asset.videoDuration || asset.duration) || 0),
      videoFps: Math.max(0, Number(activeMediaItem.videoFps || activeMediaItem.fps || asset.videoFps || asset.fps) || 0)
    };
  }
  return null;
}
export function buildStoryCanvasMediaFrame({
  canvasId = "",
  node = {},
  projectData = {},
  existingFrame = null,
  episodeId = "",
  clipId = "",
  now = Date.now
} = {}) {
  if (!isStoryCanvasMediaNode(node)) {
    return null;
  }
  if (isStoryWorkspaceClipVideoNode(node)) {
    return null;
  }
  const storyCanvasNodeMedia = resolveStoryCanvasNodeMedia(node);
  if (!storyCanvasNodeMedia) {
    return null;
  }
  const _0x4fb120 = asObject(node.storyWorkspaceBinding);
  const {
    episode: episode,
    clip: clip
  } = findEpisodeContext(projectData, {
    binding: _0x4fb120,
    existingFrame: existingFrame,
    episodeId: episodeId,
    clipId: clipId
  });
  const text = normalizeText(canvasId);
  const text2 = normalizeText(node.id);
  if (!text || !text2) {
    return null;
  }
  const _0x6c463c = firstText(_0x4fb120.clipFrameId, existingFrame?.id, buildCanvasMediaFrameId(text, text2));
  const _0xda62ea = Math.max(0, Number(existingFrame?.createdAt) || Number(now?.()) || Date.now());
  return normalizeStoryClipFrame({
    ...asObject(existingFrame),
    ...storyCanvasNodeMedia,
    id: _0x6c463c,
    name: firstText(node.name, existingFrame?.name, clip?.title, "画布媒体"),
    episodeId: normalizeText(episode?.id),
    episodeTitle: normalizeText(episode?.title),
    clipId: normalizeText(clip?.id),
    clipTitle: firstText(clip?.title, existingFrame?.clipTitle, "片段"),
    currentTimeSec: 0,
    endTimeSec: storyCanvasNodeMedia.mediaType === STORY_CLIP_MEDIA_TYPE_VIDEO ? storyCanvasNodeMedia.videoDuration : 0,
    sourceKey: "canvas-node:" + text + ":" + text2,
    canvasId: text,
    canvasNodeId: text2,
    createdAt: _0xda62ea
  });
}
export function reconcileStoryCanvasMediaNodes(_0x1bbf92 = {}, {
  canvasId = "",
  nodes = [],
  episodeId = "",
  clipId = "",
  now = Date.now
} = {}) {
  if (!_0x1bbf92?.project || !Array.isArray(nodes)) {
    return false;
  }
  const text = normalizeText(canvasId);
  if (!text || normalizeText(_0x1bbf92.project.canvasBinding?.canvasId) !== text) {
    return false;
  }
  const text2 = normalizeText(_0x1bbf92.project.id);
  const storyClipFrames = normalizeStoryClipFrames(_0x1bbf92.clipFrames);
  let _0x2b02f2 = storyClipFrames;
  for (const _0x21c0c7 of nodes) {
    const text3 = normalizeText(_0x21c0c7?.id);
    if (!text3) {
      continue;
    }
    const _0x510d35 = asObject(_0x21c0c7?.storyWorkspaceBinding);
    const _0x4582bf = _0x2b02f2.find(_0x253588 => normalizeText(_0x253588?.canvasId) === text && normalizeText(_0x253588?.canvasNodeId) === text3) || _0x2b02f2.find(_0x43d12e => normalizeText(_0x43d12e?.id) === normalizeText(_0x510d35.clipFrameId));
    const text4 = normalizeText(_0x510d35.projectId);
    if (text4 && text2 && text4 !== text2) {
      if (_0x4582bf) {
        _0x2b02f2 = _0x2b02f2.filter(_0x5db935 => _0x5db935.id !== _0x4582bf.id);
      }
      continue;
    }
    const storyCanvasMediaFrame = buildStoryCanvasMediaFrame({
      canvasId: text,
      node: _0x21c0c7,
      projectData: _0x1bbf92,
      existingFrame: _0x4582bf,
      episodeId: episodeId,
      clipId: clipId,
      now: now
    });
    if (!storyCanvasMediaFrame) {
      if (_0x4582bf) {
        _0x2b02f2 = _0x2b02f2.filter(_0x33b055 => _0x33b055.id !== _0x4582bf.id);
      }
      continue;
    }
    _0x2b02f2 = upsertStoryClipFrame(_0x2b02f2, storyCanvasMediaFrame);
  }
  if (JSON.stringify(storyClipFrames) === JSON.stringify(_0x2b02f2)) {
    return false;
  }
  _0x1bbf92.clipFrames = _0x2b02f2;
  return true;
}
export function buildStoryClipFrameCanvasNodeData({
  project = {},
  frame = {}
} = {}) {
  const storyClipFrame = normalizeStoryClipFrame(frame);
  const storyClipFrameMediaType = getStoryClipFrameMediaType(storyClipFrame);
  const _0x2d0dd8 = {
    name: normalizeText(storyClipFrame.name) || "片段帧",
    sourceUrl: normalizeText(storyClipFrame.sourceUrl),
    localPath: normalizeText(storyClipFrame.localPath),
    originalLocalPath: normalizeText(storyClipFrame.originalLocalPath),
    displayLocalPath: normalizeText(storyClipFrame.displayLocalPath),
    thumbLocalPath: normalizeText(storyClipFrame.thumbLocalPath),
    fileName: normalizeText(storyClipFrame.fileName),
    storyWorkspaceBinding: {
      projectId: normalizeText(project.id),
      episodeId: normalizeText(storyClipFrame.episodeId),
      clipId: normalizeText(storyClipFrame.clipId),
      kind: "clip-frame-media",
      canvasScope: "project",
      clipFrameId: normalizeText(storyClipFrame.id),
      clipFrameEpisodeId: normalizeText(storyClipFrame.episodeId),
      clipFrameClipId: normalizeText(storyClipFrame.clipId)
    }
  };
  if (storyClipFrameMediaType === STORY_CLIP_MEDIA_TYPE_VIDEO) {
    return {
      ..._0x2d0dd8,
      type: "source-video",
      videoUrl: resolveStoryClipFrameMediaUrl(storyClipFrame),
      thumbUrl: resolveStoryClipFrameImageUrl(storyClipFrame),
      posterUrl: firstText(storyClipFrame.posterUrl, storyClipFrame.thumbUrl),
      posterLocalPath: normalizeText(storyClipFrame.posterLocalPath),
      videoDuration: Number(storyClipFrame.videoDuration) || 0,
      videoFps: Number(storyClipFrame.videoFps) || 0
    };
  }
  return {
    ..._0x2d0dd8,
    type: "source-image",
    imageUrl: resolveStoryClipFrameImageUrl(storyClipFrame),
    needsAutoResize: true
  };
}
export function createStoryClipFrameCanvasAdapter({
  canvasTabManager: _0x24738a,
  createNodeAtCursor: _0x13e793,
  getGraphState: _0x54fed2,
  updateNodeData: _0x1656ce,
  deleteNodes: _0x43eeb2 = null,
  getNodeSize = () => ({
    width: 512,
    height: 288
  }),
  commit = () => {}
} = {}) {
  if (typeof _0x24738a?.getActiveCanvasId !== "function" || typeof _0x13e793 !== "function" || typeof _0x54fed2 !== "function" || typeof _0x1656ce !== "function") {
    throw new Error("story clip frame canvas adapter dependencies are incomplete");
  }
  const _0x14f48f = _0x496f50 => asObject(_0x54fed2()?.nodes)[normalizeText(_0x496f50)] || null;
  return {
    canvasExists(_0x2a10e5) {
      const text = normalizeText(_0x2a10e5);
      if (!text) {
        return false;
      }
      const _0x5c1776 = _0x24738a.getMultiDataSnapshot?.({
        captureVisualSnapshot: false
      }) || {};
      if (Array.isArray(_0x5c1776.canvases)) {
        return _0x5c1776.canvases.some(_0x3429b5 => normalizeText(_0x3429b5?.id) === text);
      } else {
        return normalizeText(_0x24738a.getActiveCanvasId()) === text;
      }
    },
    async switchCanvas(_0x34d3fe) {
      const text = normalizeText(_0x34d3fe);
      if (normalizeText(_0x24738a.getActiveCanvasId()) === text) {
        return true;
      }
      if (!text || typeof _0x24738a.switchTo !== "function") {
        return false;
      }
      return (await _0x24738a.switchTo(text)) !== false;
    },
    nodeExists(_0x495141) {
      return Boolean(_0x14f48f(_0x495141));
    },
    async createMediaNode(_0x33ae74, {
      sequenceKey: _0x4dbfeb
    } = {}) {
      const _0x15fd53 = asObject(getNodeSize(_0x33ae74.type, _0x33ae74));
      const _0x4f1bcc = _0x13e793(_0x33ae74.type, Number(_0x15fd53.width) || 512, Number(_0x15fd53.height) || 288, _0x33ae74.name, {
        placement: "viewport-center-sequence",
        sequenceKey: _0x4dbfeb
      });
      if (!_0x4f1bcc?.id) {
        throw new Error("创建片段帧画布节点失败");
      }
      _0x1656ce(_0x4f1bcc.id, withoutNodeType(_0x33ae74));
      commit();
      return _0x14f48f(_0x4f1bcc.id) || {
        ..._0x4f1bcc,
        ...withoutNodeType(_0x33ae74)
      };
    },
    async updateMediaNode(_0x33e89b, _0x39901f) {
      const text = normalizeText(_0x33e89b);
      if (!text) {
        return null;
      }
      _0x1656ce(text, withoutNodeType(_0x39901f));
      commit();
      return _0x14f48f(text) || {
        id: text,
        ..._0x39901f
      };
    },
    deleteNodes(_0x2a9146 = []) {
      if (typeof _0x43eeb2 !== "function") {
        return false;
      }
      const _0x5daf0d = (Array.isArray(_0x2a9146) ? _0x2a9146 : []).map(normalizeText).filter(_0xcded14 => _0xcded14 && _0x14f48f(_0xcded14));
      if (!_0x5daf0d.length) {
        return false;
      }
      _0x43eeb2(_0x5daf0d);
      commit();
      return true;
    }
  };
}
export async function deleteStoryCanvasMediaNodes({
  canvasId = "",
  nodeIds = [],
  adapter: _0x2685bc
} = {}) {
  const _0xafe791 = ["canvasExists", "switchCanvas", "deleteNodes"];
  if (_0xafe791.some(_0x3be2d1 => typeof _0x2685bc?.[_0x3be2d1] !== "function")) {
    throw new Error("deleteStoryCanvasMediaNodes requires a complete canvas adapter");
  }
  const text = normalizeText(canvasId);
  const _0x2abb3e = (Array.isArray(nodeIds) ? nodeIds : []).map(normalizeText).filter(Boolean);
  if (!text || !_0x2abb3e.length || !(await _0x2685bc.canvasExists(text))) {
    return false;
  }
  if ((await _0x2685bc.switchCanvas(text)) === false) {
    throw new Error("无法切换到关联画布：" + text);
  }
  return _0x2685bc.deleteNodes(_0x2abb3e, {
    canvasId: text
  }) !== false;
}
export async function syncStoryClipFrameToCanvas({
  project = {},
  frame = {},
  adapter: _0x4529cc
} = {}) {
  const _0x1e327e = ["canvasExists", "switchCanvas", "nodeExists", "createMediaNode", "updateMediaNode"];
  if (_0x1e327e.some(_0x137cd5 => typeof _0x4529cc?.[_0x137cd5] !== "function")) {
    throw new Error("syncStoryClipFrameToCanvas requires a complete canvas adapter");
  }
  const text = normalizeText(project.canvasBinding?.canvasId);
  if (!text || !(await _0x4529cc.canvasExists(text))) {
    return {
      synced: false,
      reason: "canvas-unavailable"
    };
  }
  if ((await _0x4529cc.switchCanvas(text)) === false) {
    throw new Error("无法切换到已绑定的项目画布：" + text);
  }
  const storyClipFrameCanvasNodeData = buildStoryClipFrameCanvasNodeData({
    project: project,
    frame: frame
  });
  const _0x3b04b3 = normalizeText(frame.canvasId) === text ? normalizeText(frame.canvasNodeId) : "";
  const _0x88d882 = Boolean(_0x3b04b3 && (await _0x4529cc.nodeExists(_0x3b04b3, text)));
  const _0x46d1ee = _0x88d882 ? await _0x4529cc.updateMediaNode(_0x3b04b3, storyClipFrameCanvasNodeData, {
    canvasId: text
  }) : await _0x4529cc.createMediaNode(storyClipFrameCanvasNodeData, {
    canvasId: text,
    sequenceKey: "story-project:" + (normalizeText(project.id) || text) + ":clip-frames"
  });
  const text2 = normalizeText(_0x46d1ee?.id || (_0x88d882 ? _0x3b04b3 : ""));
  if (!text2) {
    throw new Error("同步片段帧到项目画布失败");
  }
  return {
    synced: true,
    created: !_0x88d882,
    canvasId: text,
    nodeId: text2,
    node: _0x46d1ee,
    frame: normalizeStoryClipFrame({
      ...frame,
      canvasId: text,
      canvasNodeId: text2
    })
  };
}
