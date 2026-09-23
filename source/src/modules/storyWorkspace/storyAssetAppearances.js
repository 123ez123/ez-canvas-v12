import { discardStaleStoryEpisodeSplitTransportDraft, ensureUniqueStoryEpisodeClipIds, normalizeStoryAssetDisplayName, normalizeStoryCharacterRole, syncStoryEpisodeClipDialogueMentions } from "./storyPlanningData.js";
import { normalizeStoryClipFrames } from "./storyClipFrames.js";
import { buildCanvasLocalImageFields, resolveCanvasImagePreviewUrl } from "../../services/canvasMediaLocalService.js";
import { sanitizeStoryAssetPublicDescriptionText, sanitizeStoryAssetPublicPromptText, stripStoryAssetInternalEvidenceMetadata } from "../../../api/utils/storyAssetPublicText.js";
import { getWorkspaceAssetAppearance, getWorkspaceAssetAppearances, getWorkspaceAssetAppearanceStats, getWorkspaceAssetBaseAppearance } from "../workspaceAssetAppearance.js";
function normalizeText(_0xdfabe3) {
  return String(_0xdfabe3 || "").trim();
}
export const STORY_ASSET_STYLE_REFERENCE_MENTION = "@风格参考";
export const STORY_ASSET_REFERENCE_PROMPT_SUFFIX = "参考" + STORY_ASSET_STYLE_REFERENCE_MENTION + "的图片风格生成形象";
export function appendStoryAssetReferencePrompt(_0x22ec52 = "") {
  const text = normalizeText(_0x22ec52);
  const text2 = normalizeText(text.split(STORY_ASSET_REFERENCE_PROMPT_SUFFIX).join(""));
  return [text2, STORY_ASSET_REFERENCE_PROMPT_SUFFIX].filter(Boolean).join("\n");
}
export function compileStoryAssetReferencePrompt(_0x129bac = "") {
  return normalizeText(_0x129bac).split(STORY_ASSET_STYLE_REFERENCE_MENTION).join("@图片2");
}
export function setStoryAssetAppearanceReferenceImage(payload = null, _0x44391f = "") {
  const _0x481627 = _0x44391f && typeof _0x44391f === "object" ? buildCanvasLocalImageFields(_0x44391f) : null;
  const text = normalizeText(_0x481627 ? _0x481627.imageUrl : _0x44391f);
  if (!payload || typeof payload !== "object" || !text) {
    return false;
  }
  payload.referenceImage = _0x481627;
  payload.referenceImageUrl = text;
  payload.prompt = appendStoryAssetReferencePrompt(payload.prompt);
  payload.error = "";
  return true;
}
export function clearStoryAssetAppearanceReferenceImage(payload = null) {
  if (!payload || typeof payload !== "object") {
    return false;
  }
  const _0x5bb2be = Boolean(normalizeText(payload.referenceImageUrl));
  const text = normalizeText(normalizeText(payload.prompt).split(STORY_ASSET_REFERENCE_PROMPT_SUFFIX).join("").split(STORY_ASSET_STYLE_REFERENCE_MENTION).join(""));
  const _0x56aa3e = text !== normalizeText(payload.prompt);
  payload.referenceImageUrl = "";
  payload.referenceImage = null;
  payload.prompt = text;
  return _0x5bb2be || _0x56aa3e;
}
function buildLegacyPrompt(payload = {}) {
  return [sanitizeStoryAssetPublicPromptText(payload.description), sanitizeStoryAssetPublicPromptText(payload.prompt)].filter(Boolean).join("\n");
}
export function normalizeStoryAssetAppearance(payload = {}, _0x2d8b49 = {}) {
  const text = normalizeText(_0x2d8b49.assetId) || "asset";
  const _0x8b64b5 = Math.max(0, Math.trunc(Number(_0x2d8b49.index) || 0));
  const _0x33d210 = sanitizeStoryAssetPublicPromptText(payload.prompt) || sanitizeStoryAssetPublicPromptText(_0x2d8b49.fallbackPrompt);
  return {
    ...payload,
    id: normalizeText(payload.id) || text + "-appearance-" + (_0x8b64b5 + 1),
    name: normalizeText(payload.name) || (_0x8b64b5 === 0 ? "基础形象" : "形象 " + (_0x8b64b5 + 1)),
    occurrences: normalizeText(payload.occurrences) || normalizeText(_0x2d8b49.occurrences) || "当前项目",
    description: sanitizeStoryAssetPublicDescriptionText(payload.description),
    scriptFacts: stripStoryAssetInternalEvidenceMetadata(payload.scriptFacts),
    visualDesign: stripStoryAssetInternalEvidenceMetadata(payload.visualDesign),
    prompt: _0x33d210,
    imageUrl: normalizeText(payload.imageUrl),
    referenceImageUrl: normalizeText(payload.referenceImageUrl),
    error: normalizeText(payload.error)
  };
}
export function normalizeStoryAsset(payload = {}, _0x5df776 = 0) {
  const text2 = normalizeText(payload.id) || "story-asset-" + (_0x5df776 + 1);
  const _0x5b7d45 = ["scene", "prop"].includes(payload.kind) ? payload.kind : "character";
  const storyAssetDisplayName = normalizeStoryAssetDisplayName(payload.name, _0x5b7d45, _0x5df776);
  const _0x1bed53 = Array.isArray(payload.appearances) && payload.appearances.length ? payload.appearances : [{
    id: text2 + "-appearance-1",
    name: "基础形象",
    occurrences: payload.occurrences,
    prompt: buildLegacyPrompt(payload),
    imageUrl: payload.imageUrl,
    generatedImage: payload.generatedImage
  }];
  const _0x4de425 = _0x1bed53.map((_0x5d6284, _0x9b0509) => normalizeStoryAssetAppearance(_0x5d6284, {
    assetId: text2,
    index: _0x9b0509,
    occurrences: payload.occurrences,
    fallbackPrompt: _0x9b0509 === 0 ? buildLegacyPrompt(payload) : ""
  }));
  const text = normalizeText(payload.baseAppearanceId);
  const _0x162944 = _0x5b7d45 === "character" && _0x4de425.length > 1 ? _0x4de425.find(_0x586ba9 => _0x586ba9.id === text) || _0x4de425.find(_0x520733 => _0x520733.isBaseAppearance === true) || _0x4de425.find(_0x32dc81 => normalizeText(_0x32dc81.name) === "基础形象") || _0x4de425[0] : null;
  return {
    ...payload,
    id: text2,
    kind: _0x5b7d45,
    name: storyAssetDisplayName,
    description: sanitizeStoryAssetPublicDescriptionText(payload.description),
    scriptFacts: stripStoryAssetInternalEvidenceMetadata(payload.scriptFacts),
    visualDesign: stripStoryAssetInternalEvidenceMetadata(payload.visualDesign),
    prompt: sanitizeStoryAssetPublicPromptText(payload.prompt),
    role: _0x5b7d45 === "character" ? normalizeStoryCharacterRole(payload.role, storyAssetDisplayName) : normalizeText(payload.role),
    baseAppearanceId: _0x162944?.id || "",
    appearances: _0x4de425
  };
}
export function normalizeStoryWorkspaceAssetData(_0xf86a3c = {}) {
  const _0x57897f = _0xf86a3c && typeof _0xf86a3c === "object" ? _0xf86a3c : {};
  const _0x4517fe = _0x57897f.project?.sourceMode === "video-replication";
  const _0x56fc2b = Array.isArray(_0x57897f.assets) ? _0x57897f.assets.map((_0x1264ef, _0x1cc427) => normalizeStoryAsset(_0x1264ef, _0x1cc427)) : [];
  const _0xb1ef1a = Array.isArray(_0x57897f.episodes) ? _0x57897f.episodes.map(_0x5c2d85 => {
    const _0x43f9df = discardStaleStoryEpisodeSplitTransportDraft(ensureUniqueStoryEpisodeClipIds(_0x5c2d85));
    return {
      ..._0x43f9df,
      clips: Array.isArray(_0x43f9df?.clips) ? _0x43f9df.clips.map(_0x723840 => syncStoryEpisodeClipDialogueMentions(_0x723840, _0x56fc2b, {
        includeDialogueVoiceGuidance: _0x4517fe,
        sourceMode: _0x57897f.project?.sourceMode
      })) : []
    };
  }) : [];
  return {
    ..._0x57897f,
    assets: _0x56fc2b,
    episodes: _0xb1ef1a,
    clipFrames: normalizeStoryClipFrames(_0x57897f.clipFrames)
  };
}
export function getStoryAssetAppearances(_0x363215 = {}) {
  return getWorkspaceAssetAppearances(_0x363215);
}
export function getStoryAssetAppearance(_0x4a8926 = {}, _0x477d35 = 0) {
  return getWorkspaceAssetAppearance(_0x4a8926, _0x477d35);
}
export function getStoryAssetBaseAppearance(_0x4516ab = {}) {
  return getWorkspaceAssetBaseAppearance(_0x4516ab);
}
export function getPreferredStoryAssetBaseAppearance(_0x1680ad = {}) {
  const storyAssetAppearances = getStoryAssetAppearances(_0x1680ad);
  return getStoryAssetBaseAppearance(_0x1680ad) || storyAssetAppearances.find(_0x39c0d0 => normalizeText(_0x39c0d0.name) === "基础形象") || storyAssetAppearances[0] || null;
}
export function isStoryAssetBaseAppearance(_0x5e04eb = {}, _0x3e859f = null) {
  if (_0x5e04eb.kind !== "character" || !_0x3e859f) {
    return false;
  }
  const storyAssetAppearances = getStoryAssetAppearances(_0x5e04eb);
  if (storyAssetAppearances.length === 1) {
    return normalizeText(storyAssetAppearances[0]?.id) === normalizeText(_0x3e859f.id);
  }
  const storyAssetBaseAppearance = getStoryAssetBaseAppearance(_0x5e04eb);
  return Boolean(storyAssetBaseAppearance && normalizeText(storyAssetBaseAppearance.id) === normalizeText(_0x3e859f.id));
}
export function setStoryAssetBaseAppearance(_0x22369e = {}, _0x492e9a = "") {
  if (_0x22369e.kind !== "character" || getStoryAssetAppearances(_0x22369e).length < 2) {
    return false;
  }
  const _0x48bc35 = getStoryAssetAppearances(_0x22369e).find(_0x409fd1 => normalizeText(_0x409fd1.id) === normalizeText(_0x492e9a));
  if (!_0x48bc35) {
    return false;
  }
  _0x22369e.baseAppearanceId = _0x48bc35.id;
  return true;
}
export function ensureStoryAssetBaseAppearance(_0x3b1e02 = {}) {
  if (_0x3b1e02.kind !== "character" || getStoryAssetAppearances(_0x3b1e02).length < 2) {
    return false;
  }
  if (getStoryAssetBaseAppearance(_0x3b1e02)) {
    return false;
  }
  const preferredStoryAssetBaseAppearance = getPreferredStoryAssetBaseAppearance(_0x3b1e02);
  if (!preferredStoryAssetBaseAppearance) {
    return false;
  }
  _0x3b1e02.baseAppearanceId = preferredStoryAssetBaseAppearance.id;
  return true;
}
export function shouldGenerateStoryAssetBaseAppearanceFirst(_0x4a332e = {}, _0x5e8c9c = null) {
  const storyAssetAppearances = getStoryAssetAppearances(_0x4a332e);
  if (_0x4a332e.kind !== "character" || storyAssetAppearances.length < 2) {
    return false;
  }
  const preferredStoryAssetBaseAppearance = getPreferredStoryAssetBaseAppearance(_0x4a332e);
  if (!preferredStoryAssetBaseAppearance || normalizeText(preferredStoryAssetBaseAppearance.imageUrl)) {
    return false;
  }
  return normalizeText(preferredStoryAssetBaseAppearance.id) !== normalizeText(_0x5e8c9c?.id);
}
export function resolveStoryAssetAppearanceOriginalUrl(_0x350d90 = {}) {
  const generatedImage = _0x350d90.generatedImages?.[Math.max(0, Number(_0x350d90.activeIndex) || 0)] || _0x350d90.generatedImage || {};
  return resolveCanvasImagePreviewUrl(generatedImage) || normalizeText(_0x350d90.imageUrl);
}
export function getStoryAssetAppearanceReferenceUrls(_0x25cde7 = {}, _0x2a647d = null) {
  const storyAssetAppearances = getStoryAssetAppearances(_0x25cde7);
  if (_0x25cde7.kind !== "character" || storyAssetAppearances.length === 0) {
    return [];
  }
  const _0x4cbbdf = storyAssetAppearances.length === 1 ? storyAssetAppearances[0] : getStoryAssetBaseAppearance(_0x25cde7);
  if (!_0x4cbbdf || !normalizeText(_0x2a647d?.id)) {
    return [];
  }
  if (normalizeText(_0x4cbbdf.id) === normalizeText(_0x2a647d.id)) {
    const canvasImagePreviewUrl = resolveCanvasImagePreviewUrl(_0x4cbbdf.referenceImage || {}) || normalizeText(_0x4cbbdf.referenceImageUrl);
    if (!canvasImagePreviewUrl) {
      return [];
    }
    return [resolveStoryAssetAppearanceOriginalUrl(_0x4cbbdf), canvasImagePreviewUrl].filter(Boolean);
  }
  if (!normalizeText(_0x4cbbdf.imageUrl)) {
    return [];
  }
  return [resolveStoryAssetAppearanceOriginalUrl(_0x4cbbdf), resolveCanvasImagePreviewUrl(_0x2a647d.referenceImage || {}) || normalizeText(_0x2a647d.referenceImageUrl)].filter(Boolean);
}
export function buildStoryAssetAppearanceGenerationTasks(_0x3785df = [], {
  includeExisting = false
} = {}) {
  return (Array.isArray(_0x3785df) ? _0x3785df : []).flatMap(_0x56241d => {
    const storyAssetAppearances = getStoryAssetAppearances(_0x56241d);
    const _0x5d6d52 = includeExisting ? storyAssetAppearances : storyAssetAppearances.filter(_0x2713b2 => !normalizeText(_0x2713b2.imageUrl));
    if (_0x56241d.kind !== "character" || storyAssetAppearances.length < 2) {
      return _0x5d6d52.map(_0x45c97f => ({
        asset: _0x56241d,
        appearance: _0x45c97f
      }));
    }
    const preferredStoryAssetBaseAppearance = getPreferredStoryAssetBaseAppearance(_0x56241d);
    if (!preferredStoryAssetBaseAppearance || !includeExisting && normalizeText(preferredStoryAssetBaseAppearance.imageUrl)) {
      return _0x5d6d52.map(_0x898dad => ({
        asset: _0x56241d,
        appearance: _0x898dad
      }));
    }
    return [..._0x5d6d52].sort((_0x293e1f, _0x36b0af) => Number(_0x36b0af.id === preferredStoryAssetBaseAppearance?.id) - Number(_0x293e1f.id === preferredStoryAssetBaseAppearance?.id)).map(_0x1326f6 => ({
      asset: _0x56241d,
      appearance: _0x1326f6
    }));
  });
}
export async function runStoryAssetAppearanceGenerationTasks(_0x233b95 = [], _0x2e95a9 = null, {
  shouldStop = () => false
} = {}) {
  if (typeof _0x2e95a9 !== "function") {
    return [];
  }
  const map = new Map();
  (Array.isArray(_0x233b95) ? _0x233b95 : []).forEach((_0x766eae, _0x5aea72) => {
    const asset = _0x766eae?.asset;
    const text = normalizeText(asset?.id) || asset || "story-asset-task-" + _0x5aea72;
    if (!map.has(text)) {
      map.set(text, []);
    }
    map.get(text).push({
      task: _0x766eae,
      taskIndex: _0x5aea72
    });
  });
  const array = new Array(Array.isArray(_0x233b95) ? _0x233b95.length : 0);
  await Promise.all([...map.values()].map(async _0x4f6632 => {
    for (let _0x4bcbe7 = 0; _0x4bcbe7 < _0x4f6632.length; _0x4bcbe7 += 1) {
      const {
        task: task,
        taskIndex: taskIndex
      } = _0x4f6632[_0x4bcbe7];
      if (shouldStop({
        task: task,
        taskIndex: taskIndex,
        laneIndex: _0x4bcbe7,
        laneLength: _0x4f6632.length
      })) {
        break;
      }
      array[taskIndex] = await _0x2e95a9(task, {
        taskIndex: taskIndex,
        laneIndex: _0x4bcbe7,
        laneLength: _0x4f6632.length,
        remainingTasks: _0x4f6632.slice(_0x4bcbe7 + 1).map(_0x4e529f => _0x4e529f.task)
      });
    }
  }));
  return array;
}
export function getStoryAssetAppearanceStats(_0x4859e1 = {}) {
  return getWorkspaceAssetAppearanceStats(_0x4859e1);
}
