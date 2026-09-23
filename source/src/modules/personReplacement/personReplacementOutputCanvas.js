import { normalizeImageGenerationResult } from "../../components/aigenImage/imageGenerationResultRenderer.js";
import { normalizeVideoGenerationResult } from "../../components/video-node/videoGenerationResultRenderer.js";
import { localPathToUrl, normalizeLocalPath } from "../../utils/localMediaPath.js";
import { getAutoMediaSizeByShortSide } from "../../services/fileService.js";
import { resolveOutputMediaSize } from "../../services/mediaRatioService.js";
import { buildPersonReplacementPromptPackage } from "./personReplacementPromptCompiler.js";
import { materializePersonReplacementGuide } from "./personReplacementLocationGuideCanvas.js";
import { createPersonReplacementImagePromptRequestResolver } from "./personReplacementImageGeneration.js";
import { PERSON_REPLACEMENT_PROMPT_MODE_TEST, isPersonReplacementTestModeAvailable } from "./personReplacementPromptMode.js";
import { calculateGroupNodeBounds } from "../groupNodeLayout.js";
import { getPersonReplacementImageResults, getPersonReplacementVideoResults, resolvePersonReplacementVideoSourceRef } from "./personReplacementProject.js";
import { resolveGenerationResultSelection } from "../../core/generationResultRenderer.js";
const NODE_GAP = 72;
const SECTION_GAP = 180;
const STAGE_GAP = 320;
const ASSET_COLUMNS = 5;
const STAGE_GROUP_COLORS = Object.freeze({
  assets: "var(--indigo)",
  image: "var(--green)",
  video: "var(--gold)",
  voice: "var(--purple)",
  composite: "var(--cyan)"
});
export const PERSON_REPLACEMENT_CANVAS_SCOPES = Object.freeze({
  CLIPS: "clips",
  PROJECT: "project"
});
export const PERSON_REPLACEMENT_CANVAS_LAYOUT_VERSION = 9;
export const PERSON_REPLACEMENT_CANVAS_NODE_SIZES = Object.freeze({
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
    width: 288,
    height: 288
  }),
  "ai-image": Object.freeze({
    width: 288,
    height: 288
  }),
  "source-video": Object.freeze({
    width: 512,
    height: 288
  }),
  "ai-video": Object.freeze({
    width: 512,
    height: 288
  }),
  "source-audio": Object.freeze({
    width: 420,
    height: 180
  }),
  "ai-audio": Object.freeze({
    width: 420,
    height: 180
  })
});
function asObject(_0x8907fd) {
  if (_0x8907fd && typeof _0x8907fd === "object" && !Array.isArray(_0x8907fd)) {
    return _0x8907fd;
  } else {
    return {};
  }
}
function normalizeText(_0xa3818e) {
  return String(_0xa3818e || "").trim();
}
export const personReplacementCanvasMaterializationBindingPolicy = Object.freeze({
  getProjectId(_0x1c3298) {
    return normalizeText(_0x1c3298?.personReplacementBinding?.projectId);
  },
  findProjectAnchor({
    nodes = [],
    projectId: _0x2cbbd9
  } = {}) {
    const text = normalizeText(_0x2cbbd9);
    if (!text) {
      return null;
    }
    const _0x2dfbe3 = (Array.isArray(nodes) ? nodes : []).filter(_0x30f557 => normalizeText(_0x30f557?.personReplacementBinding?.projectId) === text);
    return _0x2dfbe3.find(_0x5c27ba => _0x5c27ba?.personReplacementBinding?.kind === "stage-group" && _0x5c27ba?.personReplacementBinding?.stage === "assets") || _0x2dfbe3.find(_0x5dc672 => _0x5dc672?.personReplacementBinding?.kind === "stage-group") || _0x2dfbe3.find(_0x1a4380 => _0x1a4380?.personReplacementBinding?.kind === "project-overview") || _0x2dfbe3[0] || null;
  }
});
function normalizePromptDisplayText(_0x3648a3) {
  return String(_0x3648a3 || "").replace(/<br\b[^>]*\/?>/gi, "\n").replace(/<\/(?:div|p|section|article|blockquote|li)>/gi, "\n").replace(/<li\b[^>]*>/gi, "- ").replace(/<[^>]+>/g, "").replace(/&nbsp;|&#160;/gi, " ").replace(/&lt;/gi, "<").replace(/&gt;/gi, ">").replace(/&quot;/gi, "\"").replace(/&#39;|&apos;/gi, "'").replace(/&amp;/gi, "&").replace(/\n{3,}/g, "\n\n").trim();
}
function normalizeList(_0x189b3a) {
  if (Array.isArray(_0x189b3a)) {
    return _0x189b3a.filter(Boolean);
  } else {
    return [];
  }
}
function normalizeScope(_0x2b0898) {
  if (_0x2b0898 === PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT) {
    return PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT;
  } else {
    return PERSON_REPLACEMENT_CANVAS_SCOPES.CLIPS;
  }
}
function normalizeWorkspaceStep(_0x5868c6 = {}) {
  const _0x2fc272 = Math.trunc(Number(_0x5868c6.workspace?.step) || Number(_0x5868c6.step) || 1);
  return Math.max(1, Math.min(5, _0x2fc272));
}
function getWorkspaceStepName(_0x452731) {
  return ["", "素材设定", "图像替换", "视频替换", "声音克隆", "合成视频"][Math.max(1, Math.min(5, Math.trunc(Number(_0x452731) || 1)))];
}
function formatSequence(_0x14a5e1) {
  return String(_0x14a5e1 + 1).padStart(2, "0");
}
function createPlanEntry(_0x4cf0c9, _0x2fa9e1, _0x37eea6, {
  width = 0,
  height = 0,
  parentKey = "",
  inputKeys = []
} = {}) {
  const text = normalizeText(_0x2fa9e1?.type);
  const _0x567f20 = PERSON_REPLACEMENT_CANVAS_NODE_SIZES[text];
  const width2 = Number(width) || _0x567f20?.width;
  const height2 = Number(height) || _0x567f20?.height;
  if (!text || !width2 || !height2) {
    throw new Error("不支持的人物替换画布节点类型：" + (text || "unknown"));
  }
  return {
    key: _0x4cf0c9,
    type: text,
    data: _0x2fa9e1,
    width: width2,
    height: height2,
    position: {
      x: Number(_0x37eea6?.x) || 0,
      y: Number(_0x37eea6?.y) || 0
    },
    ...(normalizeText(parentKey) ? {
      parentKey: normalizeText(parentKey)
    } : {}),
    ...(normalizeList(inputKeys).length ? {
      inputKeys: normalizeList(inputKeys).map(normalizeText).filter(Boolean)
    } : {})
  };
}
function buildMediaLocation(_0x4e3463) {
  const text = normalizeText(_0x4e3463);
  const localPath = normalizeLocalPath(text);
  return {
    localPath: localPath,
    url: localPathToUrl(localPath)
  };
}
function normalizeInlineLocationGuideRef(_0x415afd, _0x42abc6 = false) {
  const text = normalizeText(_0x415afd);
  if (_0x42abc6 && /^data:image\/svg\+xml(?:;|,)/i.test(text)) {
    return text;
  } else {
    return "";
  }
}
function buildBinding(_0x5cd3f1, _0x496ec1 = {}) {
  return {
    projectId: normalizeText(_0x5cd3f1?.id),
    ...asObject(_0x496ec1)
  };
}
const PERSON_REPLACEMENT_LOCATION_GUIDE_SUBDIR = "person-replacement-guides";
function buildInlineSvgSignature(_0x14b3d9) {
  const text = normalizeText(_0x14b3d9);
  let _0x3e7249 = 2166136261;
  for (let _0x338b2d = 0; _0x338b2d < text.length; _0x338b2d += 1) {
    _0x3e7249 ^= text.charCodeAt(_0x338b2d);
    _0x3e7249 = Math.imul(_0x3e7249, 16777619);
  }
  return "svg-" + (_0x3e7249 >>> 0).toString(16).padStart(8, "0");
}
function buildInlineSvgBlob(_0x41f412) {
  const text = normalizeText(_0x41f412);
  const _0x187cd1 = text.indexOf(",");
  const _0x115047 = _0x187cd1 >= 0 ? text.slice(0, _0x187cd1) : "";
  const _0x4e9b43 = _0x187cd1 >= 0 ? text.slice(_0x187cd1 + 1) : "";
  if (!/^data:image\/svg\+xml(?:;|$)/i.test(_0x115047) || !_0x4e9b43) {
    throw new Error("人物定位图不是有效的 SVG 数据");
  }
  const Blob = globalThis.Blob;
  if (typeof Blob !== "function") {
    throw new Error("当前环境无法保存人物定位图");
  }
  if (/;base64(?:;|$)/i.test(_0x115047)) {
    const atob = globalThis.atob;
    if (typeof atob !== "function") {
      throw new Error("当前环境无法解码人物定位图");
    }
    const _0x4fa579 = atob(_0x4e9b43);
    const uint8Array = new Uint8Array(_0x4fa579.length);
    for (let _0x121b67 = 0; _0x121b67 < _0x4fa579.length; _0x121b67 += 1) {
      uint8Array[_0x121b67] = _0x4fa579.charCodeAt(_0x121b67);
    }
    return new Blob([uint8Array], {
      type: "image/svg+xml"
    });
  }
  try {
    return new Blob([decodeURIComponent(_0x4e9b43)], {
      type: "image/svg+xml"
    });
  } catch {
    throw new Error("人物定位图 SVG 数据无法解码");
  }
}
function normalizeSavedLocationGuideRef(_0x1ce1f3 = {}) {
  return normalizeLocalPath(_0x1ce1f3?.originalLocalPath || _0x1ce1f3?.localPath || _0x1ce1f3?.path || _0x1ce1f3?.url || "");
}
function applyPersistedLocationGuide(_0x937f7a, _0xf92c1e, _0x457e19, _0x37ecdc, _0x555ead) {
  const _0x187e73 = asObject(_0x937f7a?.data);
  const _0x414820 = {
    ...asObject(_0x187e73.personReplacementBinding),
    locationGuideSignature: _0x37ecdc
  };
  _0x937f7a.data = {
    ..._0x187e73,
    ...buildPersonReplacementImageCanvasNodeData({
      project: _0xf92c1e,
      imageRef: _0x457e19,
      results: [{
        ..._0x555ead,
        localPath: _0x457e19
      }],
      name: _0x187e73.name,
      type: _0x187e73.type || _0x937f7a.type,
      prompt: _0x187e73.prompt,
      binding: _0x414820
    }),
    imageWidth: _0x187e73.imageWidth,
    imageHeight: _0x187e73.imageHeight
  };
}
async function materializePersonReplacementLocationGuides({
  plan = [],
  project = {},
  adapter: _0x34947a,
  canReuseCanvas = false,
  previousNodes = {},
  canvasId = "",
  saveOutputBlob = null,
  createLocationGuide: _0x35cfe5
} = {}) {
  for (const _0x23aa0d of normalizeList(plan)) {
    const _0x12860f = asObject(_0x23aa0d?.data?.personReplacementBinding);
    if (_0x12860f.locationGuide || _0x12860f.annotatedSource) {
      await materializePersonReplacementGuide({
        entry: _0x23aa0d,
        project: project,
        adapter: _0x34947a,
        canReuseCanvas: canReuseCanvas,
        previousNodes: previousNodes,
        canvasId: canvasId,
        saveOutputBlob: saveOutputBlob,
        buildNodeData: buildPersonReplacementImageCanvasNodeData,
        createLocationGuide: _0x35cfe5
      });
      continue;
    }
    if (_0x12860f.kind !== "person-location-guide") {
      continue;
    }
    const text = normalizeText(_0x23aa0d?.data?.imageUrl || _0x23aa0d?.data?.images?.[0]?.imageUrl);
    if (!/^data:image\/svg\+xml(?:;|,)/i.test(text)) {
      continue;
    }
    const inlineSvgSignature = buildInlineSvgSignature(text);
    let _0x4725cd = "";
    let _0x9d4815 = {};
    const text2 = normalizeText(previousNodes[_0x23aa0d.key]);
    if (canReuseCanvas && text2 && typeof _0x34947a?.getNode === "function" && (await _0x34947a.nodeExists(text2, canvasId))) {
      const node = await _0x34947a.getNode(text2, canvasId);
      _0x9d4815 = node?.images?.[0] || node || {};
      if (normalizeText(node?.personReplacementBinding?.locationGuideSignature) === inlineSvgSignature) {
        _0x4725cd = normalizeLocalPath(node?.originalLocalPath || node?.localPath || node?.displayLocalPath || node?.images?.[0]?.originalLocalPath || node?.images?.[0]?.localPath || "");
      }
    }
    if (!_0x4725cd) {
      if (typeof saveOutputBlob !== "function") {
        throw new Error("人物定位图本地保存服务不可用");
      }
      const _0x8a7fd4 = await saveOutputBlob(buildInlineSvgBlob(text), {
        ext: "svg",
        subDir: PERSON_REPLACEMENT_LOCATION_GUIDE_SUBDIR,
        kind: "image"
      });
      _0x4725cd = normalizeSavedLocationGuideRef(_0x8a7fd4);
      _0x9d4815 = _0x8a7fd4;
      if (!_0x4725cd) {
        throw new Error("人物定位图保存后未返回本地路径");
      }
    }
    applyPersistedLocationGuide(_0x23aa0d, project, _0x4725cd, inlineSvgSignature, _0x9d4815);
  }
}
function buildPersonReplacementVideoCanvasNodeData({
  project = {},
  videoRef = "",
  results = [],
  activeIndex = 0,
  name = "",
  type = "ai-video",
  prompt = "",
  binding = {},
  model = "",
  provider = "",
  providerProfileId = "",
  providerProfileIdByModel = {},
  generationParams = {},
  allowEmpty = false
} = {}) {
  const mediaLocation = buildMediaLocation(videoRef);
  const {
    items: items,
    activeIndex: activeIndex2
  } = resolveGenerationResultSelection(normalizeVideoGenerationResult({
    videos: results.length ? results : mediaLocation.url ? [{
      localPath: mediaLocation.localPath,
      videoUrl: mediaLocation.url
    }] : []
  }).items, activeIndex);
  const _0x3d74bf = items[activeIndex2];
  if (!_0x3d74bf?.videoUrl && !allowEmpty) {
    throw new Error((normalizeText(name) || "视频") + "缺少可加入画布的媒体地址");
  }
  return {
    type: type,
    name: normalizeText(name) || "人物替换视频",
    prompt: normalizeText(prompt),
    videos: items,
    mainVideoIndex: activeIndex2,
    isVideosExpanded: false,
    videoUrl: normalizeText(_0x3d74bf?.videoUrl),
    localPath: normalizeText(_0x3d74bf?.localPath),
    displayLocalPath: normalizeText(_0x3d74bf?.displayLocalPath),
    posterLocalPath: normalizeText(_0x3d74bf?.posterLocalPath),
    thumbId: normalizeText(_0x3d74bf?.thumbId),
    thumbUrl: normalizeText(_0x3d74bf?.thumbUrl),
    ...(normalizeText(model) ? {
      model: normalizeText(model)
    } : {}),
    ...(normalizeText(provider) ? {
      provider: normalizeText(provider)
    } : {}),
    ...(normalizeText(providerProfileId) ? {
      providerProfileId: normalizeText(providerProfileId)
    } : {}),
    ...(Object.keys(asObject(providerProfileIdByModel)).length ? {
      providerProfileIdByModel: {
        ...asObject(providerProfileIdByModel)
      }
    } : {}),
    ...(Object.keys(asObject(generationParams)).length ? {
      generationParams: {
        ...asObject(generationParams)
      }
    } : {}),
    personReplacementBinding: buildBinding(project, binding)
  };
}
function buildPersonReplacementImageCanvasNodeData({
  project = {},
  imageRef = "",
  results = [],
  activeIndex = 0,
  name = "",
  type = "ai-image",
  prompt = "",
  binding = {},
  model = "",
  provider = "",
  providerProfileId = "",
  providerProfileIdByModel = {},
  generationParams = {},
  allowEmpty = false,
  allowInlineSvg = false
} = {}) {
  const mediaLocation = buildMediaLocation(imageRef);
  const inlineLocationGuideRef = normalizeInlineLocationGuideRef(imageRef, allowInlineSvg);
  const _0x42e25d = mediaLocation.url ? normalizeImageGenerationResult({
    images: [{
      localPath: mediaLocation.localPath,
      imageUrl: mediaLocation.url,
      sourceUrl: mediaLocation.url
    }]
  }).items[0] : inlineLocationGuideRef ? {
    imageUrl: inlineLocationGuideRef,
    sourceUrl: inlineLocationGuideRef,
    localPath: ""
  } : null;
  const {
    items: items,
    activeIndex: activeIndex2
  } = resolveGenerationResultSelection(results.length ? normalizeImageGenerationResult({
    images: results
  }).items : _0x42e25d ? [_0x42e25d] : [], activeIndex);
  const _0x4e76f7 = items[activeIndex2];
  if (!_0x4e76f7?.imageUrl && !allowEmpty) {
    throw new Error((normalizeText(name) || "图片") + "缺少可加入画布的媒体地址");
  }
  return {
    type: type,
    name: normalizeText(name) || "人物替换图片",
    prompt: normalizeText(prompt),
    images: items,
    mainImageIndex: activeIndex2,
    isImagesExpanded: false,
    imageUrl: normalizeText(_0x4e76f7?.imageUrl),
    sourceUrl: normalizeText(_0x4e76f7?.sourceUrl),
    thumbUrl: normalizeText(_0x4e76f7?.thumbUrl),
    localPath: normalizeText(_0x4e76f7?.localPath),
    originalLocalPath: normalizeText(_0x4e76f7?.originalLocalPath),
    displayLocalPath: normalizeText(_0x4e76f7?.displayLocalPath),
    thumbLocalPath: normalizeText(_0x4e76f7?.thumbLocalPath),
    sourceId: normalizeText(_0x4e76f7?.sourceId),
    thumbId: normalizeText(_0x4e76f7?.thumbId),
    ...(normalizeText(model) ? {
      model: normalizeText(model)
    } : {}),
    ...(normalizeText(provider) ? {
      provider: normalizeText(provider)
    } : {}),
    ...(normalizeText(providerProfileId) ? {
      providerProfileId: normalizeText(providerProfileId)
    } : {}),
    ...(Object.keys(asObject(providerProfileIdByModel)).length ? {
      providerProfileIdByModel: {
        ...asObject(providerProfileIdByModel)
      }
    } : {}),
    ...(Object.keys(asObject(generationParams)).length ? {
      generationParams: {
        ...asObject(generationParams)
      }
    } : {}),
    personReplacementBinding: buildBinding(project, binding)
  };
}
function resolveShotImageCanvasGeometry(_0x6066eb = {}) {
  const _0x3b9d20 = PERSON_REPLACEMENT_CANVAS_NODE_SIZES["ai-image"];
  const _0x3f1827 = Math.max(0, Number(_0x6066eb?.frame?.width) || 0);
  const _0x3502ec = Math.max(0, Number(_0x6066eb?.frame?.height) || 0);
  if (!(_0x3f1827 > 0) || !(_0x3502ec > 0)) {
    return {
      width: _0x3b9d20.width,
      height: _0x3b9d20.height,
      imageWidth: 0,
      imageHeight: 0
    };
  }
  return {
    ...getAutoMediaSizeByShortSide(_0x3f1827, _0x3502ec),
    imageWidth: _0x3f1827,
    imageHeight: _0x3502ec
  };
}
function applyImageCanvasGeometry(_0x16e393, node, {
  source = false
} = {}) {
  const _0x200097 = Math.max(0, Number(node?.imageWidth) || 0);
  const _0x2063be = Math.max(0, Number(node?.imageHeight) || 0);
  return {
    ..._0x16e393,
    width: Math.max(1, Number(node?.width) || 1),
    height: Math.max(1, Number(node?.height) || 1),
    ...(_0x200097 > 0 && _0x2063be > 0 ? {
      imageWidth: _0x200097,
      imageHeight: _0x2063be
    } : {}),
    ...(source ? {
      needsAutoResize: false
    } : {})
  };
}
function resolveShotVideoCanvasGeometry(_0x4e176c = {}) {
  const _0x5bf7f3 = PERSON_REPLACEMENT_CANVAS_NODE_SIZES["ai-video"];
  const _0x1785f0 = Math.max(0, Number(_0x4e176c?.frame?.width) || 0);
  const _0x524019 = Math.max(0, Number(_0x4e176c?.frame?.height) || 0);
  if (!(_0x1785f0 > 0) || !(_0x524019 > 0)) {
    return {
      width: _0x5bf7f3.width,
      height: _0x5bf7f3.height,
      videoWidth: 0,
      videoHeight: 0
    };
  }
  return {
    ...getAutoMediaSizeByShortSide(_0x1785f0, _0x524019),
    videoWidth: _0x1785f0,
    videoHeight: _0x524019
  };
}
function applyVideoCanvasGeometry(_0x27d260, node) {
  const _0x3a0992 = Math.max(0, Number(node?.videoWidth) || 0);
  const _0x54232c = Math.max(0, Number(node?.videoHeight) || 0);
  const _0x5af5f0 = Math.max(1, Number(node?.width) || 1);
  const _0x5437d8 = Math.max(1, Number(node?.height) || 1);
  const _0x12c9e8 = _0x3a0992 > 0 && _0x54232c > 0;
  return {
    ..._0x27d260,
    width: _0x5af5f0,
    height: _0x5437d8,
    ...(_0x12c9e8 ? {
      naturalWidth: _0x3a0992,
      naturalHeight: _0x54232c,
      videoWidth: _0x3a0992,
      videoHeight: _0x54232c,
      selectedVideoWidth: _0x3a0992,
      selectedVideoHeight: _0x54232c,
      needsAutoResize: false,
      videos: normalizeList(_0x27d260?.videos).map(_0x4f421c => ({
        ..._0x4f421c,
        videoWidth: _0x3a0992,
        videoHeight: _0x54232c
      }))
    } : {})
  };
}
function resolveAppearanceImageCanvasGeometry(node = {}) {
  const _0x16029b = PERSON_REPLACEMENT_CANVAS_NODE_SIZES["ai-image"];
  const _0x38ee09 = Math.max(0, Number(node?.imageWidth || node?.naturalWidth || node?.originalWidth || node?.width) || 0);
  const _0x416507 = Math.max(0, Number(node?.imageHeight || node?.naturalHeight || node?.originalHeight || node?.height) || 0);
  if (!(_0x38ee09 > 0) || !(_0x416507 > 0)) {
    return {
      width: _0x16029b.width,
      height: _0x16029b.height,
      imageWidth: 0,
      imageHeight: 0
    };
  }
  return {
    ...getAutoMediaSizeByShortSide(_0x38ee09, _0x416507),
    imageWidth: _0x38ee09,
    imageHeight: _0x416507
  };
}
async function resolveProjectAppearanceImageSizes(_0x103673 = {}) {
  const _0x38d53b = await Promise.all(normalizeList(_0x103673.characters).map(async _0x160936 => {
    const _0x2e55e7 = await Promise.all(normalizeList(_0x160936?.appearances).map(async _0x564b48 => {
      const appearanceImageCanvasGeometry = resolveAppearanceImageCanvasGeometry(_0x564b48);
      if (appearanceImageCanvasGeometry.imageWidth > 0 && appearanceImageCanvasGeometry.imageHeight > 0) {
        return _0x564b48;
      }
      const text = normalizeText(_0x564b48?.imageUrl || _0x564b48?.imageRef || _0x564b48?.url);
      if (!text) {
        return _0x564b48;
      }
      const mediaLocation = buildMediaLocation(text);
      const outputMediaSize = await resolveOutputMediaSize({
        localPath: mediaLocation.localPath,
        imageUrl: mediaLocation.url
      });
      if (outputMediaSize) {
        return {
          ..._0x564b48,
          imageWidth: outputMediaSize.width,
          imageHeight: outputMediaSize.height
        };
      } else {
        return _0x564b48;
      }
    }));
    return {
      ..._0x160936,
      appearances: _0x2e55e7
    };
  }));
  return {
    ..._0x103673,
    characters: _0x38d53b
  };
}
async function resolveProjectShotImageSizes(_0x12a268 = {}) {
  const _0x2a0972 = await Promise.all(normalizeList(_0x12a268.shots).map(async _0x38fbbb => {
    const shotImageCanvasGeometry = resolveShotImageCanvasGeometry(_0x38fbbb);
    if (shotImageCanvasGeometry.imageWidth > 0 && shotImageCanvasGeometry.imageHeight > 0) {
      return _0x38fbbb;
    }
    const _0x402538 = [...new Set([normalizeText(_0x38fbbb?.keyframeRef), normalizeText(_0x38fbbb?.replacementImageRef)].filter(Boolean))];
    if (!_0x402538.length) {
      return _0x38fbbb;
    }
    const _0x2420b0 = (await Promise.all(_0x402538.map(async _0x2a79ab => {
      const mediaLocation = buildMediaLocation(_0x2a79ab);
      return resolveOutputMediaSize({
        localPath: mediaLocation.localPath,
        imageUrl: mediaLocation.url
      });
    }))).find(Boolean);
    if (_0x2420b0) {
      return {
        ..._0x38fbbb,
        frame: {
          ...asObject(_0x38fbbb?.frame),
          width: _0x2420b0.width,
          height: _0x2420b0.height
        }
      };
    } else {
      return _0x38fbbb;
    }
  }));
  return {
    ..._0x12a268,
    shots: _0x2a0972
  };
}
function buildPersonReplacementSourceAudioNodeData({
  project = {},
  audioRef = "",
  name = "",
  binding = {}
} = {}) {
  const mediaLocation = buildMediaLocation(audioRef);
  if (!mediaLocation.url) {
    throw new Error((normalizeText(name) || "音频") + "缺少可加入画布的媒体地址");
  }
  return {
    type: "source-audio",
    name: normalizeText(name) || "原音频片段",
    fileName: normalizeText(name) || "原音频片段",
    audioUrl: mediaLocation.url,
    localPath: mediaLocation.localPath,
    personReplacementBinding: buildBinding(project, binding)
  };
}
function buildPersonReplacementAudioCanvasNodeData({
  project = {},
  audioRef = "",
  name = "",
  prompt = "",
  model = "",
  binding = {},
  allowEmpty = false
} = {}) {
  const mediaLocation = buildMediaLocation(audioRef);
  if (!mediaLocation.url && !allowEmpty) {
    throw new Error((normalizeText(name) || "音频") + "缺少可加入画布的媒体地址");
  }
  const _0x57f033 = mediaLocation.url ? [{
    audioUrl: mediaLocation.url,
    src: mediaLocation.url,
    localPath: mediaLocation.localPath
  }] : [];
  return {
    type: "ai-audio",
    name: normalizeText(name) || "替换音频",
    prompt: normalizeText(prompt),
    audios: _0x57f033,
    mainAudioIndex: 0,
    audioUrl: mediaLocation.url,
    localPath: mediaLocation.localPath,
    ...(normalizeText(model) ? {
      model: normalizeText(model),
      audioWorkflowKey: normalizeText(model)
    } : {}),
    personReplacementBinding: buildBinding(project, binding)
  };
}
function buildStageAnnotationNodeData({
  project = {},
  stage = "",
  title = "",
  content = "",
  isProjectAnchor = false
} = {}) {
  const PROJECT = PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT;
  return {
    type: "comment-note",
    name: normalizeText(title),
    content: normalizeText(content),
    style: {
      fontSize: 40,
      textColor: "white",
      backgroundColor: "transparent"
    },
    personReplacementBinding: buildBinding(project, {
      kind: isProjectAnchor ? "project-overview" : "stage-annotation",
      stage: normalizeText(stage),
      canvasScope: PROJECT
    })
  };
}
function getCharacterAppearanceRecords(_0x2c9ba5 = {}) {
  const _0xf9459a = [];
  normalizeList(_0x2c9ba5.characters).forEach((_0x29d7c6, _0x22d42f) => {
    const text = normalizeText(_0x29d7c6?.id) || "character-" + (_0x22d42f + 1);
    const list = normalizeList(_0x29d7c6?.appearances);
    const _0x89911c = normalizeList(_0x29d7c6?.imageRefs).map((_0x16de3d, _0x12122f) => ({
      id: "image-" + (_0x12122f + 1),
      name: _0x12122f === 0 ? "基础形象" : "形象 " + (_0x12122f + 1),
      imageUrl: _0x16de3d,
      prompt: _0x29d7c6?.description
    }));
    const _0x46cc64 = list.length ? list : _0x89911c.length ? _0x89911c : [{
      id: "base",
      name: "基础形象",
      imageUrl: "",
      prompt: _0x29d7c6?.description
    }];
    _0x46cc64.forEach((payload, _0x205d4b) => {
      const text2 = normalizeText(payload?.id) || "appearance-" + (_0x205d4b + 1);
      _0xf9459a.push({
        key: "asset:" + text + ":" + text2,
        characterId: text,
        appearanceId: text2,
        characterName: normalizeText(_0x29d7c6?.name) || "目标人物" + (_0x22d42f + 1),
        appearanceName: normalizeText(payload?.name),
        imageRef: normalizeText(payload?.imageUrl || payload?.imageRef || payload?.url),
        prompt: normalizeText(payload?.prompt || _0x29d7c6?.description),
        imageWidth: Math.max(0, Number(payload?.imageWidth || payload?.naturalWidth || payload?.originalWidth || payload?.width) || 0),
        imageHeight: Math.max(0, Number(payload?.imageHeight || payload?.naturalHeight || payload?.originalHeight || payload?.height) || 0)
      });
    });
  });
  return _0xf9459a;
}
function appendAssetStage(_0x30e411, _0x55139f, _0x51167b, _0x58072a) {
  const _0x2ca9e1 = PERSON_REPLACEMENT_CANVAS_NODE_SIZES["comment-note"];
  const _0x277a80 = [];
  for (let _0x567b11 = 0; _0x567b11 < _0x58072a.length; _0x567b11 += ASSET_COLUMNS) {
    const _0xb2944f = _0x58072a.slice(_0x567b11, _0x567b11 + ASSET_COLUMNS);
    const _0x393a96 = _0xb2944f.map(_0x436736 => ({
      appearance: _0x436736,
      geometry: resolveAppearanceImageCanvasGeometry(_0x436736)
    }));
    _0x277a80.push({
      items: _0x393a96,
      width: _0x393a96.reduce((_0x4a48ac, _0x5e6271, _0x16c276) => _0x4a48ac + _0x5e6271.geometry.width + (_0x16c276 > 0 ? NODE_GAP : 0), 0),
      height: Math.max(..._0x393a96.map(_0x5bc0ad => _0x5bc0ad.geometry.height))
    });
  }
  _0x30e411.push(createPlanEntry("stage:assets:annotation", buildStageAnnotationNodeData({
    project: _0x55139f,
    stage: "assets",
    title: "阶段 1 · 人物素材",
    content: "人物素材及形象参考图。",
    isProjectAnchor: true
  }), {
    x: 0,
    y: _0x51167b
  }));
  const _0x1f91ce = _0x51167b + _0x2ca9e1.height + NODE_GAP;
  let _0x7f92e9 = 0;
  _0x277a80.forEach(_0x3ba2e9 => {
    let _0x5ac1bd = 0;
    _0x3ba2e9.items.forEach(({
      appearance: _0x151568,
      geometry: _0xa29097
    }) => {
      _0x30e411.push(createPlanEntry(_0x151568.key, applyImageCanvasGeometry(buildPersonReplacementImageCanvasNodeData({
        project: _0x55139f,
        imageRef: _0x151568.imageRef,
        name: [_0x151568.characterName, _0x151568.appearanceName].filter(Boolean).join(" · "),
        prompt: _0x151568.prompt,
        model: _0x55139f.settings?.characterImageModelId,
        provider: _0x55139f.settings?.characterImageProvider,
        providerProfileId: _0x55139f.settings?.characterImageProviderProfileId,
        providerProfileIdByModel: _0x55139f.settings?.characterImageProviderProfileIdByModel,
        generationParams: _0x55139f.settings?.characterImageGenerationParams,
        allowEmpty: true,
        binding: {
          characterId: _0x151568.characterId,
          appearanceId: _0x151568.appearanceId,
          kind: "character-image",
          canvasScope: PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT
        }
      }), _0xa29097), {
        x: _0x5ac1bd,
        y: _0x1f91ce + _0x7f92e9
      }, {
        width: _0xa29097.width,
        height: _0xa29097.height
      }));
      _0x5ac1bd += _0xa29097.width + NODE_GAP;
    });
    _0x7f92e9 += _0x3ba2e9.height + NODE_GAP;
  });
  if (_0x277a80.length) {
    return _0x1f91ce + _0x7f92e9 - NODE_GAP;
  } else {
    return _0x51167b + _0x2ca9e1.height;
  }
}
function buildShotPromptPackage(_0x5298fe, _0x3fd167) {
  const personReplacementPromptPackage = buildPersonReplacementPromptPackage({
    project: _0x5298fe,
    shot: _0x3fd167
  });
  if (personReplacementPromptPackage.promptMode === PERSON_REPLACEMENT_PROMPT_MODE_TEST && !isPersonReplacementTestModeAvailable()) {
    throw new Error("测试模式仅限开发者，请切回其他替换模式后加入画布。");
  }
  const _0x4fc5f7 = globalThis.document?.createElement ? _0x3fd167 : {
    ..._0x3fd167,
    imagePrompt: normalizePromptDisplayText(_0x3fd167?.imagePrompt)
  };
  const _0x52d7e5 = createPersonReplacementImagePromptRequestResolver()({
    project: _0x5298fe,
    shot: _0x4fc5f7,
    promptPackage: personReplacementPromptPackage
  });
  return {
    ...personReplacementPromptPackage,
    prompt: _0x52d7e5.requestPrompt,
    referenceImages: [...personReplacementPromptPackage.referenceImages, ..._0x52d7e5.promptAssetRefs.map((_0xc94f95, _0x45c034) => ({
      ref: _0xc94f95.url,
      role: "prompt-reference",
      slot: personReplacementPromptPackage.referenceImages.length + _0x45c034 + 1
    }))]
  };
}
function resolveAssetKeyForReference(_0x20f5c9, _0x3a961b) {
  const text = normalizeText(_0x20f5c9?.targetCharacterId);
  const text2 = normalizeText(_0x20f5c9?.targetAppearanceId);
  const _0x537b9d = _0x3a961b.find(_0x391cc6 => _0x391cc6.characterId === text && (!text2 || _0x391cc6.appearanceId === text2));
  if (_0x537b9d) {
    return _0x537b9d.key;
  }
  const text3 = normalizeText(_0x20f5c9?.ref);
  return _0x3a961b.find(_0x1a31b4 => _0x1a31b4.imageRef === text3)?.key || "";
}
function appendImageReplacementStage(_0x4a37cb, _0x744769, _0x576845, _0x56fbff) {
  const _0x46306d = PERSON_REPLACEMENT_CANVAS_NODE_SIZES["comment-note"];
  const _0x49f83e = PERSON_REPLACEMENT_CANVAS_NODE_SIZES["source-text"];
  _0x4a37cb.push(createPlanEntry("stage:image:annotation", buildStageAnnotationNodeData({
    project: _0x744769,
    stage: "image",
    title: "阶段 2 · 图像替换",
    content: "关键帧、人物素材和提示词共同连到替换结果图。"
  }), {
    x: 0,
    y: _0x576845
  }));
  let _0x4092ca = _0x576845 + _0x46306d.height + NODE_GAP;
  normalizeList(_0x744769.shots).forEach((_0x1555ee, _0x420f6e) => {
    const text2 = normalizeText(_0x1555ee?.id) || "shot-" + (_0x420f6e + 1);
    const sequence = formatSequence(_0x420f6e);
    const shotPromptPackage = buildShotPromptPackage(_0x744769, _0x1555ee);
    const _0x1385eb = [];
    let _0x563035 = 0;
    const shotImageCanvasGeometry = resolveShotImageCanvasGeometry(_0x1555ee);
    const text = normalizeText(shotPromptPackage.referenceImages[0]?.ref || _0x1555ee?.keyframeRef);
    if (text) {
      const _0x2ee4b7 = "shot:" + text2 + ":keyframe";
      _0x4a37cb.push(createPlanEntry(_0x2ee4b7, applyImageCanvasGeometry(buildPersonReplacementImageCanvasNodeData({
        project: _0x744769,
        imageRef: text,
        name: "镜头片段" + sequence + " · 关键帧",
        type: "source-image",
        binding: {
          shotId: text2,
          kind: "source-keyframe",
          ...(shotPromptPackage.annotatedSource ? {
            annotatedSource: shotPromptPackage.annotatedSource
          } : {}),
          canvasScope: PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT
        }
      }), shotImageCanvasGeometry, {
        source: true
      }), {
        x: _0x563035,
        y: _0x4092ca
      }, {
        width: shotImageCanvasGeometry.width,
        height: shotImageCanvasGeometry.height
      }));
      _0x1385eb.push(_0x2ee4b7);
      _0x563035 += shotImageCanvasGeometry.width + NODE_GAP;
    }
    for (const _0x3652bf of normalizeList(shotPromptPackage.referenceImages).filter(_0x4c15a0 => _0x4c15a0.role !== "source-keyframe")) {
      const assetKeyForReference = resolveAssetKeyForReference(_0x3652bf, _0x56fbff);
      if (assetKeyForReference) {
        if (!_0x1385eb.includes(assetKeyForReference)) {
          _0x1385eb.push(assetKeyForReference);
        }
        continue;
      }
      const _0x284127 = _0x3652bf.role === "person-location-guide";
      const _0x1aabbd = _0x284127 ? "shot:" + text2 + ":location-guide" : "shot:" + text2 + ":reference:" + _0x3652bf.slot;
      _0x4a37cb.push(createPlanEntry(_0x1aabbd, applyImageCanvasGeometry(buildPersonReplacementImageCanvasNodeData({
        project: _0x744769,
        imageRef: _0x3652bf.ref,
        name: "镜头片段" + sequence + " · 图" + _0x3652bf.slot,
        type: "source-image",
        allowInlineSvg: _0x284127,
        binding: {
          shotId: text2,
          kind: _0x3652bf.role,
          ...(_0x284127 ? {
            locationGuide: shotPromptPackage.locationGuide
          } : {}),
          canvasScope: PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT
        }
      }), shotImageCanvasGeometry, {
        source: true
      }), {
        x: _0x563035,
        y: _0x4092ca
      }, {
        width: shotImageCanvasGeometry.width,
        height: shotImageCanvasGeometry.height
      }));
      _0x1385eb.push(_0x1aabbd);
      _0x563035 += shotImageCanvasGeometry.width + NODE_GAP;
    }
    const prompt = shotPromptPackage.prompt;
    const _0x3c9210 = "shot:" + text2 + ":prompt";
    _0x4a37cb.push(createPlanEntry(_0x3c9210, {
      type: "source-text",
      name: "镜头片段" + sequence + " · 图像替换提示词",
      content: prompt,
      personReplacementBinding: buildBinding(_0x744769, {
        shotId: text2,
        kind: "image-prompt",
        canvasScope: PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT
      })
    }, {
      x: _0x563035,
      y: _0x4092ca
    }));
    _0x1385eb.push(_0x3c9210);
    _0x563035 += _0x49f83e.width + NODE_GAP;
    _0x4a37cb.push(createPlanEntry("shot:" + text2 + ":replacement-image", applyImageCanvasGeometry(buildPersonReplacementImageCanvasNodeData({
      project: _0x744769,
      imageRef: _0x1555ee?.replacementImageRef,
      results: getPersonReplacementImageResults(_0x1555ee),
      activeIndex: _0x1555ee?.replacementImage?.activeIndex,
      name: "镜头片段" + sequence + " · 替换结果图",
      prompt: "",
      model: _0x744769.settings?.replacementImageModelId,
      provider: _0x744769.settings?.replacementImageProvider,
      providerProfileId: _0x744769.settings?.replacementImageProviderProfileId,
      providerProfileIdByModel: _0x744769.settings?.replacementImageProviderProfileIdByModel,
      generationParams: _0x744769.settings?.replacementImageGenerationParams,
      allowEmpty: true,
      binding: {
        shotId: text2,
        kind: "replacement-image",
        canvasScope: PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT
      }
    }), shotImageCanvasGeometry), {
      x: _0x563035,
      y: _0x4092ca
    }, {
      width: shotImageCanvasGeometry.width,
      height: shotImageCanvasGeometry.height,
      inputKeys: _0x1385eb
    }));
    _0x4092ca += Math.max(shotImageCanvasGeometry.height, _0x49f83e.height) + SECTION_GAP;
  });
  return Math.max(_0x576845 + _0x46306d.height, _0x4092ca - SECTION_GAP);
}
function appendVideoReplacementStage(_0x4efde6, _0x1571d4, _0x1d0dc4) {
  const _0x3c1f33 = PERSON_REPLACEMENT_CANVAS_NODE_SIZES["comment-note"];
  _0x4efde6.push(createPlanEntry("stage:video:annotation", buildStageAnnotationNodeData({
    project: _0x1571d4,
    stage: "video",
    title: "阶段 3 · 视频替换",
    content: "原视频片段与替换结果图共同连到替换视频。"
  }), {
    x: 0,
    y: _0x1d0dc4
  }));
  let _0x10cbe9 = _0x1d0dc4 + _0x3c1f33.height + NODE_GAP;
  normalizeList(_0x1571d4.shots).forEach((_0x1d41ed, _0x9f8007) => {
    const text = normalizeText(_0x1d41ed?.id) || "shot-" + (_0x9f8007 + 1);
    const sequence = formatSequence(_0x9f8007);
    const _0x305136 = [];
    let _0xfd8231 = 0;
    const shotVideoCanvasGeometry = resolveShotVideoCanvasGeometry(_0x1d41ed);
    const personReplacementVideoSourceRef = resolvePersonReplacementVideoSourceRef(_0x1d41ed) || normalizeText(_0x1d41ed?.sourceVideoRef);
    if (personReplacementVideoSourceRef) {
      const _0xd0aacf = "shot:" + text + ":original-video";
      _0x4efde6.push(createPlanEntry(_0xd0aacf, applyVideoCanvasGeometry(buildPersonReplacementVideoCanvasNodeData({
        project: _0x1571d4,
        videoRef: personReplacementVideoSourceRef,
        name: "镜头片段" + sequence + " · 原视频",
        type: "source-video",
        binding: {
          shotId: text,
          kind: "original-video",
          canvasScope: PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT
        }
      }), shotVideoCanvasGeometry), {
        x: _0xfd8231,
        y: _0x10cbe9
      }, {
        width: shotVideoCanvasGeometry.width,
        height: shotVideoCanvasGeometry.height
      }));
      _0x305136.push(_0xd0aacf);
      _0xfd8231 += shotVideoCanvasGeometry.width + NODE_GAP;
    }
    const _0x45a8c2 = "shot:" + text + ":replacement-image";
    _0x305136.push(_0x45a8c2);
    _0x4efde6.push(createPlanEntry("shot:" + text + ":replacement-video", applyVideoCanvasGeometry(buildPersonReplacementVideoCanvasNodeData({
      project: _0x1571d4,
      videoRef: _0x1d41ed?.resultVideoRef,
      results: getPersonReplacementVideoResults(_0x1d41ed),
      activeIndex: _0x1d41ed?.replacementVideo?.activeIndex,
      name: "镜头片段" + sequence + " · 替换视频",
      prompt: _0x1d41ed?.videoPrompt,
      model: _0x1571d4.settings?.replacementModelId,
      providerProfileId: _0x1571d4.settings?.replacementVideoProviderProfileId,
      providerProfileIdByModel: _0x1571d4.settings?.replacementVideoProviderProfileIdByModel,
      generationParams: _0x1571d4.settings?.replacementVideoGenerationParams,
      allowEmpty: true,
      binding: {
        shotId: text,
        kind: "replacement-video",
        canvasScope: PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT
      }
    }), shotVideoCanvasGeometry), {
      x: _0xfd8231,
      y: _0x10cbe9
    }, {
      width: shotVideoCanvasGeometry.width,
      height: shotVideoCanvasGeometry.height,
      inputKeys: _0x305136
    }));
    _0x10cbe9 += shotVideoCanvasGeometry.height + SECTION_GAP;
  });
  return Math.max(_0x1d0dc4 + _0x3c1f33.height, _0x10cbe9 - SECTION_GAP);
}
function getVoiceSegments(_0x1c4080 = {}) {
  const _0x5019f0 = [];
  Object.entries(asObject(_0x1c4080.audio?.voiceStudioState)).forEach(([_0xba9e75, _0xa688c7]) => {
    normalizeList(_0xa688c7?.audioVoiceAnalysis?.segments).forEach((_0x57d82d, _0x3ce12b) => {
      _0x5019f0.push({
        ...asObject(_0x57d82d),
        sourceId: normalizeText(_0xba9e75) || "source",
        segmentId: normalizeText(_0x57d82d?.id) || "segment-" + (_0x3ce12b + 1)
      });
    });
  });
  return _0x5019f0;
}
function appendVoiceReplacementStage(_0x309e4c, _0x48fb03, _0x2c760b) {
  const _0x3ffaf5 = PERSON_REPLACEMENT_CANVAS_NODE_SIZES["comment-note"];
  const _0x4110c0 = PERSON_REPLACEMENT_CANVAS_NODE_SIZES["ai-audio"];
  _0x309e4c.push(createPlanEntry("stage:voice:annotation", buildStageAnnotationNodeData({
    project: _0x48fb03,
    stage: "voice",
    title: "阶段 4 · 声音克隆",
    content: "使用源音频时，源音频连到替换音频；使用参考音频时，原音频与参考音频共同连到替换音频。总合成音频独立展示。"
  }), {
    x: 0,
    y: _0x2c760b
  }));
  const _0x27aa4f = _0x2c760b + _0x3ffaf5.height + NODE_GAP;
  let _0x3cf89c = _0x27aa4f;
  let _0xd4ca75 = _0x2c760b + _0x3ffaf5.height;
  let _0x10d003 = 0;
  getVoiceSegments(_0x48fb03).forEach((_0x6510bc, _0x3c2594) => {
    const text = normalizeText(_0x6510bc.sourceId);
    const text2 = normalizeText(_0x6510bc.segmentId);
    const sequence = formatSequence(_0x3c2594);
    const _0x128c56 = [];
    let _0x8d27da = 0;
    const text3 = normalizeText(_0x6510bc.sourceAudioLocalPath || _0x6510bc.sourceAudioUrl);
    if (text3) {
      const _0x459941 = "voice:" + text + ":" + text2 + ":source-audio";
      _0x309e4c.push(createPlanEntry(_0x459941, buildPersonReplacementSourceAudioNodeData({
        project: _0x48fb03,
        audioRef: text3,
        name: "声音片段" + sequence + " · 原音频片段",
        binding: {
          sourceId: text,
          segmentId: text2,
          kind: "source-audio-segment",
          canvasScope: PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT
        }
      }), {
        x: _0x8d27da,
        y: _0x3cf89c
      }));
      _0x128c56.push(_0x459941);
      _0x8d27da += _0x4110c0.width + NODE_GAP;
    }
    const text4 = normalizeText(_0x6510bc.voiceRefAudioLocalPath || _0x6510bc.voiceRefAudioUrl);
    if (text4) {
      const _0x2bb85c = "voice:" + text + ":" + text2 + ":reference-audio";
      _0x309e4c.push(createPlanEntry(_0x2bb85c, buildPersonReplacementSourceAudioNodeData({
        project: _0x48fb03,
        audioRef: text4,
        name: normalizeText(_0x6510bc.voiceRefName) || "声音片段" + sequence + " · 参考音频",
        binding: {
          sourceId: text,
          segmentId: text2,
          kind: "reference-audio",
          canvasScope: PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT
        }
      }), {
        x: _0x8d27da,
        y: _0x3cf89c
      }));
      _0x128c56.push(_0x2bb85c);
      _0x8d27da += _0x4110c0.width + NODE_GAP;
    }
    const _0x432e65 = "voice:" + text + ":" + text2 + ":replacement-audio";
    _0x309e4c.push(createPlanEntry(_0x432e65, buildPersonReplacementAudioCanvasNodeData({
      project: _0x48fb03,
      audioRef: _0x6510bc.convertedAudioLocalPath || _0x6510bc.convertedAudioUrl,
      name: "声音片段" + sequence + " · 替换音频",
      prompt: _0x6510bc.targetText || _0x6510bc.sourceText,
      model: _0x6510bc.voiceModelId,
      allowEmpty: true,
      binding: {
        sourceId: text,
        segmentId: text2,
        kind: "replacement-audio-segment",
        canvasScope: PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT
      }
    }), {
      x: _0x8d27da,
      y: _0x3cf89c
    }, {
      inputKeys: _0x128c56
    }));
    _0x10d003 = Math.max(_0x10d003, _0x8d27da + _0x4110c0.width);
    _0xd4ca75 = Math.max(_0xd4ca75, _0x3cf89c + _0x4110c0.height);
    _0x3cf89c += _0x4110c0.height + SECTION_GAP;
  });
  const text = normalizeText(_0x48fb03.audio?.replacementAudioRef);
  if (text) {
    const _0x5ad721 = _0x10d003 ? _0x10d003 + NODE_GAP : 0;
    _0x309e4c.push(createPlanEntry("voice:timeline", buildPersonReplacementSourceAudioNodeData({
      project: _0x48fb03,
      audioRef: text,
      name: "替换音频 · 总合成音频",
      binding: {
        kind: "replacement-audio-timeline",
        canvasScope: PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT
      }
    }), {
      x: _0x5ad721,
      y: _0x27aa4f
    }));
    _0xd4ca75 = Math.max(_0xd4ca75, _0x27aa4f + _0x4110c0.height);
  }
  return _0xd4ca75;
}
function appendCompositeStage(_0x3dd4f1, _0x7cc246, _0x57498a) {
  const _0x14f8f5 = PERSON_REPLACEMENT_CANVAS_NODE_SIZES["comment-note"];
  const _0x2049b3 = PERSON_REPLACEMENT_CANVAS_NODE_SIZES["source-video"];
  _0x3dd4f1.push(createPlanEntry("stage:composite:annotation", buildStageAnnotationNodeData({
    project: _0x7cc246,
    stage: "composite",
    title: "阶段 5 · 最终合成对比",
    content: "原视频与最终替换视频用于效果对比。"
  }), {
    x: 0,
    y: _0x57498a
  }));
  const _0xc9713c = _0x57498a + _0x14f8f5.height + NODE_GAP;
  let _0x247386 = 0;
  const list = normalizeList(_0x7cc246.sources);
  const index = list.findIndex(_0x167c39 => normalizeText(_0x167c39?.videoRef));
  if (index >= 0) {
    const _0xeb160b = list[index];
    const text = normalizeText(_0xeb160b.videoRef);
    const text2 = normalizeText(_0xeb160b?.id) || "source-" + (index + 1);
    _0x3dd4f1.push(createPlanEntry("project:source:" + text2 + ":comparison-video", buildPersonReplacementVideoCanvasNodeData({
      project: _0x7cc246,
      videoRef: text,
      name: "原视频 · 对比",
      type: "source-video",
      binding: {
        sourceId: text2,
        kind: "comparison-source-video",
        canvasScope: PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT
      }
    }), {
      x: _0x247386 * (_0x2049b3.width + NODE_GAP),
      y: _0xc9713c
    }));
    _0x247386 += 1;
  }
  const text = normalizeText(_0x7cc246.output?.finalVideoRef || _0x7cc246.output?.visualMasterRef);
  if (text) {
    _0x3dd4f1.push(createPlanEntry("project:composite-output", buildPersonReplacementVideoCanvasNodeData({
      project: _0x7cc246,
      videoRef: text,
      name: (normalizeText(_0x7cc246.title) || "人物替换项目") + " · 最终替换视频",
      type: "source-video",
      binding: {
        kind: "composite-output",
        canvasScope: PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT
      }
    }), {
      x: _0x247386 * (_0x2049b3.width + NODE_GAP),
      y: _0xc9713c
    }));
  }
  return _0xc9713c + _0x2049b3.height;
}
export function buildPersonReplacementOutputCanvasNodeData({
  project = {},
  videoRef = ""
} = {}) {
  return buildPersonReplacementVideoCanvasNodeData({
    project: project,
    videoRef: videoRef,
    name: (normalizeText(project.title) || "人物替换项目") + " · 合成视频",
    type: "source-video",
    binding: {
      kind: "composite-output",
      canvasScope: PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT
    }
  });
}
function buildReplacementClipPlan(_0x451105, _0x74cca2) {
  const _0xe9e051 = [];
  let _0x159630 = 0;
  normalizeList(_0x451105.shots).forEach((_0x1517ce, _0x43a1ca) => {
    const text = normalizeText(_0x1517ce?.resultVideoRef);
    if (!text) {
      return;
    }
    const text2 = normalizeText(_0x1517ce?.id) || "shot-" + (_0x43a1ca + 1);
    const shotVideoCanvasGeometry = resolveShotVideoCanvasGeometry(_0x1517ce);
    _0xe9e051.push(createPlanEntry("shot:" + text2 + ":replacement-video", applyVideoCanvasGeometry(buildPersonReplacementVideoCanvasNodeData({
      project: _0x451105,
      videoRef: text,
      name: "镜头片段" + formatSequence(_0x43a1ca) + " · 替换视频",
      results: getPersonReplacementVideoResults(_0x1517ce),
      activeIndex: _0x1517ce?.replacementVideo?.activeIndex,
      binding: {
        shotId: text2,
        kind: "replacement-video",
        canvasScope: _0x74cca2
      }
    }), shotVideoCanvasGeometry), {
      x: _0x159630,
      y: 0
    }, {
      width: shotVideoCanvasGeometry.width,
      height: shotVideoCanvasGeometry.height
    }));
    _0x159630 += shotVideoCanvasGeometry.width + NODE_GAP;
  });
  return _0xe9e051;
}
function getPlanBounds(_0x24d03c) {
  const list = normalizeList(_0x24d03c);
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
  const _0x4e5610 = Math.min(...list.map(_0x459a37 => _0x459a37.position.x));
  const _0x48165f = Math.min(...list.map(_0x2ab7e4 => _0x2ab7e4.position.y));
  const _0x6cec0d = Math.max(...list.map(node => node.position.x + node.width));
  const _0xe3ddde = Math.max(...list.map(node => node.position.y + node.height));
  return {
    left: _0x4e5610,
    top: _0x48165f,
    right: _0x6cec0d,
    bottom: _0xe3ddde,
    width: _0x6cec0d - _0x4e5610,
    height: _0xe3ddde - _0x48165f
  };
}
function wrapStageEntriesInGroup({
  entries: _0xb16a0f,
  project: _0x10e369,
  stage: _0x54225f,
  name: _0x2dd5b2,
  canvasScope = PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT
} = {}) {
  const _0x3decb6 = normalizeList(_0xb16a0f).filter(_0x4d866e => _0x4d866e.type !== "group");
  if (!_0x3decb6.length) {
    return [];
  }
  const _0x116d2b = "stage:" + normalizeText(_0x54225f) + ":group";
  const groupNodeBounds = calculateGroupNodeBounds(_0x3decb6.map(node => ({
    x: node.position.x,
    y: node.position.y,
    width: node.width,
    height: node.height
  })));
  const planEntry = createPlanEntry(_0x116d2b, {
    type: "group",
    name: normalizeText(_0x2dd5b2),
    color: STAGE_GROUP_COLORS[normalizeText(_0x54225f)] || "var(--indigo)",
    width: groupNodeBounds.width,
    height: groupNodeBounds.height,
    personReplacementBinding: buildBinding(_0x10e369, {
      kind: "stage-group",
      stage: normalizeText(_0x54225f),
      canvasScope: canvasScope
    })
  }, {
    x: groupNodeBounds.x,
    y: groupNodeBounds.y
  }, {
    width: groupNodeBounds.width,
    height: groupNodeBounds.height
  });
  return [planEntry, ..._0x3decb6.map(_0x3c56e6 => ({
    ..._0x3c56e6,
    parentKey: _0x116d2b
  }))];
}
function appendHorizontalStage(_0x33baf7, _0x325eba, _0x2498f2) {
  const planBounds = getPlanBounds(_0x325eba);
  const _0x26ab6e = _0x2498f2 - planBounds.left;
  const _0x1613bb = -planBounds.top;
  _0x33baf7.push(..._0x325eba.map(_0x543db3 => ({
    ..._0x543db3,
    position: {
      x: _0x543db3.position.x + _0x26ab6e,
      y: _0x543db3.position.y + _0x1613bb
    }
  })));
  return _0x2498f2 + planBounds.width + STAGE_GAP;
}
function buildProjectCanvasPlan(_0x2c778b) {
  const _0x1e5233 = [];
  const characterAppearanceRecords = getCharacterAppearanceRecords(_0x2c778b);
  const workspaceStep = normalizeWorkspaceStep(_0x2c778b);
  let _0x45b669 = 0;
  const _0x193402 = ({
    stage: _0x2a2cc9,
    name: _0x587388,
    buildStage: _0x42d519
  }) => {
    const _0x18d017 = [];
    _0x42d519(_0x18d017);
    const _0x5c474b = wrapStageEntriesInGroup({
      entries: _0x18d017,
      project: _0x2c778b,
      stage: _0x2a2cc9,
      name: _0x587388
    });
    _0x45b669 = appendHorizontalStage(_0x1e5233, _0x5c474b, _0x45b669);
  };
  _0x193402({
    stage: "assets",
    name: "阶段 1 · 素材设定",
    buildStage: _0x37384c => {
      appendAssetStage(_0x37384c, _0x2c778b, 0, characterAppearanceRecords);
    }
  });
  if (workspaceStep >= 2) {
    _0x193402({
      stage: "image",
      name: "阶段 2 · 图像替换",
      buildStage: _0x5eded6 => {
        appendImageReplacementStage(_0x5eded6, _0x2c778b, 0, characterAppearanceRecords);
      }
    });
  }
  if (workspaceStep >= 3) {
    _0x193402({
      stage: "video",
      name: "阶段 3 · 视频替换",
      buildStage: _0x3d8e9e => {
        appendVideoReplacementStage(_0x3d8e9e, _0x2c778b, 0);
      }
    });
  }
  if (workspaceStep >= 4) {
    _0x193402({
      stage: "voice",
      name: "阶段 4 · 声音克隆",
      buildStage: _0x244290 => {
        appendVoiceReplacementStage(_0x244290, _0x2c778b, 0);
      }
    });
  }
  if (workspaceStep >= 5) {
    _0x193402({
      stage: "composite",
      name: "阶段 5 · 合成视频",
      buildStage: _0x4546c6 => {
        appendCompositeStage(_0x4546c6, _0x2c778b, 0);
      }
    });
  }
  return _0x1e5233;
}
function clonePlanEntryForScope(_0x5c89ff, _0x3af52f, _0x37071b) {
  const _0x27c3bc = asObject(_0x5c89ff.data?.personReplacementBinding);
  const _0x36211b = normalizeList(_0x5c89ff.inputKeys).map(normalizeText).filter(_0x573c62 => _0x37071b.has(_0x573c62));
  const text = normalizeText(_0x5c89ff.parentKey);
  const _0x22bef8 = {
    ..._0x5c89ff,
    data: {
      ..._0x5c89ff.data,
      personReplacementBinding: {
        ..._0x27c3bc,
        canvasScope: _0x3af52f
      }
    }
  };
  delete _0x22bef8.inputKeys;
  delete _0x22bef8.parentKey;
  if (_0x36211b.length) {
    _0x22bef8.inputKeys = _0x36211b;
  }
  if (text && _0x37071b.has(text)) {
    _0x22bef8.parentKey = text;
  }
  return _0x22bef8;
}
function normalizePlanOrigin(_0x4bd3a8) {
  const _0x428b43 = Math.min(..._0x4bd3a8.map(_0x3645b7 => Number(_0x3645b7.position?.x) || 0));
  const _0x239c72 = Math.min(..._0x4bd3a8.map(_0x349fcc => Number(_0x349fcc.position?.y) || 0));
  return _0x4bd3a8.map(_0x126e02 => ({
    ..._0x126e02,
    position: {
      x: (Number(_0x126e02.position?.x) || 0) - _0x428b43,
      y: (Number(_0x126e02.position?.y) || 0) - _0x239c72
    }
  }));
}
function reflowCurrentVideoPlan(_0x27b734, _0x1e04da) {
  const _0x45e31d = _0x27b734.find(_0x54fe82 => _0x54fe82.key === "stage:video:annotation");
  const map = new Map(_0x27b734.map(_0x5a72c3 => [_0x5a72c3.key, _0x5a72c3]));
  let _0x28016e = PERSON_REPLACEMENT_CANVAS_NODE_SIZES["comment-note"].height + NODE_GAP;
  const _0x9df79a = _0x45e31d ? [{
    ..._0x45e31d,
    position: {
      x: 0,
      y: 0
    },
    parentKey: ""
  }] : [];
  normalizeList(_0x1e04da.shots).forEach((_0x26fa90, _0x1894cc) => {
    const text = normalizeText(_0x26fa90?.id) || "shot-" + (_0x1894cc + 1);
    const _0x3682f9 = map.get("shot:" + text + ":original-video");
    const _0x110921 = map.get("shot:" + text + ":replacement-image");
    const _0xdb4c73 = map.get("shot:" + text + ":replacement-video");
    let _0x14f424 = 0;
    let _0x55ae4b = Math.max(Number(_0x110921?.height) || 0, Number(_0x3682f9?.height) || 0, Number(_0xdb4c73?.height) || 0, PERSON_REPLACEMENT_CANVAS_NODE_SIZES["ai-video"].height);
    if (_0x110921) {
      _0x9df79a.push({
        ..._0x110921,
        position: {
          x: _0x14f424,
          y: _0x28016e
        },
        parentKey: ""
      });
      _0x14f424 += _0x110921.width + NODE_GAP;
      _0x55ae4b = Math.max(_0x55ae4b, _0x110921.height);
    }
    if (_0x3682f9) {
      _0x9df79a.push({
        ..._0x3682f9,
        position: {
          x: _0x14f424,
          y: _0x28016e
        },
        parentKey: ""
      });
      _0x14f424 += _0x3682f9.width + NODE_GAP;
    }
    if (_0xdb4c73) {
      _0x9df79a.push({
        ..._0xdb4c73,
        position: {
          x: _0x14f424,
          y: _0x28016e
        },
        parentKey: ""
      });
    }
    _0x28016e += _0x55ae4b + SECTION_GAP;
  });
  return normalizePlanOrigin(wrapStageEntriesInGroup({
    entries: _0x9df79a,
    project: _0x1e04da,
    stage: "video",
    name: "阶段 3 · 视频替换",
    canvasScope: PERSON_REPLACEMENT_CANVAS_SCOPES.CLIPS
  }));
}
function buildCurrentInterfacePlan(_0x471448) {
  const workspaceStep = normalizeWorkspaceStep(_0x471448);
  const projectCanvasPlan = buildProjectCanvasPlan(_0x471448);
  const _0x5e2c1f = _0x5a587a => {
    if (workspaceStep === 1) {
      return _0x5a587a.key.startsWith("stage:assets:") || _0x5a587a.key.startsWith("asset:");
    }
    if (workspaceStep === 2) {
      return _0x5a587a.key.startsWith("stage:assets:") || _0x5a587a.key.startsWith("asset:") || _0x5a587a.key.startsWith("stage:image:") || /^shot:[^:]+:(?:keyframe|location-guide|prompt|replacement-image)$/.test(_0x5a587a.key);
    }
    if (workspaceStep === 3) {
      return _0x5a587a.key.startsWith("stage:video:") || /^shot:[^:]+:(?:replacement-image|original-video|replacement-video)$/.test(_0x5a587a.key);
    }
    if (workspaceStep === 4) {
      return _0x5a587a.key.startsWith("stage:voice:") || _0x5a587a.key.startsWith("voice:");
    }
    return false;
  };
  const _0x3bca49 = projectCanvasPlan.filter(_0x5e2c1f);
  const set = new Set(_0x3bca49.map(_0x2a473d => _0x2a473d.key));
  const _0x1b586a = _0x3bca49.map(_0x3c5f90 => clonePlanEntryForScope(_0x3c5f90, PERSON_REPLACEMENT_CANVAS_SCOPES.CLIPS, set));
  if (workspaceStep === 3) {
    return reflowCurrentVideoPlan(_0x1b586a, _0x471448);
  } else {
    return normalizePlanOrigin(_0x1b586a);
  }
}
export function buildPersonReplacementCanvasPlan({
  project = {},
  scope = PERSON_REPLACEMENT_CANVAS_SCOPES.CLIPS
} = {}) {
  const scope2 = normalizeScope(scope);
  if (scope2 === PERSON_REPLACEMENT_CANVAS_SCOPES.CLIPS) {
    if (normalizeWorkspaceStep(project) < 5) {
      return buildCurrentInterfacePlan(project);
    } else {
      return buildReplacementClipPlan(project, scope2);
    }
  }
  return buildProjectCanvasPlan(project);
}
function buildPlanLayout(_0x3319ba = []) {
  return Object.fromEntries(normalizeList(_0x3319ba).map(node => [node.key, {
    x: Number(node.position?.x) || 0,
    y: Number(node.position?.y) || 0,
    width: Number(node.width) || 0,
    height: Number(node.height) || 0
  }]));
}
function hasSameGeometry(node = {}, node2 = {}) {
  return Number(node.x) === Number(node2.x) && Number(node.y) === Number(node2.y) && Number(node.width) === Number(node2.width) && Number(node.height) === Number(node2.height);
}
async function shouldReflowManagedNodes({
  plan = [],
  planLayout = {},
  previousBinding = {},
  adapter: _0x111e3d,
  canvasId = ""
} = {}) {
  const _0x389f4b = asObject(previousBinding.nodes);
  const _0x340b3e = plan.map(_0x2e2c56 => _0x2e2c56.key);
  const _0x418c20 = Object.keys(_0x389f4b);
  if (_0x340b3e.length !== _0x418c20.length || _0x340b3e.some(_0x51de38 => !normalizeText(_0x389f4b[_0x51de38])) || _0x418c20.some(_0xd95d21 => !(_0xd95d21 in planLayout))) {
    return true;
  }
  const _0x5388ac = asObject(previousBinding.layout);
  if (Object.keys(_0x5388ac).length) {
    return _0x340b3e.some(_0x3248cc => !hasSameGeometry(asObject(_0x5388ac[_0x3248cc]), asObject(planLayout[_0x3248cc])));
  }
  if (typeof _0x111e3d?.getNode !== "function") {
    return false;
  }
  for (const _0xbd8759 of plan) {
    const text = normalizeText(_0x389f4b[_0xbd8759.key]);
    if (!text || !(await _0x111e3d.nodeExists(text, canvasId))) {
      return true;
    }
    const node = await _0x111e3d.getNode(text, canvasId);
    if (Number(node?.width) !== Number(_0xbd8759.width) || Number(node?.height) !== Number(_0xbd8759.height)) {
      return true;
    }
  }
  return true;
}
async function rollbackCanvasMutation({
  adapter: _0x38f451,
  canvasId = "",
  reused = false,
  mutationSnapshot: _0x2c75fe
} = {}) {
  if (!reused && typeof _0x38f451?.deleteCanvas === "function") {
    try {
      const _0x4509b6 = await _0x38f451.deleteCanvas(canvasId, {
        skipDirtyConfirm: true
      });
      if (_0x4509b6 !== false) {
        return true;
      }
    } catch {}
  }
  if (typeof _0x38f451?.restoreMutationSnapshot === "function" && _0x2c75fe) {
    try {
      return (await _0x38f451.restoreMutationSnapshot(_0x2c75fe, {
        canvasId: canvasId
      })) !== false;
    } catch {}
  }
  return false;
}
export async function syncPersonReplacementCanvas({
  project = {},
  scope = PERSON_REPLACEMENT_CANVAS_SCOPES.CLIPS,
  adapter: _0x557913,
  saveOutputBlob = null,
  createLocationGuide: _0x441452
} = {}) {
  const _0x1928dd = ["canvasExists", "switchCanvas", "createCanvas", "nodeExists", "createNode", "updateNode"];
  if (_0x1928dd.some(_0xd66f73 => typeof _0x557913?.[_0xd66f73] !== "function")) {
    throw new Error("人物替换画布适配器不完整");
  }
  const scope2 = normalizeScope(scope);
  const workspaceStep = normalizeWorkspaceStep(project);
  const _0x32458e = scope2 === PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT || workspaceStep <= 2;
  const _0x4f8ae5 = scope2 === PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT || workspaceStep === 2 || workspaceStep === 3;
  const [_0x1221d8, _0x566379] = await Promise.all([_0x32458e ? resolveProjectAppearanceImageSizes(project) : project, _0x4f8ae5 ? resolveProjectShotImageSizes(project) : project]);
  const _0x42bd3c = {
    ...project,
    characters: _0x1221d8.characters,
    shots: _0x566379.shots
  };
  const personReplacementCanvasPlan = buildPersonReplacementCanvasPlan({
    project: _0x42bd3c,
    scope: scope2
  });
  if (!personReplacementCanvasPlan.length) {
    throw new Error("当前项目还没有可同步到画布的内容。");
  }
  if (personReplacementCanvasPlan.some(_0x5c6f93 => _0x5c6f93.parentKey) && typeof _0x557913?.setNodeParent !== "function") {
    throw new Error("人物替换画布适配器缺少节点分组能力");
  }
  if (personReplacementCanvasPlan.some(_0x243f10 => normalizeList(_0x243f10.inputKeys).length) && typeof _0x557913?.connectNodes !== "function") {
    throw new Error("人物替换画布适配器缺少节点连线能力");
  }
  const text2 = normalizeText(project.title) || "人物替换项目";
  const _0x4219e1 = scope2 === PERSON_REPLACEMENT_CANVAS_SCOPES.CLIPS && workspaceStep < 5 ? text2 + " · " + getWorkspaceStepName(workspaceStep) : text2;
  const _0xd0d13e = asObject(project.output?.canvasBinding);
  const text = normalizeText(_0xd0d13e.canvasId);
  const _0x569d28 = normalizeText(_0xd0d13e.scope) === scope2;
  const _0x3eaa92 = scope2 !== PERSON_REPLACEMENT_CANVAS_SCOPES.CLIPS || Math.trunc(Number(_0xd0d13e.workspaceStep) || 0) === workspaceStep;
  const _0x164fe9 = Math.trunc(Number(_0xd0d13e.layoutVersion) || 0) === PERSON_REPLACEMENT_CANVAS_LAYOUT_VERSION;
  const _0x551849 = Boolean(text && _0x569d28 && _0x3eaa92 && _0x164fe9 && (await _0x557913.canvasExists(text)));
  let _0x7bd8a2 = "";
  if (_0x551849) {
    const _0x2d9b12 = await _0x557913.switchCanvas(text);
    if (_0x2d9b12 === false) {
      throw new Error("无法切换到已绑定的人物替换画布：" + text);
    }
    _0x7bd8a2 = text;
  } else {
    _0x7bd8a2 = normalizeText(await _0x557913.createCanvas(_0x4219e1));
  }
  if (!_0x7bd8a2) {
    throw new Error("新建人物替换画布后未获得活动画布 ID");
  }
  const _0x385155 = asObject(_0xd0d13e.nodes);
  const planLayout = buildPlanLayout(personReplacementCanvasPlan);
  const _0x11fa68 = _0x551849 ? await shouldReflowManagedNodes({
    plan: personReplacementCanvasPlan,
    planLayout: planLayout,
    previousBinding: _0xd0d13e,
    adapter: _0x557913,
    canvasId: _0x7bd8a2
  }) : false;
  const _0x3a3247 = {};
  const _0x4238d1 = [];
  let _0x5640a2 = 0;
  let _0x1dab5a = 0;
  let _0x50601c = 0;
  const _0x43cda5 = "person-replacement:" + (normalizeText(project.id) || _0x7bd8a2);
  const _0x27e207 = await _0x557913.createMutationSnapshot?.({
    canvasId: _0x7bd8a2
  });
  try {
    await materializePersonReplacementLocationGuides({
      plan: personReplacementCanvasPlan,
      project: _0x42bd3c,
      adapter: _0x557913,
      canReuseCanvas: _0x551849,
      previousNodes: _0x385155,
      canvasId: _0x7bd8a2,
      saveOutputBlob: saveOutputBlob,
      createLocationGuide: _0x441452
    });
    if (_0x551849) {
      const _0xb2e4c1 = [];
      for (const [_0x19998a, _0x28b27c] of Object.entries(_0x385155)) {
        if (_0x19998a in planLayout) {
          continue;
        }
        const text2 = normalizeText(_0x28b27c);
        if (text2 && (await _0x557913.nodeExists(text2, _0x7bd8a2))) {
          _0xb2e4c1.push(text2);
        }
      }
      if (_0xb2e4c1.length) {
        if (typeof _0x557913.deleteNodes !== "function") {
          throw new Error("人物替换画布适配器缺少托管节点清理能力");
        }
        const _0x230f1b = await _0x557913.deleteNodes([...new Set(_0xb2e4c1)], {
          canvasId: _0x7bd8a2
        });
        if (_0x230f1b === false) {
          throw new Error("清理已失效的人物替换画布节点失败");
        }
        _0x50601c = new Set(_0xb2e4c1).size;
      }
    }
    for (const _0x575e56 of personReplacementCanvasPlan) {
      const text2 = normalizeText(_0x385155[_0x575e56.key]);
      const _0xa2b9e9 = Boolean(_0x551849 && text2 && (await _0x557913.nodeExists(text2, _0x7bd8a2)));
      const _0x40e6eb = _0xa2b9e9 ? await _0x557913.updateNode(text2, _0x575e56.data, {
        canvasId: _0x7bd8a2,
        key: _0x575e56.key,
        type: _0x575e56.type,
        width: _0x575e56.width,
        height: _0x575e56.height,
        ...(_0x11fa68 ? {
          position: _0x575e56.position
        } : {})
      }) : await _0x557913.createNode(_0x575e56.data, {
        canvasId: _0x7bd8a2,
        key: _0x575e56.key,
        type: _0x575e56.type,
        width: _0x575e56.width,
        height: _0x575e56.height,
        position: _0x575e56.position,
        sequenceKey: _0x43cda5,
        parentNodeId: normalizeText(_0x3a3247[_0x575e56.parentKey])
      });
      if (_0xa2b9e9) {
        _0x1dab5a += 1;
      } else {
        _0x5640a2 += 1;
      }
      const text3 = normalizeText(_0x40e6eb?.id || (_0xa2b9e9 ? text2 : ""));
      if (!text3) {
        throw new Error("同步人物替换画布节点失败：" + (_0x575e56.data.name || _0x575e56.key));
      }
      _0x3a3247[_0x575e56.key] = text3;
      _0x4238d1.push({
        ..._0x575e56,
        nodeId: text3,
        node: _0x40e6eb
      });
    }
    for (const _0x7a8a4c of personReplacementCanvasPlan) {
      if (!_0x7a8a4c.parentKey) {
        continue;
      }
      const text2 = normalizeText(_0x3a3247[_0x7a8a4c.key]);
      const text3 = normalizeText(_0x3a3247[_0x7a8a4c.parentKey]);
      if (!text2 || !text3) {
        throw new Error("人物替换画布分组缺少节点：" + _0x7a8a4c.key);
      }
      const _0x4da7b8 = await _0x557913.setNodeParent(text2, text3, {
        canvasId: _0x7bd8a2
      });
      if (_0x4da7b8 === false) {
        throw new Error("人物替换画布节点分组失败：" + _0x7a8a4c.key);
      }
    }
    for (const _0x36b0ae of personReplacementCanvasPlan) {
      const text2 = normalizeText(_0x3a3247[_0x36b0ae.key]);
      for (const _0xc4ab61 of normalizeList(_0x36b0ae.inputKeys)) {
        const text3 = normalizeText(_0x3a3247[_0xc4ab61]);
        if (!text3 || !text2) {
          throw new Error("人物替换画布连线缺少节点：" + _0xc4ab61 + " → " + _0x36b0ae.key);
        }
        const _0x4dde1e = await _0x557913.connectNodes(text3, text2, {
          canvasId: _0x7bd8a2,
          sourceKey: _0xc4ab61,
          targetKey: _0x36b0ae.key
        });
        if (_0x4dde1e === false) {
          throw new Error("人物替换画布节点连线失败：" + _0xc4ab61 + " → " + _0x36b0ae.key);
        }
      }
    }
    await _0x557913.renameCanvas?.(_0x7bd8a2, _0x4219e1);
    _0x557913.commit?.();
    if (typeof _0x557913.focusNodes === "function") {
      await _0x557913.focusNodes(_0x4238d1.map(_0x680864 => _0x680864.nodeId), {
        padding: 80,
        durationMs: 0,
        maxZoom: 0.2
      });
    }
  } catch (error_19eeab) {
    await rollbackCanvasMutation({
      adapter: _0x557913,
      canvasId: _0x7bd8a2,
      reused: _0x551849,
      mutationSnapshot: _0x27e207
    });
    throw error_19eeab;
  }
  const _0x228eaf = {
    canvasId: _0x7bd8a2,
    scope: scope2,
    workspaceStep: workspaceStep,
    layoutVersion: PERSON_REPLACEMENT_CANVAS_LAYOUT_VERSION,
    nodes: _0x3a3247,
    layout: planLayout
  };
  return {
    canvasId: _0x7bd8a2,
    canvasName: _0x4219e1,
    scope: scope2,
    nodes: _0x4238d1,
    reused: _0x551849,
    reflowed: _0x11fa68,
    createdCount: _0x5640a2,
    updatedCount: _0x1dab5a,
    deletedCount: _0x50601c,
    binding: _0x228eaf,
    canvasBinding: _0x228eaf
  };
}
