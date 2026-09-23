import { normalizeImageGenerationResult } from "../../components/aigenImage/imageGenerationResultRenderer.js";
import { normalizeAudioGenerationResult } from "../../components/audio-node/audioGenerationResultRenderer.js";
import { normalizeVideoGenerationResult } from "../../components/video-node/videoGenerationResultRenderer.js";
import { createDefaultStoryboardScriptState } from "../../core/storyboardScriptFactory.js";
import { buildCanvasLocalImageFields } from "../../services/canvasMediaLocalService.js";
import { getAutoMediaSizeByShortSide } from "../../services/fileService.js";
import { resolveOutputMediaSize } from "../../services/mediaRatioService.js";
import { localPathToUrl, normalizeLocalPath } from "../../utils/localMediaPath.js";
import { calculateGroupNodeBounds } from "../groupNodeLayout.js";
import { buildStoryClipCanvasBindingKey, buildStoryLinkedCanvasName } from "./storyCanvasBinding.js";
import { buildStoryClipCanvasNodeData } from "./storyEpisodeCanvas.js";
import { normalizeStoryClipInputs } from "./storyClipInputSlots.js";
import { resolveStoryClipPromptAssetRefs } from "./storyClipMentions.js";
const NODE_GAP = 72;
const ASSET_COLUMNS = 5;
const ASSET_CATEGORY_GAP = 180;
const ASSET_CATEGORY_NOTE_HEIGHT = 180;
const ASSET_CATEGORY_MIN_WIDTH = 720;
const STAGE_GAP = 320;
const STAGE_GROUP_COLORS = Object.freeze({
  project: "var(--indigo)",
  assets: "var(--green)",
  episode: Object.freeze(["var(--gold)", "var(--purple)", "var(--cyan)"])
});
export const STORY_PROJECT_CANVAS_LAYOUT_VERSION = 4;
export const STORY_PROJECT_CANVAS_NODE_SIZES = Object.freeze({
  "comment-note": Object.freeze({
    width: 1400,
    height: 288
  }),
  group: Object.freeze({
    width: 512,
    height: 368
  }),
  "source-text": Object.freeze({
    width: 720,
    height: 480
  }),
  "source-image": Object.freeze({
    width: 512,
    height: 288
  }),
  "source-video": Object.freeze({
    width: 512,
    height: 288
  }),
  "source-audio": Object.freeze({
    width: 420,
    height: 180
  }),
  "ai-image": Object.freeze({
    width: 288,
    height: 288
  }),
  "storyboard-script": Object.freeze({
    width: 1024,
    height: 576
  }),
  "ai-video": Object.freeze({
    width: 512,
    height: 288
  })
});
function asObject(_0x22f158) {
  if (_0x22f158 && typeof _0x22f158 === "object" && !Array.isArray(_0x22f158)) {
    return _0x22f158;
  } else {
    return {};
  }
}
function normalizeText(_0x180eb1) {
  return String(_0x180eb1 || "").trim();
}
function normalizeIndex(_0x4a727f, _0x1ec13c) {
  const _0x2ca793 = Number(_0x4a727f);
  if (!Number.isFinite(_0x2ca793) || _0x1ec13c <= 0) {
    return 0;
  }
  return Math.max(0, Math.min(_0x1ec13c - 1, Math.trunc(_0x2ca793)));
}
function normalizeList(_0x23bb1f) {
  if (Array.isArray(_0x23bb1f)) {
    return _0x23bb1f.filter(Boolean);
  } else {
    return [];
  }
}
export const storyWorkspaceCanvasMaterializationBindingPolicy = Object.freeze({
  getProjectId(_0x1a6ea2) {
    return normalizeText(_0x1a6ea2?.storyWorkspaceBinding?.projectId);
  },
  findProjectAnchor({
    nodes = [],
    projectId: _0x35d571
  } = {}) {
    const text = normalizeText(_0x35d571);
    if (!text) {
      return null;
    }
    const _0x2cb217 = (Array.isArray(nodes) ? nodes : []).filter(_0x54cea5 => normalizeText(_0x54cea5?.storyWorkspaceBinding?.projectId) === text);
    return _0x2cb217.find(_0x25a20c => _0x25a20c?.storyWorkspaceBinding?.kind === "stage-group" && _0x25a20c?.storyWorkspaceBinding?.stage === "project") || _0x2cb217.find(_0x161623 => _0x161623?.storyWorkspaceBinding?.kind === "stage-group") || _0x2cb217.find(_0x1853b9 => _0x1853b9?.storyWorkspaceBinding?.kind === "project-overview") || null;
  }
});
function pushLabeledLine(_0x19d832, _0x2de124, _0x22ace7) {
  const text = normalizeText(_0x22ace7);
  if (text) {
    _0x19d832.push(_0x2de124 + "：" + text);
  }
}
function getEpisodeLabel(_0x2e744f = {}) {
  const _0x92ec05 = Math.max(0, Math.trunc(Number(_0x2e744f.number) || 0));
  return [_0x92ec05 > 0 ? "第 " + _0x92ec05 + " 集" : "分集", normalizeText(_0x2e744f.title)].filter(Boolean).join(" · ");
}
function getStableKeyPart(_0x42478a, _0x2e8173) {
  return normalizeText(_0x42478a) || _0x2e8173;
}
function getAssetKindLabel(_0x3159f0) {
  if (_0x3159f0 === "scene") {
    return "场景";
  }
  if (_0x3159f0 === "prop") {
    return "道具";
  }
  return "角色";
}
function getPositiveMediaDimension(..._0x340168) {
  for (const _0x1d5e4e of _0x340168) {
    const _0xc774b4 = Number(_0x1d5e4e);
    if (Number.isFinite(_0xc774b4) && _0xc774b4 > 0) {
      return _0xc774b4;
    }
  }
  return 0;
}
function resolveStoryAssetCanvasGeometry({
  asset = {},
  appearance = {},
  activeImage = {}
} = {}) {
  const _0x391311 = STORY_PROJECT_CANVAS_NODE_SIZES["ai-image"];
  const _0x161db6 = asObject(appearance.generatedImage);
  const _0x454b2f = asObject(asset.generatedImage);
  const positiveMediaDimension = getPositiveMediaDimension(appearance.imageWidth, appearance.naturalWidth, appearance.originalWidth, appearance.width, activeImage.imageWidth, activeImage.naturalWidth, activeImage.originalWidth, activeImage.width, _0x161db6.imageWidth, _0x161db6.naturalWidth, _0x161db6.originalWidth, _0x161db6.width, asset.imageWidth, asset.naturalWidth, asset.originalWidth, asset.width, _0x454b2f.imageWidth, _0x454b2f.naturalWidth, _0x454b2f.originalWidth, _0x454b2f.width);
  const positiveMediaDimension2 = getPositiveMediaDimension(appearance.imageHeight, appearance.naturalHeight, appearance.originalHeight, appearance.height, activeImage.imageHeight, activeImage.naturalHeight, activeImage.originalHeight, activeImage.height, _0x161db6.imageHeight, _0x161db6.naturalHeight, _0x161db6.originalHeight, _0x161db6.height, asset.imageHeight, asset.naturalHeight, asset.originalHeight, asset.height, _0x454b2f.imageHeight, _0x454b2f.naturalHeight, _0x454b2f.originalHeight, _0x454b2f.height);
  if (!(positiveMediaDimension > 0) || !(positiveMediaDimension2 > 0)) {
    return {
      width: _0x391311.width,
      height: _0x391311.height,
      imageWidth: 0,
      imageHeight: 0
    };
  }
  return {
    ...getAutoMediaSizeByShortSide(positiveMediaDimension, positiveMediaDimension2),
    imageWidth: positiveMediaDimension,
    imageHeight: positiveMediaDimension2
  };
}
async function resolveStoryAssetImageRecordSize(_0x4a2875 = {}) {
  const storyAssetCanvasGeometry = resolveStoryAssetCanvasGeometry({
    asset: _0x4a2875,
    appearance: _0x4a2875,
    activeImage: asObject(_0x4a2875.generatedImage)
  });
  if (storyAssetCanvasGeometry.imageWidth > 0 && storyAssetCanvasGeometry.imageHeight > 0) {
    return _0x4a2875;
  }
  const _0x31bee4 = asObject(_0x4a2875.generatedImage);
  const outputMediaSize = await resolveOutputMediaSize({
    localPath: normalizeText(_0x31bee4.localPath || _0x31bee4.originalLocalPath || _0x4a2875.localPath),
    imageUrl: normalizeText(_0x4a2875.imageUrl || _0x31bee4.imageUrl || _0x31bee4.url),
    sourceUrl: normalizeText(_0x31bee4.sourceUrl),
    thumbUrl: normalizeText(_0x31bee4.thumbUrl)
  });
  if (outputMediaSize) {
    return {
      ..._0x4a2875,
      imageWidth: outputMediaSize.width,
      imageHeight: outputMediaSize.height
    };
  } else {
    return _0x4a2875;
  }
}
async function resolveStoryProjectAssetImageSizes(_0x21fe97 = []) {
  return Promise.all(normalizeList(_0x21fe97).map(async _0x1622c7 => {
    const list = normalizeList(_0x1622c7.appearances);
    if (!list.length) {
      return resolveStoryAssetImageRecordSize(_0x1622c7);
    }
    return {
      ..._0x1622c7,
      appearances: await Promise.all(list.map(_0x4465e1 => resolveStoryAssetImageRecordSize(_0x4465e1)))
    };
  }));
}
function createPlanEntry(_0x56accd, _0x16068c, _0x173efa, node = {}) {
  const text = normalizeText(_0x16068c?.type);
  const _0x4515a0 = STORY_PROJECT_CANVAS_NODE_SIZES[text];
  if (!text || !_0x4515a0) {
    throw new Error("不支持的项目画布节点类型：" + (text || "unknown"));
  }
  const _0xeaf807 = Math.max(1, Number(node.width) || _0x4515a0.width);
  const _0x5e43eb = Math.max(1, Number(node.height) || _0x4515a0.height);
  const _0x8ef7a1 = normalizeList(node.inputConnections).map(_0x8304b2 => {
    if (typeof _0x8304b2 === "string") {
      return {
        key: normalizeText(_0x8304b2),
        preferredRefSlot: ""
      };
    }
    return {
      key: normalizeText(_0x8304b2?.key),
      preferredRefSlot: normalizeText(_0x8304b2?.preferredRefSlot)
    };
  }).filter(_0x384c8c => _0x384c8c.key);
  return {
    key: _0x56accd,
    type: text,
    data: _0x16068c,
    width: _0xeaf807,
    height: _0x5e43eb,
    position: {
      x: Number(_0x173efa?.x) || 0,
      y: Number(_0x173efa?.y) || 0
    },
    ...(normalizeText(node.parentKey) ? {
      parentKey: normalizeText(node.parentKey)
    } : {}),
    ...(normalizeList(node.inputKeys).length ? {
      inputKeys: normalizeList(node.inputKeys).map(normalizeText).filter(Boolean)
    } : {}),
    ...(_0x8ef7a1.length ? {
      inputConnections: _0x8ef7a1
    } : {})
  };
}
export function buildStoryProjectCanvasName(_0x11f23a = {}, _0x57095b = {}) {
  return buildStoryLinkedCanvasName(_0x11f23a, _0x57095b);
}
export function buildStoryProjectOverviewNodeData({
  project = {}
} = {}) {
  const _0x310a9b = [];
  pushLabeledLine(_0x310a9b, "项目名称", buildStoryProjectCanvasName(project));
  pushLabeledLine(_0x310a9b, "类型", project.storyType);
  pushLabeledLine(_0x310a9b, "目标受众", project.targetAudience);
  pushLabeledLine(_0x310a9b, "一句话故事", project.logline);
  pushLabeledLine(_0x310a9b, "故事摘要", project.summary);
  pushLabeledLine(_0x310a9b, "故事背景", project.background);
  pushLabeledLine(_0x310a9b, "世界设定", project.setting);
  pushLabeledLine(_0x310a9b, "核心钩子", project.coreHook);
  return {
    type: "source-text",
    name: buildStoryProjectCanvasName(project) + " · 项目设定",
    content: _0x310a9b.join("\n\n"),
    storyWorkspaceBinding: {
      projectId: normalizeText(project.id),
      kind: "project-overview"
    }
  };
}
export function buildStoryProjectCopyNodeData({
  project = {}
} = {}) {
  const _0x520a9f = [];
  const text = normalizeText(project.originalCreative || project.sourceDocument?.text);
  if (text) {
    _0x520a9f.push("原始创意\n" + text);
  }
  const text2 = normalizeText(project.plotScript);
  if (text2 && text2 !== text) {
    _0x520a9f.push("完整文案\n" + text2);
  }
  const text3 = normalizeText(project.narrationScript);
  if (text3 && text3 !== text2 && text3 !== text) {
    _0x520a9f.push("旁白文案\n" + text3);
  }
  return {
    type: "source-text",
    name: buildStoryProjectCanvasName(project) + " · 完整文案",
    content: _0x520a9f.join("\n\n---\n\n"),
    storyWorkspaceBinding: {
      projectId: normalizeText(project.id),
      kind: "project-copy"
    }
  };
}
export function buildStoryAssetCanvasNodeData({
  project = {},
  asset = {},
  appearance = {},
  modelId = "",
  provider = "",
  generationParams = {}
} = {}) {
  const _0x34e3cc = asObject(appearance.generatedImage);
  const text = normalizeText(appearance.imageUrl || _0x34e3cc.imageUrl || _0x34e3cc.url || _0x34e3cc.sourceUrl || asset.imageUrl);
  const _0x8750c8 = Array.isArray(appearance.generatedImages) && appearance.generatedImages.length ? appearance.generatedImages : Object.keys(_0x34e3cc).length > 0 ? [{
    ..._0x34e3cc,
    imageUrl: text || _0x34e3cc.imageUrl
  }] : text ? [{
    url: text,
    imageUrl: text,
    sourceUrl: text,
    thumbUrl: text
  }] : [];
  const items = normalizeImageGenerationResult({
    images: _0x8750c8
  }).items;
  const index = normalizeIndex(appearance.activeIndex, items.length);
  const _0x579db7 = items[index] || {};
  const storyAssetCanvasGeometry = resolveStoryAssetCanvasGeometry({
    asset: asset,
    appearance: appearance,
    activeImage: _0x579db7
  });
  const text2 = normalizeText(appearance.name);
  const _0x35fbdd = !text2 || text2 === "基础形象";
  return {
    type: "ai-image",
    name: [getAssetKindLabel(asset.kind), normalizeText(asset.name), _0x35fbdd ? "" : text2].filter(Boolean).join(" · "),
    prompt: normalizeText(appearance.prompt || asset.prompt || appearance.description || asset.description),
    model: normalizeText(appearance.modelId || appearance.generation?.modelId || modelId),
    provider: normalizeText(appearance.provider || appearance.generation?.provider || provider),
    generationParams: {
      ...asObject(generationParams),
      ...asObject(appearance.generationParams)
    },
    images: items,
    mainImageIndex: index,
    isImagesExpanded: false,
    imageUrl: normalizeText(_0x579db7.imageUrl || _0x579db7.url || text),
    sourceUrl: normalizeText(_0x579db7.sourceUrl),
    thumbUrl: normalizeText(_0x579db7.thumbUrl),
    localPath: normalizeText(_0x579db7.localPath),
    originalLocalPath: normalizeText(_0x579db7.originalLocalPath),
    displayLocalPath: normalizeText(_0x579db7.displayLocalPath),
    thumbLocalPath: normalizeText(_0x579db7.thumbLocalPath),
    sourceId: normalizeText(_0x579db7.sourceId),
    thumbId: normalizeText(_0x579db7.thumbId),
    width: storyAssetCanvasGeometry.width,
    height: storyAssetCanvasGeometry.height,
    ...(storyAssetCanvasGeometry.imageWidth > 0 && storyAssetCanvasGeometry.imageHeight > 0 ? {
      imageWidth: storyAssetCanvasGeometry.imageWidth,
      imageHeight: storyAssetCanvasGeometry.imageHeight
    } : {}),
    storyWorkspaceBinding: {
      projectId: normalizeText(project.id),
      kind: "asset-image",
      assetId: normalizeText(asset.id),
      appearanceId: normalizeText(appearance.id),
      assetKind: normalizeText(asset.kind) || "character"
    }
  };
}
export function buildStoryEpisodeCopyNodeData({
  project = {},
  episode = {}
} = {}) {
  const _0x37444e = [];
  pushLabeledLine(_0x37444e, "分集", getEpisodeLabel(episode));
  pushLabeledLine(_0x37444e, "本集梗概", episode.synopsis);
  pushLabeledLine(_0x37444e, "本集钩子", episode.hook || episode.coreHook);
  const text = normalizeText(typeof episode.script === "string" ? episode.script : episode.script?.fullText);
  if (text) {
    _0x37444e.push("完整剧本\n" + text);
  }
  return {
    type: "source-text",
    name: getEpisodeLabel(episode) + " · 分集文案",
    content: _0x37444e.join("\n\n"),
    storyWorkspaceBinding: {
      projectId: normalizeText(project.id),
      episodeId: normalizeText(episode.id),
      kind: "episode-copy"
    }
  };
}
function buildAssetLookup(_0x146f6d = []) {
  const map = new Map();
  normalizeList(_0x146f6d).forEach(_0x2be1e3 => {
    [_0x2be1e3.id, _0x2be1e3.planningRef].map(normalizeText).filter(Boolean).forEach(_0x3b0c3d => {
      map.set(_0x3b0c3d, _0x2be1e3);
    });
  });
  return map;
}
function describeShotAssets(_0x478ec0, _0x2b9783) {
  const _0x44e13b = {
    character: [],
    scene: [],
    prop: [],
    all: []
  };
  normalizeList(_0x478ec0).forEach(_0x4975e5 => {
    const text = normalizeText(_0x4975e5?.assetRef);
    const _0x4a4432 = _0x2b9783.get(text);
    if (!_0x4a4432) {
      return;
    }
    const text3 = normalizeText(_0x4a4432.name) || text;
    const text2 = normalizeText(_0x4975e5?.appearanceRef);
    const _0x2fd853 = normalizeList(_0x4a4432.appearances).find(_0x303b50 => normalizeText(_0x303b50?.id) === text2 || normalizeText(_0x303b50?.planningRef) === text2);
    const _0x8bded9 = _0x2fd853 && normalizeText(_0x2fd853.name) !== "基础形象" ? text3 + " · " + normalizeText(_0x2fd853.name) : text3;
    const _0x16fc71 = ["character", "scene", "prop"].includes(_0x4a4432.kind) ? _0x4a4432.kind : "character";
    if (!_0x44e13b[_0x16fc71].includes(_0x8bded9)) {
      _0x44e13b[_0x16fc71].push(_0x8bded9);
    }
    if (!_0x44e13b.all.includes(_0x8bded9)) {
      _0x44e13b.all.push(_0x8bded9);
    }
  });
  return _0x44e13b;
}
export function buildStoryEpisodeStoryboardNodeData({
  project = {},
  episode = {},
  assets = []
} = {}) {
  const assetLookup = buildAssetLookup(assets);
  const _0x77affe = [];
  normalizeList(episode.clips).forEach((payload, _0x2a36f0) => {
    normalizeList(payload.shots).forEach((_0x589f23, _0x4a6ca7) => {
      const _0x163126 = describeShotAssets(_0x589f23.assetUsages, assetLookup);
      const _0x3698f8 = Number(_0x589f23.durationSec || _0x589f23.durationSeconds);
      _0x77affe.push({
        镜号: Math.max(1, Math.trunc(Number(payload.number) || _0x2a36f0 + 1)) + "-" + (_0x4a6ca7 + 1),
        时长: normalizeText(_0x589f23.time) || (Number.isFinite(_0x3698f8) && _0x3698f8 > 0 ? _0x3698f8 + "s" : ""),
        场景: _0x163126.scene.join("、"),
        画面描述: normalizeText(_0x589f23.visual),
        角色: _0x163126.character.join("、"),
        角色描述: _0x163126.character.join("、"),
        角色动作: normalizeText(_0x589f23.action),
        情绪: normalizeText(_0x589f23.emotion || payload.creativeIntent),
        参考: _0x163126.all.join("、"),
        图片提示词: normalizeText(_0x589f23.imagePrompt),
        视频提示词: normalizeText(_0x589f23.videoPrompt || payload.prompt),
        对白: [normalizeText(_0x589f23.dialogue), normalizeText(_0x589f23.voiceover)].filter(Boolean).join("\n"),
        音效: normalizeText(_0x589f23.audio)
      });
    });
  });
  const _0x9c789a = getEpisodeLabel(episode) + " · 分镜表";
  return {
    type: "storyboard-script",
    name: _0x9c789a,
    storyboardScript: createDefaultStoryboardScriptState({
      title: _0x9c789a,
      mediaMode: "video",
      rows: _0x77affe
    }),
    storyWorkspaceBinding: {
      projectId: normalizeText(project.id),
      episodeId: normalizeText(episode.id),
      kind: "episode-storyboard"
    }
  };
}
function buildStoryStageAnnotationNodeData({
  project = {},
  episode = null,
  stage = "",
  title = "",
  content = ""
} = {}) {
  return {
    type: "comment-note",
    name: normalizeText(title),
    content: normalizeText(content),
    style: {
      fontSize: 40,
      textColor: "white",
      backgroundColor: "transparent"
    },
    storyWorkspaceBinding: {
      projectId: normalizeText(project.id),
      episodeId: normalizeText(episode?.id),
      kind: "stage-annotation",
      stage: normalizeText(stage),
      canvasScope: "project"
    }
  };
}
function normalizeStoryAssetKind(_0x3cb158) {
  const text = normalizeText(_0x3cb158);
  if (["character", "scene", "prop"].includes(text)) {
    return text;
  } else {
    return "character";
  }
}
function buildStoryClipInputMediaLocation(_0x37ab12 = {}) {
  const text = normalizeText(_0x37ab12?.url || _0x37ab12?.localUrl || _0x37ab12?.imageUrl || _0x37ab12?.videoUrl || _0x37ab12?.audioUrl || _0x37ab12?.localPath);
  const localPath = normalizeLocalPath(text);
  return {
    localPath: localPath,
    url: localPathToUrl(localPath) || text
  };
}
function buildStoryClipInputCanvasNodeData({
  project = {},
  episode = {},
  clip = {},
  input = {},
  kind = "image",
  inputIndex = 0
} = {}) {
  const storyClipInputMediaLocation = buildStoryClipInputMediaLocation(input);
  if (!storyClipInputMediaLocation.url) {
    return null;
  }
  const episodeLabel = getEpisodeLabel(episode);
  const _0x16289d = Math.max(1, Math.trunc(Number(clip.number) || 1));
  const _0x1c3faa = {
    image: "图片入参",
    video: "视频入参",
    audio: "音频入参"
  }[kind] || "媒体入参";
  const text = normalizeText(input.name) || episodeLabel + " · 片段 " + _0x16289d + " · " + _0x1c3faa + " " + (inputIndex + 1);
  const _0x2a6d92 = {
    projectId: normalizeText(project.id),
    episodeId: normalizeText(episode.id),
    clipId: normalizeText(clip.id),
    kind: "clip-input",
    inputKind: kind,
    slotId: normalizeText(input.slotId),
    canvasScope: "project"
  };
  if (kind === "video") {
    const _0x4cc913 = normalizeVideoGenerationResult({
      videos: [{
        localPath: storyClipInputMediaLocation.localPath,
        videoUrl: storyClipInputMediaLocation.url
      }]
    }).items[0];
    return {
      type: "source-video",
      name: text,
      videos: _0x4cc913 ? [_0x4cc913] : [],
      mainVideoIndex: 0,
      videoUrl: normalizeText(_0x4cc913?.videoUrl || storyClipInputMediaLocation.url),
      localPath: normalizeText(_0x4cc913?.localPath || storyClipInputMediaLocation.localPath),
      storyWorkspaceBinding: _0x2a6d92
    };
  }
  if (kind === "audio") {
    const _0x30806c = normalizeAudioGenerationResult({
      audios: [{
        localPath: storyClipInputMediaLocation.localPath,
        audioUrl: storyClipInputMediaLocation.url
      }]
    }).items[0];
    return {
      type: "source-audio",
      name: text,
      fileName: text,
      audios: _0x30806c ? [_0x30806c] : [],
      mainAudioIndex: 0,
      audioUrl: normalizeText(_0x30806c?.audioUrl || storyClipInputMediaLocation.url),
      localPath: normalizeText(_0x30806c?.localPath || storyClipInputMediaLocation.localPath),
      storyWorkspaceBinding: _0x2a6d92
    };
  }
  const _0x2027b2 = normalizeImageGenerationResult({
    images: [{
      localPath: storyClipInputMediaLocation.localPath,
      imageUrl: storyClipInputMediaLocation.url,
      sourceUrl: storyClipInputMediaLocation.url,
      ...buildCanvasLocalImageFields(input)
    }]
  }).items[0];
  return {
    type: "source-image",
    name: text,
    images: _0x2027b2 ? [_0x2027b2] : [],
    mainImageIndex: 0,
    imageUrl: normalizeText(_0x2027b2?.imageUrl || storyClipInputMediaLocation.url),
    sourceUrl: normalizeText(_0x2027b2?.sourceUrl || storyClipInputMediaLocation.url),
    localPath: normalizeText(_0x2027b2?.localPath || storyClipInputMediaLocation.localPath),
    ...buildCanvasLocalImageFields(_0x2027b2 || {}),
    storyWorkspaceBinding: _0x2a6d92
  };
}
function findStoryAssetCanvasRecord(_0x5954ba = [], _0x1bcf9d = {}) {
  const text = normalizeText(_0x1bcf9d.storyAssetId || _0x1bcf9d.sourceStoryAssetId || _0x1bcf9d.assetRef || _0x1bcf9d.assetId);
  const text2 = normalizeText(_0x1bcf9d.appearanceId || _0x1bcf9d.appearanceRef || _0x1bcf9d.storyAppearanceId);
  const url = buildStoryClipInputMediaLocation(_0x1bcf9d).url;
  const _0x44b95f = normalizeList(_0x5954ba).filter(_0xb351f9 => !text || normalizeList(_0xb351f9.assetRefs).includes(text));
  const _0x501f56 = _0x44b95f.find(_0x2e0f71 => text2 && normalizeList(_0x2e0f71.appearanceRefs).includes(text2));
  if (_0x501f56) {
    return _0x501f56;
  }
  if (url) {
    const _0x4f4b27 = normalizeList(_0x5954ba).find(_0x14dcb2 => normalizeList(_0x14dcb2.imageRefs).includes(url));
    if (_0x4f4b27) {
      return _0x4f4b27;
    }
  }
  if (text) {
    return _0x44b95f[0] || null;
  } else {
    return null;
  }
}
function buildStoryClipCanvasInputPlan({
  project = {},
  episode = {},
  clip = {},
  assets = [],
  assetRecords = [],
  clipKey = ""
} = {}) {
  const map = new Map();
  const _0x2c7d78 = (_0x565a2b, _0x3faeb5 = "") => {
    const text = normalizeText(_0x565a2b);
    if (!text) {
      return;
    }
    const text2 = normalizeText(_0x3faeb5);
    const _0x2470c3 = map.get(text);
    if (!_0x2470c3 || !_0x2470c3.preferredRefSlot && text2) {
      map.set(text, {
        key: text,
        preferredRefSlot: text2
      });
    }
  };
  const _0x4465a5 = (_0x3ba568, _0x446927 = "") => {
    const storyAssetCanvasRecord = findStoryAssetCanvasRecord(assetRecords, _0x3ba568);
    if (storyAssetCanvasRecord?.key) {
      _0x2c7d78(storyAssetCanvasRecord.key, _0x446927);
    }
    return storyAssetCanvasRecord;
  };
  [...normalizeList(clip.assetUsages), ...normalizeList(clip.shots).flatMap(_0x5e7ac0 => normalizeList(_0x5e7ac0?.assetUsages))].forEach(_0x148785 => _0x4465a5(_0x148785));
  normalizeList(clip.assetIds).forEach(_0x5d17cb => {
    _0x4465a5({
      assetId: _0x5d17cb
    });
  });
  resolveStoryClipPromptAssetRefs(clip.prompt, {
    assets: assets,
    episode: episode
  }).forEach(_0x5e3a1a => _0x4465a5(_0x5e3a1a));
  const _0x1dd4fc = [];
  const storyClipInputs = normalizeStoryClipInputs(clip.inputs);
  ["image", "video", "audio"].forEach(_0x522075 => {
    normalizeList(storyClipInputs[_0x522075]).forEach((_0x25ca5e, _0x5dd1e4) => {
      const text = normalizeText(_0x25ca5e.slotId);
      const _0x404a3e = _0x4465a5(_0x25ca5e, text);
      if (_0x404a3e) {
        return;
      }
      const storyClipInputCanvasNodeData = buildStoryClipInputCanvasNodeData({
        project: project,
        episode: episode,
        clip: clip,
        input: _0x25ca5e,
        kind: _0x522075,
        inputIndex: _0x5dd1e4
      });
      if (!storyClipInputCanvasNodeData) {
        return;
      }
      const _0x5abc0d = encodeURIComponent(text || _0x522075 + "-" + (_0x5dd1e4 + 1));
      const _0x39e730 = clipKey + ":input:" + _0x522075 + ":" + _0x5abc0d;
      _0x1dd4fc.push({
        key: _0x39e730,
        data: storyClipInputCanvasNodeData,
        width: STORY_PROJECT_CANVAS_NODE_SIZES[storyClipInputCanvasNodeData.type].width,
        height: STORY_PROJECT_CANVAS_NODE_SIZES[storyClipInputCanvasNodeData.type].height
      });
      _0x2c7d78(_0x39e730, text);
    });
  });
  return {
    inputEntries: _0x1dd4fc,
    inputConnections: [...map.values()]
  };
}
function getPlanBounds(_0x136ba0 = []) {
  const list = normalizeList(_0x136ba0);
  if (!list.length) {
    return {
      left: 0,
      top: 0,
      right: 0,
      bottom: 0,
      width: 0,
      height: 0
    };
  }
  const _0x4bdf09 = Math.min(...list.map(_0x30486c => _0x30486c.position.x));
  const _0x3725ba = Math.min(...list.map(_0x5740de => _0x5740de.position.y));
  const _0x5df669 = Math.max(...list.map(node => node.position.x + node.width));
  const _0x5b7e07 = Math.max(...list.map(node => node.position.y + node.height));
  return {
    left: _0x4bdf09,
    top: _0x3725ba,
    right: _0x5df669,
    bottom: _0x5b7e07,
    width: _0x5df669 - _0x4bdf09,
    height: _0x5b7e07 - _0x3725ba
  };
}
function wrapStoryStageEntriesInGroup({
  entries = [],
  project = {},
  episode = null,
  key = "",
  stage = "",
  name = "",
  color = "var(--indigo)"
} = {}) {
  const _0x1892ff = normalizeList(entries).filter(_0x2f33ce => _0x2f33ce.type !== "group");
  if (!_0x1892ff.length) {
    return [];
  }
  const groupNodeBounds = calculateGroupNodeBounds(_0x1892ff.map(node => ({
    x: node.position.x,
    y: node.position.y,
    width: node.width,
    height: node.height
  })));
  const text = normalizeText(key);
  const planEntry = createPlanEntry(text, {
    type: "group",
    name: normalizeText(name),
    color: color,
    width: groupNodeBounds.width,
    height: groupNodeBounds.height,
    storyWorkspaceBinding: {
      projectId: normalizeText(project.id),
      episodeId: normalizeText(episode?.id),
      kind: "stage-group",
      stage: normalizeText(stage),
      canvasScope: "project"
    }
  }, {
    x: groupNodeBounds.x,
    y: groupNodeBounds.y
  }, {
    width: groupNodeBounds.width,
    height: groupNodeBounds.height
  });
  return [planEntry, ..._0x1892ff.map(_0x104ada => ({
    ..._0x104ada,
    parentKey: text
  }))];
}
function appendHorizontalStoryStage(_0x2c30e8, _0x3bb224, _0x2643b0) {
  const planBounds = getPlanBounds(_0x3bb224);
  const _0x581486 = _0x2643b0 - planBounds.left;
  const _0x2f7291 = -planBounds.top;
  _0x2c30e8.push(..._0x3bb224.map(_0x23452b => ({
    ..._0x23452b,
    position: {
      x: _0x23452b.position.x + _0x581486,
      y: _0x23452b.position.y + _0x2f7291
    }
  })));
  return _0x2643b0 + planBounds.width + STAGE_GAP;
}
function appendVerticalStoryStage(_0xe4af09, _0x3a2c28, _0x35f73b, _0x3a9832) {
  const planBounds = getPlanBounds(_0x3a2c28);
  const _0x4207ca = _0x35f73b - planBounds.left;
  const _0x50a8d9 = _0x3a9832 - planBounds.top;
  _0xe4af09.push(..._0x3a2c28.map(_0x8ad39d => ({
    ..._0x8ad39d,
    position: {
      x: _0x8ad39d.position.x + _0x4207ca,
      y: _0x8ad39d.position.y + _0x50a8d9
    }
  })));
  return _0x3a9832 + planBounds.height + STAGE_GAP;
}
export function buildStoryProjectCanvasPlan({
  project = {},
  assets = [],
  episodes = [],
  imageModelId = "",
  imageProvider = "",
  imageGenerationParams = {},
  videoModelId = "",
  videoProvider = "",
  videoGenerationParams = {}
} = {}) {
  const _0x474377 = [];
  const _0x3b9c64 = STORY_PROJECT_CANVAS_NODE_SIZES["comment-note"];
  const _0x208a04 = STORY_PROJECT_CANVAS_NODE_SIZES["source-text"];
  const _0x1fd7c4 = STORY_PROJECT_CANVAS_NODE_SIZES["ai-video"];
  let _0x4f13b4 = 0;
  const _0x24e71f = [];
  const _0x30e276 = _0x3b9c64.height + NODE_GAP;
  _0x24e71f.push(createPlanEntry("stage:project:annotation", buildStoryStageAnnotationNodeData({
    project: project,
    stage: "project",
    title: "阶段 1 · 项目设定",
    content: "项目摘要、世界设定与完整文案。"
  }), {
    x: 0,
    y: 0
  }));
  _0x24e71f.push(createPlanEntry("project:overview", buildStoryProjectOverviewNodeData({
    project: project
  }), {
    x: 0,
    y: _0x30e276
  }));
  const storyProjectCopyNodeData = buildStoryProjectCopyNodeData({
    project: project
  });
  if (normalizeText(storyProjectCopyNodeData.content)) {
    _0x24e71f.push(createPlanEntry("project:copy", storyProjectCopyNodeData, {
      x: _0x208a04.width + NODE_GAP,
      y: _0x30e276
    }));
  }
  _0x4f13b4 = appendHorizontalStoryStage(_0x474377, wrapStoryStageEntriesInGroup({
    entries: _0x24e71f,
    project: project,
    key: "stage:project:group",
    stage: "project",
    name: "阶段 1 · 项目设定",
    color: STAGE_GROUP_COLORS.project
  }), _0x4f13b4);
  const _0x5f60bb = [];
  const _0x1de10a = [];
  normalizeList(assets).forEach((payload, _0x5256bf) => {
    const list = normalizeList(payload.appearances);
    const _0x201428 = list.length > 0 ? list : [{
      id: getStableKeyPart(payload.id || payload.planningRef, "asset-" + (_0x5256bf + 1)) + "-base",
      name: "基础形象",
      prompt: payload.prompt,
      imageUrl: payload.imageUrl,
      generatedImage: payload.generatedImage
    }];
    _0x201428.forEach((_0x132e07, _0x1f9fd9) => {
      const stableKeyPart = getStableKeyPart(payload.id || payload.planningRef, "asset-" + (_0x5256bf + 1));
      const stableKeyPart2 = getStableKeyPart(_0x132e07.id || _0x132e07.planningRef, "appearance-" + (_0x1f9fd9 + 1));
      const storyAssetCanvasNodeData = buildStoryAssetCanvasNodeData({
        project: project,
        asset: payload,
        appearance: _0x132e07,
        modelId: imageModelId,
        provider: imageProvider,
        generationParams: imageGenerationParams
      });
      const _0x3fa174 = Math.max(1, Number(storyAssetCanvasNodeData.width) || STORY_PROJECT_CANVAS_NODE_SIZES["ai-image"].width);
      const _0xad902e = Math.max(1, Number(storyAssetCanvasNodeData.height) || STORY_PROJECT_CANVAS_NODE_SIZES["ai-image"].height);
      _0x1de10a.push({
        key: "asset:" + stableKeyPart + ":" + stableKeyPart2,
        data: storyAssetCanvasNodeData,
        width: _0x3fa174,
        height: _0xad902e,
        kind: normalizeStoryAssetKind(payload.kind),
        assetRefs: [payload.id, payload.planningRef].map(normalizeText).filter(Boolean),
        appearanceRefs: [_0x132e07.id, _0x132e07.planningRef].map(normalizeText).filter(Boolean),
        imageRefs: [_0x132e07.imageUrl, _0x132e07.localPath, storyAssetCanvasNodeData.imageUrl, storyAssetCanvasNodeData.localPath, storyAssetCanvasNodeData.sourceUrl, storyAssetCanvasNodeData.images?.[0]?.imageUrl, storyAssetCanvasNodeData.images?.[0]?.localPath].map(_0x481a02 => buildStoryClipInputMediaLocation({
          url: _0x481a02
        }).url).filter(Boolean)
      });
    });
  });
  const _0x21a46e = [{
    kind: "character",
    title: "角色素材",
    content: "人物角色及其形象。"
  }, {
    kind: "scene",
    title: "场景素材",
    content: "场景环境及其视觉参考。"
  }, {
    kind: "prop",
    title: "道具素材",
    content: "道具及其视觉参考。"
  }];
  const _0x4005f6 = _0x3b9c64.height + NODE_GAP;
  let _0x29bbf0 = _0x4005f6;
  let width = _0x3b9c64.width;
  _0x21a46e.forEach(_0x3da376 => {
    const _0x3885ce = _0x1de10a.filter(_0x1cc153 => _0x1cc153.kind === _0x3da376.kind);
    const _0x1b64de = [];
    for (let _0x30baa2 = 0; _0x30baa2 < _0x3885ce.length; _0x30baa2 += ASSET_COLUMNS) {
      const _0x1930e8 = _0x3885ce.slice(_0x30baa2, _0x30baa2 + ASSET_COLUMNS);
      _0x1b64de.push({
        items: _0x1930e8,
        width: _0x1930e8.reduce((_0x35424d, _0x547896, _0x425443) => _0x35424d + _0x547896.width + (_0x425443 > 0 ? NODE_GAP : 0), 0),
        height: Math.max(..._0x1930e8.map(_0x18c64f => _0x18c64f.height))
      });
    }
    const _0x212438 = Math.max(ASSET_CATEGORY_MIN_WIDTH, ..._0x1b64de.map(_0x5ec749 => _0x5ec749.width));
    width = Math.max(width, _0x212438);
    _0x5f60bb.push(createPlanEntry("stage:assets:" + _0x3da376.kind + ":annotation", buildStoryStageAnnotationNodeData({
      project: project,
      stage: "assets-" + _0x3da376.kind,
      title: _0x3da376.title,
      content: _0x3da376.content
    }), {
      x: 0,
      y: _0x29bbf0
    }, {
      width: _0x212438,
      height: ASSET_CATEGORY_NOTE_HEIGHT
    }));
    let _0x5bf3e1 = _0x29bbf0 + ASSET_CATEGORY_NOTE_HEIGHT + NODE_GAP;
    _0x1b64de.forEach(_0x3c627b => {
      let _0x388c07 = 0;
      _0x3c627b.items.forEach(node => {
        _0x5f60bb.push(createPlanEntry(node.key, node.data, {
          x: _0x388c07,
          y: _0x5bf3e1
        }, {
          width: node.width,
          height: node.height
        }));
        _0x388c07 += node.width + NODE_GAP;
      });
      _0x5bf3e1 += _0x3c627b.height + NODE_GAP;
    });
    const _0x1eeea6 = _0x1b64de.length ? _0x5bf3e1 - NODE_GAP : _0x29bbf0 + ASSET_CATEGORY_NOTE_HEIGHT;
    _0x29bbf0 = _0x1eeea6 + ASSET_CATEGORY_GAP;
  });
  _0x5f60bb.unshift(createPlanEntry("stage:assets:annotation", buildStoryStageAnnotationNodeData({
    project: project,
    stage: "assets",
    title: "阶段 2 · 素材设定",
    content: "角色、场景和道具素材。"
  }), {
    x: 0,
    y: 0
  }, {
    width: width,
    height: _0x3b9c64.height
  }));
  _0x4f13b4 = appendHorizontalStoryStage(_0x474377, wrapStoryStageEntriesInGroup({
    entries: _0x5f60bb,
    project: project,
    key: "stage:assets:group",
    stage: "assets",
    name: "阶段 2 · 素材设定",
    color: STAGE_GROUP_COLORS.assets
  }), _0x4f13b4);
  const _0x3360d6 = _0x4f13b4;
  let _0x2561f1 = 0;
  normalizeList(episodes).slice(0, 1).forEach((_0x20b811, _0x27a631) => {
    const _0x7c5172 = [];
    const stableKeyPart = getStableKeyPart(_0x20b811.id || _0x20b811.planningRef, "episode-" + (_0x27a631 + 1));
    const _0x513306 = [createPlanEntry("episode:" + stableKeyPart + ":copy", buildStoryEpisodeCopyNodeData({
      project: project,
      episode: _0x20b811
    }), {
      x: 0,
      y: 0
    })];
    const _0x37bd21 = normalizeList(_0x20b811.clips).map((_0x4f7372, _0x2dfb36) => {
      const storyClipCanvasBindingKey = buildStoryClipCanvasBindingKey({
        episode: _0x20b811,
        clip: _0x4f7372,
        episodeIndex: _0x27a631,
        clipIndex: _0x2dfb36
      });
      const storyClipCanvasInputPlan = buildStoryClipCanvasInputPlan({
        project: project,
        episode: _0x20b811,
        clip: _0x4f7372,
        assets: assets,
        assetRecords: _0x1de10a,
        clipKey: storyClipCanvasBindingKey
      });
      const _0x39b5fb = storyClipCanvasInputPlan.inputEntries.reduce((_0x4a2a90, _0x1ae80e, _0x8ce7e7) => _0x4a2a90 + _0x1ae80e.width + (_0x8ce7e7 > 0 ? NODE_GAP : 0), 0);
      const storyClipCanvasNodeData = buildStoryClipCanvasNodeData({
        project: project,
        episode: _0x20b811,
        clip: _0x4f7372,
        modelId: videoModelId,
        provider: videoProvider,
        generationParams: videoGenerationParams
      });
      storyClipCanvasNodeData.storyWorkspaceBinding = {
        ...asObject(storyClipCanvasNodeData.storyWorkspaceBinding),
        kind: "clip-video",
        canvasScope: "project"
      };
      return {
        clipKey: storyClipCanvasBindingKey,
        clipData: storyClipCanvasNodeData,
        inputPlan: storyClipCanvasInputPlan,
        inputLaneWidth: _0x39b5fb
      };
    });
    const _0x224869 = Math.max(0, ..._0x37bd21.map(_0x34c4ac => _0x34c4ac.inputLaneWidth));
    const _0x3314a3 = _0x224869 > 0 ? _0x224869 + NODE_GAP : 0;
    let _0x3c6a05 = _0x208a04.height + NODE_GAP;
    _0x37bd21.forEach(({
      clipKey: _0x28b6ee,
      clipData: _0x2a281c,
      inputPlan: _0x305ea6
    }) => {
      let _0x28e994 = 0;
      _0x305ea6.inputEntries.forEach(node => {
        _0x513306.push(createPlanEntry(node.key, node.data, {
          x: _0x28e994,
          y: _0x3c6a05
        }, {
          width: node.width,
          height: node.height
        }));
        _0x28e994 += node.width + NODE_GAP;
      });
      _0x513306.push(createPlanEntry(_0x28b6ee, _0x2a281c, {
        x: _0x3314a3,
        y: _0x3c6a05
      }, {
        inputConnections: _0x305ea6.inputConnections
      }));
      const _0x304a29 = Math.max(_0x1fd7c4.height, ..._0x305ea6.inputEntries.map(_0x2cc62b => _0x2cc62b.height));
      _0x3c6a05 += _0x304a29 + NODE_GAP;
    });
    const _0x272cee = Math.max(_0x208a04.width, _0x224869, _0x3314a3 + _0x1fd7c4.width);
    _0x7c5172.push(createPlanEntry("episode:" + stableKeyPart + ":annotation", buildStoryStageAnnotationNodeData({
      project: project,
      episode: _0x20b811,
      stage: "episode-" + (_0x27a631 + 1),
      title: getEpisodeLabel(_0x20b811) + " · 分集制作",
      content: "本集文案和视频片段。"
    }), {
      x: 0,
      y: 0
    }, {
      width: Math.max(_0x3b9c64.width, _0x272cee),
      height: _0x3b9c64.height
    }));
    const _0x21bd88 = _0x3b9c64.height + NODE_GAP;
    _0x7c5172.push(..._0x513306.map(_0x241cd0 => ({
      ..._0x241cd0,
      position: {
        x: _0x241cd0.position.x,
        y: _0x241cd0.position.y + _0x21bd88
      }
    })));
    _0x2561f1 = appendVerticalStoryStage(_0x474377, wrapStoryStageEntriesInGroup({
      entries: _0x7c5172,
      project: project,
      episode: _0x20b811,
      key: "episode:" + stableKeyPart + ":group",
      stage: "episode-" + (_0x27a631 + 1),
      name: getEpisodeLabel(_0x20b811),
      color: STAGE_GROUP_COLORS.episode[_0x27a631 % STAGE_GROUP_COLORS.episode.length]
    }), _0x3360d6, _0x2561f1);
  });
  return _0x474377;
}
function buildStoryProjectPlanLayout(_0x180a23 = []) {
  return Object.fromEntries(normalizeList(_0x180a23).map(node => [node.key, {
    x: Number(node.position?.x) || 0,
    y: Number(node.position?.y) || 0,
    width: Number(node.width) || 0,
    height: Number(node.height) || 0,
    parentKey: normalizeText(node.parentKey)
  }]));
}
function storyProjectLayoutsMatch(_0x2ad319 = {}, _0x91dcff = {}) {
  const _0x36b387 = asObject(_0x2ad319);
  const _0x21ada8 = asObject(_0x91dcff);
  const _0x3c7628 = Object.keys(_0x36b387).sort();
  const _0x4d8b7b = Object.keys(_0x21ada8).sort();
  if (_0x3c7628.length !== _0x4d8b7b.length || _0x3c7628.some((_0x58e5e8, _0x7e181d) => _0x58e5e8 !== _0x4d8b7b[_0x7e181d])) {
    return false;
  }
  return _0x4d8b7b.every(_0x3d7dba => {
    const _0x49d487 = asObject(_0x36b387[_0x3d7dba]);
    const _0x31203f = asObject(_0x21ada8[_0x3d7dba]);
    return Number(_0x49d487.x) === Number(_0x31203f.x) && Number(_0x49d487.y) === Number(_0x31203f.y) && Number(_0x49d487.width) === Number(_0x31203f.width) && Number(_0x49d487.height) === Number(_0x31203f.height) && normalizeText(_0x49d487.parentKey) === normalizeText(_0x31203f.parentKey);
  });
}
function shouldReflowStoryProjectCanvas(_0x4ef5f4, _0x41ae20) {
  return Math.trunc(Number(_0x4ef5f4?.layoutVersion) || 0) !== STORY_PROJECT_CANVAS_LAYOUT_VERSION || !storyProjectLayoutsMatch(_0x4ef5f4?.layout, _0x41ae20);
}
async function rollbackStoryProjectCanvasMutation({
  adapter: _0xc05c8f,
  canvasId = "",
  reused = false,
  mutationSnapshot: _0x536e83
} = {}) {
  if (!reused && typeof _0xc05c8f?.deleteCanvas === "function") {
    try {
      if ((await _0xc05c8f.deleteCanvas(canvasId, {
        skipDirtyConfirm: true
      })) !== false) {
        return true;
      }
    } catch {}
  }
  if (_0x536e83 && typeof _0xc05c8f?.restoreMutationSnapshot === "function") {
    try {
      return (await _0xc05c8f.restoreMutationSnapshot(_0x536e83, {
        canvasId: canvasId
      })) !== false;
    } catch {}
  }
  return false;
}
export async function syncStoryProjectCanvas({
  project = {},
  assets = [],
  episodes = [],
  imageModelId = "",
  imageProvider = "",
  imageGenerationParams = {},
  videoModelId = "",
  videoProvider = "",
  videoGenerationParams = {},
  adapter: _0x3e2a38
} = {}) {
  const _0x6f903c = ["canvasExists", "switchCanvas", "createCanvas", "renameCanvas", "nodeExists", "createNode", "updateNode"];
  if (_0x6f903c.some(_0x447bfe => typeof _0x3e2a38?.[_0x447bfe] !== "function")) {
    throw new Error("syncStoryProjectCanvas requires a complete canvas adapter");
  }
  const storyProjectCanvasName = buildStoryProjectCanvasName(project, normalizeList(episodes)[0]);
  const storyProjectAssetImageSizes = await resolveStoryProjectAssetImageSizes(assets);
  const storyProjectCanvasPlan = buildStoryProjectCanvasPlan({
    project: project,
    assets: storyProjectAssetImageSizes,
    episodes: episodes,
    imageModelId: imageModelId,
    imageProvider: imageProvider,
    imageGenerationParams: imageGenerationParams,
    videoModelId: videoModelId,
    videoProvider: videoProvider,
    videoGenerationParams: videoGenerationParams
  });
  if (storyProjectCanvasPlan.some(_0xfc6047 => _0xfc6047.parentKey) && typeof _0x3e2a38.setNodeParent !== "function") {
    throw new Error("剧本项目画布适配器缺少节点分组能力");
  }
  if (storyProjectCanvasPlan.some(_0x30ab6c => normalizeList(_0x30ab6c.inputConnections).length) && typeof _0x3e2a38.connectNodes !== "function") {
    throw new Error("剧本项目画布适配器缺少节点连线能力");
  }
  const _0x383fd4 = asObject(project.canvasBinding);
  const text = normalizeText(_0x383fd4.canvasId);
  const _0x4dc9c3 = Boolean(text && (await _0x3e2a38.canvasExists(text)));
  let _0x4a9685 = "";
  if (_0x4dc9c3) {
    const _0x2f7c97 = await _0x3e2a38.switchCanvas(text);
    if (_0x2f7c97 === false) {
      throw new Error("无法切换到已绑定的项目画布：" + text);
    }
    _0x4a9685 = text;
  } else {
    _0x4a9685 = normalizeText(await _0x3e2a38.createCanvas(storyProjectCanvasName));
    if (!_0x4a9685) {
      throw new Error("新建项目画布后未获得活动画布 ID");
    }
  }
  const _0x52404e = asObject(_0x383fd4.nodes);
  const storyProjectPlanLayout = buildStoryProjectPlanLayout(storyProjectCanvasPlan);
  const _0x58fdad = _0x4dc9c3 ? shouldReflowStoryProjectCanvas(_0x383fd4, storyProjectPlanLayout) : false;
  const _0x47b032 = {};
  const _0xf896d2 = [];
  let _0x466eb5 = 0;
  let _0x107b03 = 0;
  let _0x17180c = 0;
  const _0x2770c3 = "story-project:" + (normalizeText(project.id) || _0x4a9685);
  const _0x1f0ffa = await _0x3e2a38.createMutationSnapshot?.({
    canvasId: _0x4a9685
  });
  try {
    if (_0x4dc9c3) {
      const _0x5aa8a5 = [];
      for (const [_0xb7fc24, _0x3d1c06] of Object.entries(_0x52404e)) {
        if (_0xb7fc24 in storyProjectPlanLayout) {
          continue;
        }
        const text2 = normalizeText(_0x3d1c06);
        if (text2 && (await _0x3e2a38.nodeExists(text2, _0x4a9685))) {
          _0x5aa8a5.push(text2);
        }
      }
      if (_0x5aa8a5.length) {
        if (typeof _0x3e2a38.deleteNodes !== "function") {
          throw new Error("剧本项目画布适配器缺少旧节点清理能力");
        }
        const _0x316586 = [...new Set(_0x5aa8a5)];
        if ((await _0x3e2a38.deleteNodes(_0x316586, {
          canvasId: _0x4a9685
        })) === false) {
          throw new Error("清理已失效的剧本项目画布节点失败");
        }
        _0x17180c = _0x316586.length;
      }
    }
    for (const _0x4695a4 of storyProjectCanvasPlan) {
      const text2 = normalizeText(_0x52404e[_0x4695a4.key]);
      const _0x5f3a64 = Boolean(_0x4dc9c3 && text2 && (await _0x3e2a38.nodeExists(text2, _0x4a9685)));
      const _0x21fa74 = _0x5f3a64 ? await _0x3e2a38.updateNode(text2, _0x4695a4.data, {
        canvasId: _0x4a9685,
        key: _0x4695a4.key,
        type: _0x4695a4.type,
        width: _0x4695a4.width,
        height: _0x4695a4.height,
        ...(_0x58fdad ? {
          position: _0x4695a4.position
        } : {})
      }) : await _0x3e2a38.createNode(_0x4695a4.data, {
        canvasId: _0x4a9685,
        key: _0x4695a4.key,
        type: _0x4695a4.type,
        width: _0x4695a4.width,
        height: _0x4695a4.height,
        position: _0x4695a4.position,
        sequenceKey: _0x2770c3,
        parentNodeId: normalizeText(_0x47b032[_0x4695a4.parentKey])
      });
      if (_0x5f3a64) {
        _0x107b03 += 1;
      } else {
        _0x466eb5 += 1;
      }
      const text3 = normalizeText(_0x21fa74?.id || (_0x5f3a64 ? text2 : ""));
      if (!text3) {
        throw new Error("同步项目画布节点失败：" + (_0x4695a4.data.name || _0x4695a4.key));
      }
      _0x47b032[_0x4695a4.key] = text3;
      _0xf896d2.push({
        ..._0x4695a4,
        nodeId: text3,
        node: _0x21fa74
      });
    }
    for (const _0xe6e3e5 of storyProjectCanvasPlan) {
      if (!_0xe6e3e5.parentKey) {
        continue;
      }
      const text2 = normalizeText(_0x47b032[_0xe6e3e5.key]);
      const text3 = normalizeText(_0x47b032[_0xe6e3e5.parentKey]);
      if (!text2 || !text3) {
        throw new Error("剧本项目画布分组缺少节点：" + _0xe6e3e5.key);
      }
      if ((await _0x3e2a38.setNodeParent(text2, text3, {
        canvasId: _0x4a9685
      })) === false) {
        throw new Error("剧本项目画布节点分组失败：" + _0xe6e3e5.key);
      }
    }
    for (const _0x295953 of storyProjectCanvasPlan) {
      const text2 = normalizeText(_0x47b032[_0x295953.key]);
      for (const _0x51fdc7 of normalizeList(_0x295953.inputConnections)) {
        const text3 = normalizeText(_0x47b032[_0x51fdc7?.key]);
        if (!text3 || !text2) {
          throw new Error("剧本项目画布连线缺少节点：" + _0x51fdc7?.key + " → " + _0x295953.key);
        }
        if ((await _0x3e2a38.connectNodes(text3, text2, {
          canvasId: _0x4a9685,
          preferredRefSlot: normalizeText(_0x51fdc7?.preferredRefSlot)
        })) === false) {
          throw new Error("剧本项目画布节点连线失败：" + _0x51fdc7?.key + " → " + _0x295953.key);
        }
      }
    }
    await _0x3e2a38.renameCanvas?.(_0x4a9685, storyProjectCanvasName);
    _0x3e2a38.commit?.();
    if (typeof _0x3e2a38.focusNodes === "function") {
      await _0x3e2a38.focusNodes(_0xf896d2.map(_0x2302aa => _0x2302aa.nodeId), {
        padding: 80,
        durationMs: 0,
        maxZoom: 0.2
      });
    }
  } catch (error_3561dc) {
    await rollbackStoryProjectCanvasMutation({
      adapter: _0x3e2a38,
      canvasId: _0x4a9685,
      reused: _0x4dc9c3,
      mutationSnapshot: _0x1f0ffa
    });
    throw error_3561dc;
  }
  const _0xd2428d = {
    canvasId: _0x4a9685,
    layoutVersion: STORY_PROJECT_CANVAS_LAYOUT_VERSION,
    nodes: _0x47b032,
    layout: storyProjectPlanLayout
  };
  return {
    canvasId: _0x4a9685,
    canvasName: storyProjectCanvasName,
    reused: _0x4dc9c3,
    createdCount: _0x466eb5,
    updatedCount: _0x107b03,
    deletedCount: _0x17180c,
    reflowed: _0x58fdad,
    nodes: _0xf896d2,
    binding: _0xd2428d,
    canvasBinding: _0xd2428d
  };
}
