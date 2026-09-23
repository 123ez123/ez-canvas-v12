import { normalizeStoryWorkspaceAssetData } from "./storyAssetAppearances.js";
import { buildVideoReplicationSourceEvidence, buildVideoReplicationSourceTranscript, getVideoReplicationDialogueSummary } from "../../domain/storyGeneration/videoReplicationSourceAnalysis.js";
import { getStoryClipDialogueSpeakerAssetIds } from "./storyPlanningData.js";
import { parseUploadedStoryEpisodeScenes } from "./storyScriptImport.js";
import { localPathToUrl, pickResultLocalPath } from "../../utils/localMediaPath.js";
export const STORY_REPLICATION_MAX_VIDEO_BYTES = 52428800;
export const STORY_VIDEO_REPLICATION_UNIFIED_ASSET_MAX_SOURCE_CHARACTERS = 32000;
export const STORY_VIDEO_REPLICATION_UNIFIED_ASSET_MAX_OUTPUT_TOKENS = 16384;
export const STORY_REPLICATION_VIDEO_ACCEPT = ".mp4,.mov,.avi,video/mp4,video/quicktime,video/x-msvideo,video/avi,video/msvideo,video/vnd.avi";
export function isStoryVideoReplicationHomeAvailable({
  workspaceSurface = "story"
} = {}) {
  return workspaceSurface === "replication";
}
export function resolveStoryVideoReplicationHomeTab(_0x31b79e = {}, _0x20cda1 = "upload") {
  if (_0x31b79e.workspaceSurface === "replication") {
    return "replication";
  }
  if (_0x20cda1 === "collaborate" && _0x31b79e.developerModeAvailable !== true) {
    return "generate";
  }
  const _0x217bf6 = ["upload", "generate", "collaborate", "replication"].includes(_0x20cda1) ? _0x20cda1 : "upload";
  if (_0x217bf6 === "replication" && !isStoryVideoReplicationHomeAvailable(_0x31b79e)) {
    return "upload";
  } else {
    return _0x217bf6;
  }
}
export const STORY_REPLICATION_LOCALES = Object.freeze([Object.freeze({
  value: "source",
  label: "保留原语言",
  shortLabel: "原语言"
}), Object.freeze({
  value: "zh-CN",
  label: "中国 · 中文",
  shortLabel: "中文"
}), Object.freeze({
  value: "ja-JP",
  label: "日本 · 日语",
  shortLabel: "日语"
}), Object.freeze({
  value: "ko-KR",
  label: "韩国 · 韩语",
  shortLabel: "韩语"
}), Object.freeze({
  value: "en-US",
  label: "美国 · 英语",
  shortLabel: "英语"
})]);
const SUPPORTED_VIDEO_EXTENSIONS = new Set(["mp4", "mov", "avi"]);
function normalizeText(_0x2c4d6a) {
  return String(_0x2c4d6a ?? "").trim();
}
export function resolveStoryVideoReplicationClipVoiceAssetIds(_0xf683ed = {}, _0x20b48d = {}) {
  if (_0xf683ed?.project?.sourceMode !== "video-replication") {
    return null;
  }
  return getStoryClipDialogueSpeakerAssetIds(_0x20b48d, _0xf683ed.assets);
}
function normalizePositiveNumber(_0x57db49) {
  const _0x1294f6 = Number(_0x57db49);
  if (Number.isFinite(_0x1294f6) && _0x1294f6 > 0) {
    return _0x1294f6;
  } else {
    return 0;
  }
}
function stripVideoExtension(_0x14dfbf) {
  return normalizeText(_0x14dfbf).replace(/^.*[\\/]/u, "").replace(/\.(?:mp4|mov|avi)$/iu, "").trim();
}
function getVideoExtension(_0x30e0a4 = {}) {
  return normalizeText(_0x30e0a4.name).split(".").pop()?.toLowerCase() || "";
}
function normalizeLocale(_0x210987) {
  const text = normalizeText(_0x210987);
  if (STORY_REPLICATION_LOCALES.some(_0x2dd5a9 => _0x2dd5a9.value === text)) {
    return text;
  } else {
    return STORY_REPLICATION_LOCALES[0].value;
  }
}
function createStableEpisodeId(_0x4a6199 = {}, _0x6a40a1 = 0, _0x3987bd = "story") {
  const _0x152543 = [_0x3987bd, normalizeText(_0x4a6199.name), Number(_0x4a6199.size) || 0, Number(_0x4a6199.lastModified) || 0, _0x6a40a1].join("|");
  let _0x41aa1 = 2166136261;
  for (let _0x4c2a91 = 0; _0x4c2a91 < _0x152543.length; _0x4c2a91 += 1) {
    _0x41aa1 ^= _0x152543.charCodeAt(_0x4c2a91);
    _0x41aa1 = Math.imul(_0x41aa1, 16777619);
  }
  return "replication-episode-" + (_0x41aa1 >>> 0).toString(36);
}
function normalizeAnalysisSegment(payload = {}, _0x226e38 = 0, _0x3fe22f = 0) {
  const _0x34f184 = Math.max(0, Number(payload.startSec) || 0);
  const _0x15bd62 = Number(payload.endSec);
  const _0x53f64f = Math.max(1, Number(payload.durationSec) || 0);
  const _0x481dbc = Number.isFinite(_0x15bd62) && _0x15bd62 > _0x34f184 ? _0x15bd62 : _0x34f184 + _0x53f64f;
  const _0x58f979 = _0x3fe22f > 0 ? Math.min(Math.max(_0x34f184 + 0.1, _0x481dbc), _0x3fe22f) : _0x481dbc;
  return {
    title: normalizeText(payload.title) || "片段 " + String(_0x226e38 + 1).padStart(2, "0"),
    startSec: _0x34f184,
    endSec: _0x58f979,
    durationSec: Math.max(0.1, _0x58f979 - _0x34f184),
    script: normalizeText(payload.script || payload.dialogue || payload.visual),
    prompt: normalizeText(payload.prompt || payload.seedancePrompt),
    visual: normalizeText(payload.visual || payload.script),
    camera: normalizeText(payload.camera),
    dialogue: normalizeText(payload.dialogue),
    sound: normalizeText(payload.sound || payload.audio)
  };
}
export function getStoryReplicationLocale(_0x3d3852) {
  const locale = normalizeLocale(_0x3d3852);
  return STORY_REPLICATION_LOCALES.find(_0x25ffca => _0x25ffca.value === locale) || STORY_REPLICATION_LOCALES[0];
}
export function resolveStoryReplicationUploadedVideo(_0x3db6d0 = {}) {
  const resultLocalPath = pickResultLocalPath(_0x3db6d0);
  const text = normalizeText(resultLocalPath ? localPathToUrl(resultLocalPath) : _0x3db6d0?.displayUrl || _0x3db6d0?.url || _0x3db6d0?.originalUrl || _0x3db6d0?.videoUrl);
  if (!text) {
    throw new Error("视频上传结果缺少可用地址。");
  }
  return {
    videoRef: text,
    localPath: resultLocalPath
  };
}
export function findStoryReplicationEpisode(_0x53d102, _0x217776) {
  return (Array.isArray(_0x53d102?.episodes) ? _0x53d102.episodes : []).find(_0x4cdcc9 => normalizeText(_0x4cdcc9?.id) === normalizeText(_0x217776)) || null;
}
function buildStoryVideoReplicationEpisodeAssetEvidence(_0x1855b6 = {}) {
  const analysis = _0x1855b6?.replication?.analysis || {};
  const _0x34a9e3 = [];
  const videoReplicationSourceEvidence = buildVideoReplicationSourceEvidence(_0x1855b6);
  if (videoReplicationSourceEvidence) {
    _0x34a9e3.push("原片人物与事件证据：" + JSON.stringify(videoReplicationSourceEvidence));
  }
  const text = normalizeText(analysis.synopsis || _0x1855b6?.synopsis);
  const text2 = normalizeText(analysis.camera);
  const text3 = normalizeText(analysis.seedancePrompt);
  if (text) {
    _0x34a9e3.push("剧情与空间概述：" + text);
  }
  if (text2) {
    _0x34a9e3.push("整体运镜：" + text2);
  }
  if (text3) {
    _0x34a9e3.push("整体视觉提示：" + text3);
  }
  const _0x526efd = (Array.isArray(analysis.segments) ? analysis.segments : []).map((payload, _0x18b21a) => {
    const _0x36fc53 = [];
    const text4 = normalizeText(payload?.visual);
    const text5 = normalizeText(payload?.prompt);
    const text6 = normalizeText(payload?.camera);
    if (text4) {
      _0x36fc53.push("画面：" + text4);
    }
    if (text5) {
      _0x36fc53.push("视觉提示：" + text5);
    }
    if (text6) {
      _0x36fc53.push("运镜：" + text6);
    }
    if (!_0x36fc53.length) {
      return "";
    }
    const text7 = normalizeText(payload?.title);
    return ["片段 " + (_0x18b21a + 1) + (text7 ? "「" + text7 + "」" : "") + "：", ..._0x36fc53.map(_0x274e65 => "- " + _0x274e65)].join("\n");
  }).filter(Boolean);
  _0x34a9e3.push(..._0x526efd);
  if (!_0x34a9e3.length) {
    return "";
  }
  return ["【视频解析视觉证据（仅用于角色、场景与道具识别，不是新增剧情）】", ..._0x34a9e3].join("\n");
}
export function buildStoryVideoReplicationAssetExtractionProject(_0x4cfd9d = {}) {
  const project = _0x4cfd9d?.project || {};
  if (project.sourceMode !== "video-replication") {
    return project;
  }
  const _0x3ae314 = Array.isArray(_0x4cfd9d.episodes) ? _0x4cfd9d.episodes : [];
  const _0x54e868 = Array.isArray(project.chapters) ? project.chapters : [];
  const _0x323189 = _0x54e868.length ? _0x54e868 : _0x3ae314.filter(_0x47063a => normalizeText(_0x47063a?.script?.fullText)).map((_0x34bf6d, _0x355d51) => ({
    id: _0x34bf6d.id,
    title: "第 " + (_0x34bf6d.number || _0x355d51 + 1) + " 集：" + (_0x34bf6d.title || "未命名分集"),
    content: _0x34bf6d.script.fullText
  }));
  const _0x3a5bf6 = _0x323189.map((_0x5816a2, _0x4046f0) => {
    const _0x2f2ffb = _0x3ae314.find(_0x38eccb => normalizeText(_0x38eccb?.id) === normalizeText(_0x5816a2?.id)) || _0x3ae314[_0x4046f0];
    const text = normalizeText(_0x5816a2?.content || _0x2f2ffb?.script?.fullText);
    const storyVideoReplicationEpisodeAssetEvidence = buildStoryVideoReplicationEpisodeAssetEvidence(_0x2f2ffb);
    return {
      ..._0x5816a2,
      content: [text, storyVideoReplicationEpisodeAssetEvidence].filter(Boolean).join("\n\n")
    };
  });
  return {
    ...project,
    chapters: _0x3a5bf6
  };
}
export function shouldUseStoryVideoReplicationUnifiedAssetLocalization(_0x54025f = {}, {
  maxSourceCharacters = STORY_VIDEO_REPLICATION_UNIFIED_ASSET_MAX_SOURCE_CHARACTERS
} = {}) {
  if (_0x54025f?.project?.sourceMode !== "video-replication") {
    return false;
  }
  if (_0x54025f.assetExtractionDraft && typeof _0x54025f.assetExtractionDraft === "object") {
    return false;
  }
  const storyVideoReplicationAssetExtractionProject = buildStoryVideoReplicationAssetExtractionProject(_0x54025f);
  const _0x21ee47 = Array.isArray(storyVideoReplicationAssetExtractionProject.chapters) ? storyVideoReplicationAssetExtractionProject.chapters : [];
  const _0xf99d4d = _0x21ee47.reduce((_0x5a84d1, _0x110540) => _0x5a84d1 + String(_0x110540?.content || "").length, 0);
  const _0x1d189d = _0xf99d4d || (Array.isArray(_0x54025f.episodes) ? _0x54025f.episodes : []).reduce((_0x2121cf, _0x25b21e) => _0x2121cf + String(_0x25b21e?.script?.fullText || "").length, 0);
  const _0x3e2bd0 = Math.max(1, Math.trunc(Number(maxSourceCharacters) || 0));
  return _0x1d189d > 0 && _0x1d189d <= _0x3e2bd0;
}
export function validateStoryReplicationVideoFile(_0x1b62a5 = {}) {
  const text = normalizeText(_0x1b62a5.name);
  const videoExtension = getVideoExtension(_0x1b62a5);
  const _0x349ffb = Math.max(0, Number(_0x1b62a5.size) || 0);
  if (!text) {
    return {
      ok: false,
      error: "视频文件缺少文件名。"
    };
  }
  if (!SUPPORTED_VIDEO_EXTENSIONS.has(videoExtension)) {
    return {
      ok: false,
      error: "“" + text + "”格式不支持，仅支持 MP4、MOV、AVI。"
    };
  }
  if (_0x349ffb > STORY_REPLICATION_MAX_VIDEO_BYTES) {
    return {
      ok: false,
      error: "“" + text + "”超过 50MB，请压缩后重新上传。"
    };
  }
  if (!_0x349ffb) {
    return {
      ok: false,
      error: "“" + text + "”是空文件。"
    };
  }
  return {
    ok: true,
    error: ""
  };
}
export function mergeStoryReplicationSourceFiles(_0x5892c8 = [], _0x2e3022 = []) {
  const _0x40096e = [];
  const set = new Set();
  [...(Array.isArray(_0x5892c8) ? _0x5892c8 : []), ...(Array.isArray(_0x2e3022) ? _0x2e3022 : [])].forEach(_0x219fc6 => {
    if (!validateStoryReplicationVideoFile(_0x219fc6).ok) {
      return;
    }
    const _0x46a72a = [_0x219fc6.name, _0x219fc6.size, _0x219fc6.lastModified].join(":");
    if (set.has(_0x46a72a)) {
      return;
    }
    set.add(_0x46a72a);
    _0x40096e.push(_0x219fc6);
  });
  return _0x40096e;
}
export function createStoryVideoReplicationProjectData({
  projectId = "story-" + Date.now(),
  files = [],
  modelId = "",
  provider = "",
  providerProfileId = "",
  targetLocale = "zh-CN",
  promptMode = "seedance-2.0",
  aspectRatio = "9:16"
} = {}) {
  const _0x4c29df = Array.isArray(files) ? files : [];
  if (!_0x4c29df.length) {
    throw new Error("请先上传至少一条视频。");
  }
  for (const _0x1f1a6f of _0x4c29df) {
    const response_5a2418 = validateStoryReplicationVideoFile(_0x1f1a6f);
    if (!response_5a2418.ok) {
      throw new Error(response_5a2418.error);
    }
  }
  const storyReplicationLocale = getStoryReplicationLocale(targetLocale);
  const _0x420cf1 = stripVideoExtension(_0x4c29df[0]?.name) || "未命名复刻视频";
  const _0x2274b7 = _0x4c29df.length > 1 ? _0x420cf1 + " 等 " + _0x4c29df.length + " 条视频" : _0x420cf1;
  const _0x29e384 = _0x4c29df.map((_0x1b6bd1, _0x281751) => {
    const stableEpisodeId = createStableEpisodeId(_0x1b6bd1, _0x281751, projectId);
    return {
      id: stableEpisodeId,
      planningRef: stableEpisodeId,
      number: _0x281751 + 1,
      title: stripVideoExtension(_0x1b6bd1.name) || "第 " + (_0x281751 + 1) + " 集",
      synopsis: "",
      hook: "",
      sourceChapterIds: [stableEpisodeId],
      assetRefs: [],
      assetIds: [],
      scriptStatus: "pending",
      script: null,
      clips: [],
      clipCount: 0,
      characterCount: 0,
      sceneCount: 0,
      propCount: 0,
      durationSec: 0,
      duration: "--:--",
      coverUrl: "",
      status: "解析中",
      sourceVideo: {
        fileName: normalizeText(_0x1b6bd1.name),
        size: Math.max(0, Number(_0x1b6bd1.size) || 0),
        mimeType: normalizeText(_0x1b6bd1.type),
        videoRef: "",
        posterUrl: "",
        posterLocalPath: "",
        durationSec: 0
      },
      replication: {
        status: "queued",
        progress: 0,
        error: "",
        analysis: null
      }
    };
  });
  return normalizeStoryWorkspaceAssetData({
    project: {
      id: projectId,
      title: _0x2274b7,
      sourceMode: "video-replication",
      scriptMode: "plot",
      storyType: "视频复刻",
      targetAudience: storyReplicationLocale.label,
      videoStyleId: "",
      videoStylePrompt: "保留原视频的视觉风格、场景和道具",
      customVideoStylePrompt: "",
      videoStyle: "保留原视频的视觉风格、场景和道具",
      aspectRatio: normalizeText(aspectRatio) || "9:16",
      planning: {
        episodeCount: _0x29e384.length,
        sceneMaxSeconds: 15,
        promptMode: promptMode
      },
      sourceDocument: null,
      originalCreative: "",
      summary: "",
      chapters: [],
      plotScript: "",
      narrationScript: "",
      summaryStatus: "skipped",
      outlineStatus: "completed",
      compiledScript: null,
      replication: {
        targetLocale: storyReplicationLocale.value,
        targetLabel: storyReplicationLocale.label,
        modelId: normalizeText(modelId),
        provider: normalizeText(provider),
        providerProfileId: normalizeText(providerProfileId),
        assetLocalizationCompletedAt: 0,
        status: "analyzing",
        completedCount: 0,
        failedCount: 0,
        totalCount: _0x29e384.length
      },
      backgroundTasks: []
    },
    assets: [],
    episodes: _0x29e384,
    clipFrames: []
  });
}
export function isStoryVideoReplicationAssetLocalizationComplete(_0x4eae79 = {}) {
  return _0x4eae79?.project?.sourceMode === "video-replication" && Number(_0x4eae79.project?.replication?.assetLocalizationCompletedAt) > 0 && Array.isArray(_0x4eae79.assets) && _0x4eae79.assets.some(_0x3133d9 => _0x3133d9?.kind === "scene");
}
export function markStoryVideoReplicationAssetLocalizationComplete(_0x3ff1fb = {}, {
  completedAt = Date.now()
} = {}) {
  if (_0x3ff1fb?.project?.sourceMode !== "video-replication") {
    return false;
  }
  if (!Array.isArray(_0x3ff1fb.assets) || !_0x3ff1fb.assets.some(_0x29054d => _0x29054d?.kind === "scene")) {
    return false;
  }
  const _0x13d52b = Math.max(0, Math.trunc(Number(completedAt) || 0));
  if (!_0x13d52b) {
    return false;
  }
  _0x3ff1fb.project.replication = {
    ...(_0x3ff1fb.project.replication || {}),
    assetLocalizationCompletedAt: _0x13d52b
  };
  return true;
}
export function invalidateStoryVideoReplicationAssetLocalization(_0x4760be = {}) {
  if (_0x4760be?.project?.sourceMode !== "video-replication") {
    return false;
  }
  const replication = _0x4760be.project.replication;
  if (!replication || !replication.assetLocalizationCompletedAt) {
    return false;
  }
  _0x4760be.project.replication = {
    ...replication,
    assetLocalizationCompletedAt: 0
  };
  return true;
}
export function applyStoryVideoReplicationUpload(response_257fcb = {}, {
  file = null,
  videoRef = "",
  durationSec = 0,
  posterUrl = "",
  posterLocalPath = ""
} = {}) {
  const positiveNumber = normalizePositiveNumber(durationSec);
  response_257fcb.sourceVideo = {
    ...(response_257fcb.sourceVideo || {}),
    ...(file ? {
      fileName: normalizeText(file.name) || response_257fcb.sourceVideo?.fileName,
      size: Math.max(0, Number(file.size) || 0),
      mimeType: normalizeText(file.type)
    } : {}),
    videoRef: normalizeText(videoRef),
    durationSec: positiveNumber,
    posterUrl: normalizeText(posterUrl),
    posterLocalPath: normalizeText(posterLocalPath)
  };
  response_257fcb.coverUrl = normalizeText(posterUrl || response_257fcb.coverUrl);
  response_257fcb.durationSec = positiveNumber;
  const _0x373c23 = Math.round(positiveNumber);
  response_257fcb.duration = _0x373c23 ? String(Math.floor(_0x373c23 / 60)).padStart(2, "0") + ":" + String(_0x373c23 % 60).padStart(2, "0") : "--:--";
  response_257fcb.replication = {
    ...(response_257fcb.replication || {}),
    status: "analyzing",
    progress: 45,
    error: ""
  };
  response_257fcb.status = "解析中";
  return response_257fcb;
}
export function applyStoryVideoReplicationAnalysis(response_3f3e7d = {}, _0x23a52d = {}) {
  if (_0x23a52d.sourceAnalysis) {
    const sourceAnalysis = _0x23a52d.sourceAnalysis;
    if (response_3f3e7d.replication?.sourceAnalysis && response_3f3e7d.replication.sourceAnalysis !== sourceAnalysis) {
      delete response_3f3e7d.replication.transcription;
    }
    const videoReplicationSourceTranscript = buildVideoReplicationSourceTranscript(sourceAnalysis);
    response_3f3e7d.title = sourceAnalysis.title || response_3f3e7d.title;
    response_3f3e7d.synopsis = sourceAnalysis.synopsis;
    response_3f3e7d.scriptStatus = "completed";
    response_3f3e7d.script = {
      schemaVersion: 1,
      source: "video-replication",
      episodeRef: response_3f3e7d.id,
      fullText: videoReplicationSourceTranscript,
      scenes: parseUploadedStoryEpisodeScenes({
        fullText: videoReplicationSourceTranscript,
        episodeRef: response_3f3e7d.id,
        fallbackHeading: response_3f3e7d.title
      }),
      generatedAt: Date.now()
    };
    response_3f3e7d.replication = {
      ...response_3f3e7d.replication,
      sourceAnalysis: sourceAnalysis,
      status: "ready",
      progress: 100,
      error: "",
      message: "",
      analysis: null
    };
    response_3f3e7d.status = "待核对";
    return response_3f3e7d;
  }
  const positiveNumber = normalizePositiveNumber(response_3f3e7d.sourceVideo?.durationSec || _0x23a52d.durationSec);
  const _0x3f1af6 = Array.isArray(_0x23a52d.segments) ? _0x23a52d.segments : [];
  const _0xb343bf = _0x3f1af6.map((_0x3995e2, _0x225de5) => normalizeAnalysisSegment(_0x3995e2, _0x225de5, positiveNumber)).filter(payload => payload.durationSec > 0 && (payload.script || payload.prompt));
  if (!_0xb343bf.length) {
    _0xb343bf.push(normalizeAnalysisSegment({
      title: normalizeText(_0x23a52d.title) || response_3f3e7d.title,
      startSec: 0,
      endSec: positiveNumber || 15,
      script: normalizeText(_0x23a52d.fullScript || _0x23a52d.synopsis),
      prompt: normalizeText(_0x23a52d.seedancePrompt),
      camera: normalizeText(_0x23a52d.camera),
      sound: normalizeText(_0x23a52d.sound)
    }, 0, positiveNumber));
  }
  const text = normalizeText(_0x23a52d.fullScript) || _0xb343bf.map(_0x201c94 => _0x201c94.script).filter(Boolean).join("\n\n") || normalizeText(_0x23a52d.synopsis || _0x23a52d.seedancePrompt);
  if (!text) {
    throw new Error("视频理解模型未返回可用的本地化剧本。");
  }
  const text2 = normalizeText(_0x23a52d.title) || normalizeText(response_3f3e7d.title) || "未命名分集";
  const uploadedStoryEpisodeScenes = parseUploadedStoryEpisodeScenes({
    fullText: text,
    episodeRef: response_3f3e7d.id,
    fallbackHeading: text2
  });
  response_3f3e7d.title = text2;
  response_3f3e7d.synopsis = normalizeText(_0x23a52d.synopsis) || text.slice(0, 180);
  response_3f3e7d.scriptStatus = "completed";
  response_3f3e7d.script = {
    schemaVersion: 1,
    source: "video-replication",
    episodeRef: response_3f3e7d.id,
    scenes: uploadedStoryEpisodeScenes.length ? uploadedStoryEpisodeScenes : [{
      ref: response_3f3e7d.id + "-scene-1",
      heading: text2,
      characters: [],
      body: text,
      source: "video-replication"
    }],
    fullText: text,
    generatedAt: Date.now()
  };
  response_3f3e7d.clips = [];
  response_3f3e7d.clipCount = 0;
  response_3f3e7d.status = "待拆分";
  response_3f3e7d.replication = {
    ...(response_3f3e7d.replication || {}),
    status: "ready",
    progress: 100,
    error: "",
    analysis: {
      title: text2,
      synopsis: response_3f3e7d.synopsis,
      camera: normalizeText(_0x23a52d.camera),
      sound: normalizeText(_0x23a52d.sound),
      seedancePrompt: normalizeText(_0x23a52d.seedancePrompt),
      segmentCount: _0xb343bf.length,
      segments: _0xb343bf
    },
    ...(_0x23a52d.sourceAnalysis ? {
      sourceAnalysis: _0x23a52d.sourceAnalysis
    } : {}),
    scriptSourceRevision: _0x23a52d.sourceAnalysis?.revision || response_3f3e7d.replication?.sourceAnalysis?.revision || 0
  };
  return response_3f3e7d;
}
export function failStoryVideoReplicationEpisode(response_39cd82 = {}, _0x556abe = "") {
  const text = normalizeText(_0x556abe) || "视频解析失败，请重试。";
  response_39cd82.status = "解析失败";
  response_39cd82.replication = {
    ...(response_39cd82.replication || {}),
    status: "failed",
    progress: 0,
    error: text
  };
  return response_39cd82;
}
export function settleInterruptedStoryVideoReplication(_0x4ed26e = {}, {
  message = "上次视频解析已中断，请点击重试；已完成结果不会重新生成。"
} = {}) {
  if (_0x4ed26e?.project?.sourceMode !== "video-replication") {
    return 0;
  }
  let _0x3f8b2f = 0;
  for (const _0x5a7018 of _0x4ed26e.episodes || []) {
    if (!["queued", "uploading", "analyzing"].includes(_0x5a7018?.replication?.status)) {
      continue;
    }
    failStoryVideoReplicationEpisode(_0x5a7018, message);
    _0x3f8b2f += 1;
  }
  if (_0x3f8b2f) {
    syncStoryVideoReplicationProject(_0x4ed26e);
  }
  return _0x3f8b2f;
}
export function reorderStoryVideoReplicationEpisodes(_0x17f44f = [], _0x513fa7 = []) {
  const _0x2e66ff = Array.isArray(_0x17f44f) ? _0x17f44f : [];
  const map = new Map(_0x2e66ff.map(_0x21828c => [normalizeText(_0x21828c?.id), _0x21828c]));
  const set = new Set();
  const _0x470df6 = [];
  (Array.isArray(_0x513fa7) ? _0x513fa7 : []).forEach(_0x34599 => {
    const text = normalizeText(_0x34599);
    const _0x26a098 = map.get(text);
    if (!_0x26a098 || set.has(text)) {
      return;
    }
    set.add(text);
    _0x470df6.push(_0x26a098);
  });
  _0x2e66ff.forEach(_0xa5f0f5 => {
    const text = normalizeText(_0xa5f0f5?.id);
    if (!text || set.has(text)) {
      return;
    }
    set.add(text);
    _0x470df6.push(_0xa5f0f5);
  });
  return _0x470df6.map((_0x36ac82, _0x4812b6) => {
    _0x36ac82.number = _0x4812b6 + 1;
    return _0x36ac82;
  });
}
export function syncStoryVideoReplicationProject(_0x4fbbb1 = {}) {
  const _0x4862bd = Array.isArray(_0x4fbbb1.episodes) ? _0x4fbbb1.episodes : [];
  const _0x4c75a7 = _0x4862bd.filter(_0x1e90c4 => _0x1e90c4?.replication?.status === "ready");
  const _0x2c11e6 = _0x4862bd.filter(_0x33c786 => _0x33c786?.replication?.status === "failed");
  const _0x2db7a1 = _0x4862bd.filter(_0x323f04 => ["queued", "uploading", "analyzing"].includes(_0x323f04?.replication?.status));
  const _0x54c14d = _0x4c75a7.map(_0x279950 => normalizeText(_0x279950?.script?.fullText)).filter(Boolean).join("\n\n");
  const _0x33fcb7 = _0x4fbbb1.project ||= {};
  _0x33fcb7.replication = {
    ...(_0x33fcb7.replication || {}),
    status: _0x2db7a1.length ? "analyzing" : _0x2c11e6.length ? _0x4c75a7.length ? "partial" : "failed" : _0x4c75a7.length === _0x4862bd.length && _0x4862bd.length ? "ready" : "pending",
    completedCount: _0x4c75a7.length,
    failedCount: _0x2c11e6.length,
    totalCount: _0x4862bd.length
  };
  _0x33fcb7.chapters = _0x4c75a7.map(_0x5d2910 => ({
    id: _0x5d2910.id,
    title: "第 " + _0x5d2910.number + " 集：" + _0x5d2910.title,
    content: _0x5d2910.script.fullText
  }));
  _0x33fcb7.plotScript = _0x54c14d;
  _0x33fcb7.narrationScript = _0x54c14d;
  _0x33fcb7.originalCreative = _0x54c14d;
  _0x33fcb7.summary = _0x4c75a7.map(_0x1095c4 => _0x1095c4.synopsis).filter(Boolean).join("\n");
  const _0x4274f1 = _0x4862bd.map(_0x16caec => _0x16caec.id);
  const compiledScript = _0x33fcb7.compiledScript;
  const _0x1df1bc = Boolean(compiledScript && compiledScript.fullText === _0x54c14d && JSON.stringify(compiledScript.episodeIds || []) === JSON.stringify(_0x4274f1));
  _0x33fcb7.compiledScript = _0x4c75a7.length === _0x4862bd.length && _0x4862bd.length ? {
    revision: 1,
    episodeIds: _0x4274f1,
    fullText: _0x54c14d,
    confirmedAt: _0x1df1bc ? compiledScript.confirmedAt : Date.now()
  } : null;
  return _0x4fbbb1;
}
export function getStoryVideoReplicationSummary(_0x2d7f50 = {}) {
  syncStoryVideoReplicationProject(_0x2d7f50);
  const replication = _0x2d7f50.project?.replication || {};
  return {
    status: replication.status || "pending",
    total: Math.max(0, Number(replication.totalCount) || 0),
    completed: Math.max(0, Number(replication.completedCount) || 0),
    failed: Math.max(0, Number(replication.failedCount) || 0),
    active: (_0x2d7f50.episodes || []).filter(_0x415628 => ["queued", "uploading", "analyzing"].includes(_0x415628?.replication?.status)).length
  };
}
export function getStoryVideoReplicationFooterState(_0x54e5c7 = {}, {
  localizing = false,
  planningStatus = ""
} = {}) {
  const storyVideoReplicationSummary = getStoryVideoReplicationSummary(_0x54e5c7);
  const _0x1ede55 = (_0x54e5c7.episodes || []).some(_0x22ae9f => {
    const sourceAnalysis = _0x22ae9f.replication?.sourceAnalysis;
    if (!sourceAnalysis) {
      return false;
    }
    const videoReplicationDialogueSummary = getVideoReplicationDialogueSummary(sourceAnalysis);
    return videoReplicationDialogueSummary.total === 0 || videoReplicationDialogueSummary.pending > 0;
  });
  const _0x5b9088 = storyVideoReplicationSummary.active > 0;
  const _0x419f52 = _0x5b9088 || localizing;
  const _0x2e40a3 = storyVideoReplicationSummary.completed > 0;
  const _0x4b212b = (_0x54e5c7.episodes || []).some(_0x4c7495 => _0x4c7495.replication?.status === "pending");
  if (localizing) {
    return {
      busy: _0x419f52,
      action: "localize-replication-assets",
      actionLabel: "提取元素中",
      actionAttention: false,
      actionDisabled: true,
      title: normalizeText(planningStatus) || "正在识别角色、场景与道具",
      hint: "原片分析已保留，提取完成后指定替换人物"
    };
  }
  return {
    busy: _0x419f52,
    action: _0x2e40a3 ? "localize-replication-assets" : _0x4b212b ? "analyze-all-replication" : "retry-replication-analysis",
    actionLabel: _0x5b9088 ? "解析中" : _0x2e40a3 ? "确认分析，下一步：替换人物" : _0x4b212b ? "开始分析全部待处理视频" : "重试失败视频",
    actionAttention: _0x2e40a3,
    actionDisabled: _0x5b9088 || !_0x2e40a3 && !storyVideoReplicationSummary.failed && !_0x4b212b,
    title: _0x5b9088 ? "正在整理提取素材，请稍后" : _0x2e40a3 ? _0x1ede55 ? "原片画面已分析，对白待核对" : "视频解析完成" : storyVideoReplicationSummary.failed ? "已完成 " + storyVideoReplicationSummary.completed + "/" + storyVideoReplicationSummary.total + " 条，" + storyVideoReplicationSummary.failed + " 条解析失败" : "等待视频解析",
    hint: _0x5b9088 ? "已完成 " + storyVideoReplicationSummary.completed + "/" + storyVideoReplicationSummary.total + " 条，解析期间可调整卡片顺序" : _0x2e40a3 ? "核对故事和对白后，提取原片元素并设置替换；分段提示词在后续生成" : "解析失败的视频可重试，已完成结果不会重新生成"
  };
}
