import { normalizeStoryCharacterVoiceReference } from "./storyCharacterVoice.js";
import { buildStoryClipFrameMentionCandidates, resolveStoryClipFrameMentionRef, STORY_CLIP_FRAME_MENTION_PREFIX } from "./storyClipFrames.js";
import { deriveStoryEpisodeAssetSummary } from "./storyPlanningData.js";
import { protectStoryPromptPills } from "./storyClipPromptReferences.js";
import { getStoryReplicationCharacterDisplayLabel } from "./storyReplicationPromptReferences.js";
const STORY_ASSET_NODE_PREFIX = "story-asset:";
const STORY_CHARACTER_VOICE_NODE_PREFIX = "story-character-voice:";
const STORY_TIME_MENTION_ASSET_ID = "story-meta:time";
const STORY_TIME_ICON_SVG = "<svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" aria-hidden=\"true\"><circle cx=\"12\" cy=\"13\" r=\"8\"></circle><path d=\"M12 9v4l2.5 1.5\"></path><path d=\"M9 2h6\"></path><path d=\"M12 2v3\"></path></svg>";
function normalizeText(_0x4694a6) {
  return String(_0x4694a6 || "").trim();
}
function escapeHtml(_0x2a2909) {
  return String(_0x2a2909 ?? "").replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;").replace(/'/g, "&#39;");
}
function escapeRegExp(_0xb0ae8f) {
  return String(_0xb0ae8f || "").replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
}
const STORY_H3_LITERAL_TAG_PATTERN = /(?:<|&(?:amp;)*(?:lt;|#0*60;|#x0*3c;)|＜)\s*((?:\/\s*)?d|scenetrans|cutoff|(?:Subject|Picture|Video|Audio)\s+\d+)\s*(?:>|&(?:amp;)*(?:gt;|#0*62;|#x0*3e;)|＞)/giu;
function normalizeStoryH3LiteralTag(_0xc11edd = "") {
  const _0x4434b1 = normalizeText(_0xc11edd).replace(/\s+/gu, " ");
  if (/^\/\s*d$/iu.test(_0x4434b1)) {
    return "</d>";
  }
  if (/^d$/iu.test(_0x4434b1)) {
    return "<d>";
  }
  if (/^(scenetrans|cutoff)$/iu.test(_0x4434b1)) {
    return "<" + _0x4434b1.toLowerCase() + ">";
  }
  const _0x1fcf84 = _0x4434b1.match(/^(Subject|Picture|Video|Audio)\s+(\d+)$/iu);
  if (!_0x1fcf84) {
    return "";
  }
  const _0x105751 = "" + _0x1fcf84[1][0].toUpperCase() + _0x1fcf84[1].slice(1).toLowerCase();
  return "<" + _0x105751 + " " + _0x1fcf84[2] + ">";
}
function protectStoryH3LiteralTags(_0x194eba = "") {
  const _0x1d38c2 = [];
  const _0x9eb2bc = String(_0x194eba || "").replace(STORY_H3_LITERAL_TAG_PATTERN, (_0x441f2f, _0x575627) => {
    const storyH3LiteralTag = normalizeStoryH3LiteralTag(_0x575627);
    if (!storyH3LiteralTag) {
      return _0x441f2f;
    }
    const _0xb07b59 = "story-h3-tag-" + _0x1d38c2.length + "";
    _0x1d38c2.push({
      token: _0xb07b59,
      tag: storyH3LiteralTag
    });
    return _0xb07b59;
  });
  return {
    source: _0x9eb2bc,
    restore: (_0xb59d8c = "") => _0x1d38c2.reduce((_0x398c23, {
      token: _0x31c9ae,
      tag: _0xd0597f
    }) => _0x398c23.split(_0x31c9ae).join(escapeHtml(_0xd0597f)), String(_0xb59d8c || ""))
  };
}
export function normalizeStoryClipTimeLabel(_0x175a42, _0x2cadf8 = "3.0s") {
  const _0x21c59b = String(_0x175a42 ?? "").match(/-?\d+(?:\.\d+)?/);
  const _0x17bdc = Number(_0x21c59b?.[0]);
  if (!Number.isFinite(_0x17bdc) || _0x17bdc <= 0) {
    return _0x2cadf8;
  }
  const _0x3d9098 = Math.min(999, Math.max(0.1, _0x17bdc));
  return _0x3d9098.toFixed(1) + "s";
}
function getStoryAssetMentionAppearance(_0x1a7486 = {}) {
  const _0x2b2554 = Array.isArray(_0x1a7486.appearances) ? _0x1a7486.appearances : [];
  const text = normalizeText(_0x1a7486.baseAppearanceId);
  return _0x2b2554.find(_0x2307f7 => text && normalizeText(_0x2307f7?.id) === text) || _0x2b2554.find(_0x11800a => normalizeText(_0x11800a?.name) === "基础形象") || _0x2b2554[0] || null;
}
function buildStoryAssetMentionId(_0x5330e8 = "", _0x5ec11a = "") {
  return "" + STORY_ASSET_NODE_PREFIX + encodeURIComponent(normalizeText(_0x5330e8)) + ":" + encodeURIComponent(normalizeText(_0x5ec11a) || "__asset__");
}
function parseStoryAssetMentionId(_0x361e95 = "") {
  const text = normalizeText(_0x361e95);
  if (!text.startsWith(STORY_ASSET_NODE_PREFIX)) {
    return null;
  }
  const [_0x636569 = "", _0x3fa4d6 = ""] = text.slice(STORY_ASSET_NODE_PREFIX.length).split(":");
  try {
    const _0x5bd354 = decodeURIComponent(_0x636569);
    const _0x4e0dc6 = decodeURIComponent(_0x3fa4d6);
    if (_0x5bd354) {
      return {
        assetId: _0x5bd354,
        appearanceId: _0x4e0dc6
      };
    } else {
      return null;
    }
  } catch {
    return null;
  }
}
function matchesQuery(_0x41c926 = {}, _0x26b39e = "") {
  const _0x598998 = normalizeText(_0x26b39e).replace(/^@+/, "").toLowerCase();
  if (!_0x598998) {
    return true;
  }
  const _0x48b4d1 = Array.isArray(_0x41c926.mentionVariants) ? _0x41c926.mentionVariants : [];
  return [_0x41c926.label, _0x41c926.subtitle, _0x41c926.pillLabel, _0x41c926.assetName, _0x41c926.type, ..._0x48b4d1.flatMap(_0x38b2ff => [_0x38b2ff?.label, _0x38b2ff?.subtitle, _0x38b2ff?.pillLabel])].map(_0x4eec29 => normalizeText(_0x4eec29).toLowerCase()).some(_0x124824 => _0x124824.includes(_0x598998));
}
function getStoryAssetMentionSection(_0x2b4df8) {
  if (_0x2b4df8 === "scene") {
    return "场景";
  }
  if (_0x2b4df8 === "prop") {
    return "道具";
  }
  return "角色";
}
function getStoryAssetMentionAppearances(_0x34e3b2 = {}) {
  const _0x5a5e87 = Array.isArray(_0x34e3b2.appearances) ? _0x34e3b2.appearances.filter(Boolean) : [];
  const storyAssetMentionAppearance = getStoryAssetMentionAppearance(_0x34e3b2);
  if (_0x34e3b2.kind !== "character") {
    if (storyAssetMentionAppearance) {
      return [storyAssetMentionAppearance];
    } else {
      return [];
    }
  }
  if (!_0x5a5e87.length) {
    if (storyAssetMentionAppearance) {
      return [storyAssetMentionAppearance];
    } else {
      return [];
    }
  }
  return [..._0x5a5e87].sort((_0x3eeb5f, _0x32f9f2) => Number(_0x32f9f2 === storyAssetMentionAppearance) - Number(_0x3eeb5f === storyAssetMentionAppearance));
}
export function getStoryEpisodeMentionAssets(_0x20b370 = [], _0x4598dc = null) {
  const _0x2b400d = (Array.isArray(_0x20b370) ? _0x20b370 : []).filter(_0x59cb10 => _0x59cb10 && ["character", "scene", "prop"].includes(_0x59cb10.kind));
  const storyEpisodeAssetSummary = deriveStoryEpisodeAssetSummary(_0x4598dc, _0x2b400d);
  if (storyEpisodeAssetSummary.assetIds.length) {
    return storyEpisodeAssetSummary.assets;
  } else {
    return _0x2b400d;
  }
}
function buildStoryClipAssetMentionCandidate({
  asset: _0x12031d,
  appearance = null,
  allowAssetImageFallback = false,
  displayAssets = []
} = {}) {
  const text3 = normalizeText(_0x12031d?.name) || "本集素材";
  const text = normalizeText(appearance?.id);
  const text4 = normalizeText(appearance?.name) || "基础形象";
  const text2 = normalizeText(appearance?.imageUrl || (allowAssetImageFallback ? _0x12031d?.imageUrl : ""));
  return {
    origin: "asset",
    menuDirect: true,
    suppressTooltip: true,
    assetId: buildStoryAssetMentionId(_0x12031d?.id, text),
    assetIndex: 0,
    type: "image",
    label: text3,
    subtitle: text4,
    pillLabel: getStoryReplicationCharacterDisplayLabel(_0x12031d, appearance, displayAssets) || text3 + " · " + text4,
    sourcePillLabel: text3 + " · " + text4,
    thumbUrl: text2,
    iconType: "image",
    storyAssetId: normalizeText(_0x12031d?.id),
    storyAppearanceId: text,
    storyAssetKind: normalizeText(_0x12031d?.kind),
    menuPage: "assets",
    menuGroup: "本集素材",
    menuSection: getStoryAssetMentionSection(_0x12031d?.kind),
    assetName: "本集素材",
    missingAsset: !text2
  };
}
export function buildStoryClipMentionCandidates({
  assets = [],
  episode = null,
  libraryCandidates = [],
  clipFrames = [],
  query = "",
  includeTime = false,
  includeClipFrames = false,
  defaultDuration = "3.0s"
} = {}) {
  const map = new Map([["character", 0], ["scene", 1], ["prop", 2]]);
  const _0x5d6cff = [...getStoryEpisodeMentionAssets(assets, episode)].sort((_0x2483f7, _0xf0bf92) => (map.get(_0x2483f7?.kind) ?? 9) - (map.get(_0xf0bf92?.kind) ?? 9)).map(_0x2e4dee => {
    const storyAssetMentionAppearances = getStoryAssetMentionAppearances(_0x2e4dee);
    const _0x686831 = storyAssetMentionAppearances.length ? storyAssetMentionAppearances.map(_0x515e95 => buildStoryClipAssetMentionCandidate({
      asset: _0x2e4dee,
      appearance: _0x515e95,
      displayAssets: episode?.replication ? assets : []
    })) : [buildStoryClipAssetMentionCandidate({
      asset: _0x2e4dee,
      appearance: null,
      allowAssetImageFallback: true,
      displayAssets: episode?.replication ? assets : []
    })];
    const _0x3bdda9 = normalizeText(query).replace(/^@+/, "").toLowerCase();
    const _0x4069e0 = _0x3bdda9 ? _0x686831.findIndex(_0x222f87 => [_0x222f87.subtitle, _0x222f87.pillLabel].some(_0x26e945 => normalizeText(_0x26e945).toLowerCase().includes(_0x3bdda9))) : -1;
    const _0x31f0eb = _0x4069e0 >= 0 ? _0x4069e0 : 0;
    const _0x3ea4a0 = _0x686831[_0x31f0eb] || _0x686831[0];
    return {
      ..._0x3ea4a0,
      mentionVariants: _0x686831,
      mentionVariantIndex: _0x31f0eb
    };
  });
  const _0x451307 = (Array.isArray(libraryCandidates) ? libraryCandidates : []).map(_0x2ea42b => ({
    ..._0x2ea42b,
    origin: "asset",
    menuDirect: true,
    menuPage: "assets",
    menuGroup: "全部素材",
    menuSection: "",
    suppressTooltip: true,
    assetIndex: Number(_0x2ea42b?.itemIndex || 0),
    label: normalizeText(_0x2ea42b?.insertLabel || _0x2ea42b?.label || _0x2ea42b?.name) || "素材库内容",
    assetName: normalizeText(_0x2ea42b?.assetName) || "素材库",
    iconType: normalizeText(_0x2ea42b?.type)
  }));
  const _0x4c98ca = includeTime ? [{
    origin: "asset",
    menuDirect: true,
    suppressTooltip: true,
    assetId: STORY_TIME_MENTION_ASSET_ID,
    assetIndex: 0,
    type: "",
    label: "添加时间",
    subtitle: "设置当前片段在提示词中的生成时长",
    pillLabel: normalizeStoryClipTimeLabel(defaultDuration),
    pillKind: "time",
    iconType: "",
    assetName: "片段设置",
    menuPage: "tools",
    menuSection: "",
    compactVisual: true
  }] : [];
  const _0x10780f = includeClipFrames || clipFrames.length ? buildStoryClipFrameMentionCandidates(clipFrames, {
    query: query,
    clips: episode?.clips,
    episodeId: episode?.id
  }) : [];
  return [..._0x5d6cff, ..._0x451307, ..._0x4c98ca, ..._0x10780f].filter(_0x41c94c => matchesQuery(_0x41c94c, query));
}
function renderStoryAssetMentionPill(_0x2ebb82, _0x8d5ba = []) {
  const text3 = normalizeText(_0x2ebb82?.pillLabel || _0x2ebb82?.label) || "本集素材";
  const _0xe3f46c = _0x2ebb82?.missingAsset === true;
  const text = normalizeText(_0x2ebb82?.storyAssetId);
  const text2 = normalizeText(_0x2ebb82?.storyAppearanceId);
  const _0x4ecd4e = _0x8d5ba.find(_0x11183d => _0x11183d.id === text);
  const _0x32ae58 = _0x4ecd4e?.appearances?.find(_0x57b6a3 => _0x57b6a3.id === text2);
  const storyReplicationCharacterDisplayLabel = getStoryReplicationCharacterDisplayLabel(_0x4ecd4e, _0x32ae58, _0x8d5ba) || text3;
  const _0x3120d3 = _0x2ebb82?.thumbUrl ? "<img class=\"ref-pill-thumb\" src=\"" + escapeHtml(_0x2ebb82.thumbUrl) + "\" alt=\"\" draggable=\"false\">" : "";
  return "<span class=\"ref-pill" + (_0xe3f46c ? " ref-pill--unresolved" : "") + "\" contenteditable=\"false\" data-label=\"" + escapeHtml(storyReplicationCharacterDisplayLabel) + "\" data-ref-origin=\"asset\" data-asset-id=\"" + escapeHtml(_0x2ebb82.assetId) + "\" data-asset-index=\"0\" data-ref-type=\"image\"" + (text ? " data-story-asset-hover-id=\"" + escapeHtml(text) + "\"" : "") + (text2 ? " data-story-asset-hover-appearance-id=\"" + escapeHtml(text2) + "\"" : "") + (_0xe3f46c ? " data-ref-unresolved=\"true\" data-tooltip=\"缺少图片素材\"" : "") + ">" + _0x3120d3 + "<span class=\"ref-pill-label\">" + escapeHtml(storyReplicationCharacterDisplayLabel) + "</span></span>";
}
function renderStoryTimeMentionPill(_0x152039) {
  const storyClipTimeLabel = normalizeStoryClipTimeLabel(_0x152039);
  return "<span class=\"ref-pill story-time-pill\" contenteditable=\"false\" data-label=\"" + escapeHtml(storyClipTimeLabel) + "\" data-ref-origin=\"asset\" data-asset-id=\"" + STORY_TIME_MENTION_ASSET_ID + "\" data-asset-index=\"0\" data-prompt-pill-kind=\"time\"><span class=\"story-time-pill-icon\" aria-hidden=\"true\">" + STORY_TIME_ICON_SVG + "</span><span class=\"ref-pill-label\">" + escapeHtml(storyClipTimeLabel) + "</span></span>";
}
export function createStoryClipTimeMentionIcon(_0x36a29f = globalThis.document) {
  const element_76d22f = _0x36a29f?.createElement?.("span");
  if (!element_76d22f) {
    return null;
  }
  element_76d22f.className = "story-time-pill-icon";
  element_76d22f.setAttribute?.("aria-hidden", "true");
  element_76d22f.innerHTML = STORY_TIME_ICON_SVG;
  return element_76d22f;
}
export function beginStoryClipTimePillEdit({
  pill: element_28639f,
  documentObject = globalThis.document,
  onCommit = null
} = {}) {
  if (!element_28639f || !documentObject?.createElement) {
    return null;
  }
  const element_5869f6 = element_28639f.querySelector?.(".story-time-pill-input");
  if (element_5869f6) {
    element_5869f6.focus?.();
    element_5869f6.select?.();
    return element_5869f6;
  }
  const _0x595cfe = element_28639f.querySelector?.(".ref-pill-label");
  if (!_0x595cfe || typeof element_28639f.replaceChild !== "function") {
    return null;
  }
  const storyClipTimeLabel = normalizeStoryClipTimeLabel(element_28639f.dataset?.label || _0x595cfe.textContent);
  const element = documentObject.createElement("input");
  element.className = "story-time-pill-input";
  element.type = "text";
  element.inputMode = "decimal";
  element.value = storyClipTimeLabel.replace(/s$/i, "");
  element.autocomplete = "off";
  element.spellcheck = false;
  element.dataset.promptPillInlineEditor = "true";
  element.setAttribute?.("aria-label", "片段时间（秒）");
  let _0x4321aa = false;
  const _0x130b66 = _0x40ae73 => {
    if (_0x4321aa) {
      return;
    }
    _0x4321aa = true;
    const _0x363394 = _0x40ae73 ? normalizeStoryClipTimeLabel(element.value, storyClipTimeLabel) : storyClipTimeLabel;
    const element2 = documentObject.createElement("span");
    element2.className = "ref-pill-label";
    element2.textContent = _0x363394;
    if (element.parentNode === element_28639f) {
      element_28639f.replaceChild(element2, element);
    }
    element_28639f.dataset.label = _0x363394;
    element_28639f.classList?.remove?.("is-editing");
    if (_0x40ae73 && _0x363394 !== storyClipTimeLabel && typeof onCommit === "function") {
      onCommit(_0x363394);
    }
  };
  element.addEventListener?.("keydown", event => {
    if (event.key === "Enter") {
      event.preventDefault?.();
      _0x130b66(true);
      return;
    }
    if (event.key === "Escape") {
      event.preventDefault?.();
      _0x130b66(false);
    }
  });
  element.addEventListener?.("blur", () => _0x130b66(true));
  element_28639f.replaceChild(element, _0x595cfe);
  element_28639f.classList?.add?.("is-editing");
  element.focus?.();
  element.select?.();
  return element;
}
export function resolveStoryClipPromptPillPresentation(_0x52c684, _0xdc1fe4 = [], _0x395dff = []) {
  const text = normalizeText(_0x52c684?.dataset?.assetId || _0x52c684?.getAttribute?.("data-asset-id"));
  const text2 = normalizeText(_0x52c684?.dataset?.promptPillKind || _0x52c684?.getAttribute?.("data-prompt-pill-kind"));
  if (text2 === "time" || text === STORY_TIME_MENTION_ASSET_ID) {
    return {
      pillKind: "time",
      missingAsset: false
    };
  }
  if (text.startsWith(STORY_CLIP_FRAME_MENTION_PREFIX)) {
    return {
      pillKind: "frame",
      missingAsset: !resolveStoryClipFrameMentionRef(_0x52c684, _0x395dff)
    };
  }
  if (!text.startsWith(STORY_ASSET_NODE_PREFIX)) {
    return {
      pillKind: "",
      missingAsset: false
    };
  }
  return {
    pillKind: "",
    missingAsset: !resolveStoryClipAssetMentionRef(_0x52c684, _0xdc1fe4)
  };
}
export function syncStoryClipPromptPillPresentation(_0x7a1829, _0x426597 = [], _0x3c776d = []) {
  _0x7a1829?.querySelectorAll?.(".ref-pill")?.forEach?.(element_2fedad => {
    syncStoryClipPromptPillHoverTarget(element_2fedad);
    const storyClipPromptPillPresentation = resolveStoryClipPromptPillPresentation(element_2fedad, _0x426597, _0x3c776d);
    if (storyClipPromptPillPresentation.pillKind === "time") {
      element_2fedad.dataset.promptPillKind = "time";
      element_2fedad.classList?.add?.("story-time-pill");
    }
    if (storyClipPromptPillPresentation.missingAsset) {
      element_2fedad.dataset.refUnresolved = "true";
      element_2fedad.classList?.add?.("ref-pill--unresolved");
      element_2fedad.setAttribute?.("data-tooltip", "缺少图片素材");
      element_2fedad.removeAttribute?.("title");
      return;
    }
    const text = normalizeText(element_2fedad?.dataset?.assetId);
    if (text.startsWith(STORY_ASSET_NODE_PREFIX) || text.startsWith(STORY_CLIP_FRAME_MENTION_PREFIX)) {
      delete element_2fedad.dataset.refUnresolved;
      element_2fedad.classList?.remove?.("ref-pill--unresolved");
      element_2fedad.removeAttribute?.("data-tooltip");
      element_2fedad.removeAttribute?.("data-native-title");
      element_2fedad.removeAttribute?.("data-tooltip-source");
      element_2fedad.removeAttribute?.("title");
    }
  });
}
export function renderStoryClipPromptMentions(_0x329077, {
  assets = [],
  episode = null,
  clipFrames = []
} = {}) {
  const _0x210107 = protectStoryH3LiteralTags(_0x329077);
  const _0x3f9fb1 = protectStoryPromptPills(_0x210107.source);
  const _0x2a34cf = episode?.replication ? assets : [];
  for (const _0x52a9de of _0x3f9fb1.pills) {
    const storyAssetMentionId = parseStoryAssetMentionId(_0x52a9de.html.match(/\bdata-asset-id="([^"]+)"/u)?.[1]);
    const _0x3e66ce = storyAssetMentionId && assets.find(_0x484e00 => _0x484e00.id === storyAssetMentionId.assetId);
    const _0x57cd8a = _0x3e66ce?.appearances?.find(_0x31d969 => _0x31d969.id === storyAssetMentionId.appearanceId);
    const storyReplicationCharacterDisplayLabel = _0x2a34cf.length && getStoryReplicationCharacterDisplayLabel(_0x3e66ce, _0x57cd8a, assets);
    if (storyReplicationCharacterDisplayLabel) {
      _0x52a9de.html = _0x52a9de.html.replace(/\bdata-label="[^"]*"/u, "data-label=\"" + escapeHtml(storyReplicationCharacterDisplayLabel) + "\"");
      _0x52a9de.html = /class="ref-pill-label"/u.test(_0x52a9de.html) ? _0x52a9de.html.replace(/(<span\b[^>]*class="ref-pill-label"[^>]*>)[\s\S]*?(<\/span>)/u, (_0x3f1c7e, _0x300827, _0x2bb65c) => "" + _0x300827 + escapeHtml(storyReplicationCharacterDisplayLabel) + _0x2bb65c) : _0x52a9de.html.replace(/>[^<>]*<\/span>$/u, ">" + escapeHtml(storyReplicationCharacterDisplayLabel) + "</span>");
    }
  }
  const source = _0x3f9fb1.source;
  if (!source) {
    return source;
  }
  const storyClipMentionCandidates = buildStoryClipMentionCandidates({
    assets: assets,
    episode: episode,
    clipFrames: clipFrames
  });
  const map = new Map();
  storyClipMentionCandidates.forEach(_0x21d52a => {
    const text = normalizeText(_0x21d52a.label);
    if (text && !map.has(text)) {
      map.set(text, _0x21d52a);
    }
    const _0x14c98e = Array.isArray(_0x21d52a.mentionVariants) ? _0x21d52a.mentionVariants : [];
    _0x14c98e.forEach(_0x47522d => {
      const text2 = normalizeText(_0x47522d?.pillLabel || _0x47522d?.label);
      if (text2) {
        map.set(text2, _0x47522d);
      }
      if (_0x47522d?.sourcePillLabel) {
        map.set(_0x47522d.sourcePillLabel, _0x47522d);
      }
    });
  });
  const _0x59433d = [...map.keys()].filter(Boolean).sort((_0x471d1a, _0x29f32a) => _0x29f32a.length - _0x471d1a.length);
  const _0x44b903 = _0x59433d.length ? "@(?:" + _0x59433d.map(escapeRegExp).join("|") + ")" : "(?!)";
  const regExp = new RegExp("(" + _0x44b903 + ")|(⏱\\s*-?\\d+(?:\\.\\d+)?\\s*(?:s|秒))", "gi");
  const _0x5b4b67 = (_0x2a0769, {
    escapeText = true
  } = {}) => {
    regExp.lastIndex = 0;
    let _0x5291c1 = 0;
    let _0x46a7da = "";
    let _0x18fe97 = null;
    const _0x37f066 = _0x1af993 => escapeText ? escapeHtml(_0x1af993) : _0x1af993;
    while (_0x18fe97 = regExp.exec(_0x2a0769)) {
      _0x46a7da += _0x37f066(_0x2a0769.slice(_0x5291c1, _0x18fe97.index));
      if (_0x18fe97[1]) {
        const _0x1d6dff = _0x18fe97[1].slice(1);
        const _0x53a55e = map.get(_0x1d6dff);
        _0x46a7da += _0x53a55e ? renderStoryAssetMentionPill(_0x53a55e, _0x2a34cf) : _0x37f066(_0x18fe97[0]);
      } else {
        _0x46a7da += renderStoryTimeMentionPill(_0x18fe97[2]);
      }
      _0x5291c1 = _0x18fe97.index + _0x18fe97[0].length;
    }
    _0x46a7da += _0x37f066(_0x2a0769.slice(_0x5291c1));
    return _0x46a7da;
  };
  if (_0x3f9fb1.pills.length || /<[a-z][\s\S]*>/i.test(source)) {
    return _0x210107.restore(_0x3f9fb1.restore(source.split(/(<[^>]+>)/gu).map(_0xcb7c26 => _0xcb7c26.startsWith("<") ? _0xcb7c26 : _0x5b4b67(_0xcb7c26, {
      escapeText: false
    })).join("")));
  }
  return _0x210107.restore(_0x3f9fb1.restore(_0x5b4b67(source)));
}
export function resolveStoryClipPromptAssetRefs(_0x779f, {
  assets = [],
  episode = null,
  clipFrames = [],
  resolveExternalAssetRef = null,
  voiceAssetIds = null
} = {}) {
  const _0x2f0c5e = renderStoryClipPromptMentions(_0x779f, {
    assets: assets,
    episode: episode,
    clipFrames: clipFrames
  });
  const _0x4b1f24 = /<span\b[^>]*\bclass\s*=\s*(["'])[^"']*\bref-pill\b[^"']*\1[^>]*>/gi;
  const _0x5c8ba6 = (_0x4d59ad, _0x3d907d) => {
    const _0x30ae49 = _0x4d59ad.match(new RegExp("\\b" + _0x3d907d + "\\s*=\\s*([\"'])(.*?)\\1", "i"));
    return normalizeText(_0x30ae49?.[2]).replace(/&quot;/gi, "\"").replace(/&#39;|&apos;/gi, "'").replace(/&lt;/gi, "<").replace(/&gt;/gi, ">").replace(/&amp;/gi, "&");
  };
  const _0xbb4d77 = [];
  const set = new Set();
  const _0x2387e9 = voiceAssetIds == null ? null : new Set([...voiceAssetIds].map(normalizeText).filter(Boolean));
  let _0x246dd7 = null;
  while (_0x246dd7 = _0x4b1f24.exec(_0x2f0c5e)) {
    const _0x2c9b6e = _0x246dd7[0];
    const _0x18b2cc = _0x5c8ba6(_0x2c9b6e, "data-asset-id");
    if (!_0x18b2cc) {
      continue;
    }
    const storyAssetIdFromMentionNodeId = getStoryAssetIdFromMentionNodeId(_0x18b2cc);
    const _0x4fd3af = _0x18b2cc.startsWith(STORY_ASSET_NODE_PREFIX) ? resolveStoryClipAssetMentionRefs({
      dataset: {
        assetId: _0x18b2cc
      }
    }, assets, {
      voiceEnabled: _0x2387e9 && !_0x2387e9.has(storyAssetIdFromMentionNodeId) ? false : getStoryEpisodeCharacterVoiceEnabled(episode, storyAssetIdFromMentionNodeId)
    }) : _0x18b2cc.startsWith(STORY_CLIP_FRAME_MENTION_PREFIX) ? resolveStoryClipFrameMentionRef({
      dataset: {
        assetId: _0x18b2cc
      }
    }, clipFrames) : typeof resolveExternalAssetRef === "function" ? resolveExternalAssetRef({
      assetId: _0x18b2cc,
      itemIndex: Number(_0x5c8ba6(_0x2c9b6e, "data-asset-index"))
    }) : null;
    (Array.isArray(_0x4fd3af) ? _0x4fd3af : [_0x4fd3af]).filter(Boolean).forEach(_0x16add2 => {
      const text = normalizeText(_0x16add2?.type || _0x16add2?.kind);
      const text2 = normalizeText(_0x16add2?.url);
      if (!text || !text2) {
        return;
      }
      const _0x5c357b = text + ":" + text2;
      if (set.has(_0x5c357b)) {
        return;
      }
      set.add(_0x5c357b);
      _0xbb4d77.push(_0x16add2);
    });
  }
  return _0xbb4d77;
}
export function getStoryAssetIdFromMentionNodeId(_0x1d7f4b = "") {
  return parseStoryAssetMentionId(_0x1d7f4b)?.assetId || "";
}
export function getStoryEpisodeCharacterVoiceEnabled(_0x2adf87 = {}, _0x17fc7c = "") {
  const text = normalizeText(_0x17fc7c);
  const characterVoiceEnabledByAssetId = _0x2adf87?.characterVoiceEnabledByAssetId;
  if (!text || !characterVoiceEnabledByAssetId || typeof characterVoiceEnabledByAssetId !== "object" || Array.isArray(characterVoiceEnabledByAssetId) || typeof characterVoiceEnabledByAssetId[text] !== "boolean") {
    return undefined;
  }
  return characterVoiceEnabledByAssetId[text];
}
export function setStoryEpisodeCharacterVoiceEnabled(_0x57be36 = {}, _0x40437a = "", _0x308fbb = false) {
  if (!_0x57be36 || typeof _0x57be36 !== "object" || Array.isArray(_0x57be36)) {
    return false;
  }
  const text = normalizeText(_0x40437a);
  if (!text) {
    return false;
  }
  const characterVoiceEnabledByAssetId = _0x57be36.characterVoiceEnabledByAssetId;
  _0x57be36.characterVoiceEnabledByAssetId = {
    ...(characterVoiceEnabledByAssetId && typeof characterVoiceEnabledByAssetId === "object" && !Array.isArray(characterVoiceEnabledByAssetId) ? characterVoiceEnabledByAssetId : {}),
    [text]: _0x308fbb === true
  };
  return true;
}
export function syncStoryClipPromptPillHoverTarget(_0x2b0294) {
  if (!_0x2b0294?.dataset) {
    return "";
  }
  const storyAssetMentionId = parseStoryAssetMentionId(_0x2b0294.dataset.assetId);
  const assetId = storyAssetMentionId?.assetId || "";
  const _0xb71b3e = storyAssetMentionId?.appearanceId === "__asset__" ? "" : storyAssetMentionId?.appearanceId || "";
  if (assetId) {
    _0x2b0294.dataset.storyAssetHoverId = assetId;
  } else {
    delete _0x2b0294.dataset.storyAssetHoverId;
  }
  if (_0xb71b3e) {
    _0x2b0294.dataset.storyAssetHoverAppearanceId = _0xb71b3e;
  } else {
    delete _0x2b0294.dataset.storyAssetHoverAppearanceId;
  }
  return assetId;
}
export function resolveStoryClipAssetMentionRef(_0x444f06, _0xfcdd93 = []) {
  const storyAssetMentionId = parseStoryAssetMentionId(_0x444f06?.dataset?.assetId);
  if (!storyAssetMentionId) {
    return null;
  }
  const _0x2584b0 = (Array.isArray(_0xfcdd93) ? _0xfcdd93 : []).find(_0x1d02a1 => normalizeText(_0x1d02a1?.id) === storyAssetMentionId.assetId);
  if (!_0x2584b0) {
    return null;
  }
  const _0x335e35 = storyAssetMentionId.appearanceId === "__asset__" ? null : (Array.isArray(_0x2584b0.appearances) ? _0x2584b0.appearances : []).find(_0x480bc4 => normalizeText(_0x480bc4?.id) === storyAssetMentionId.appearanceId);
  if (storyAssetMentionId.appearanceId !== "__asset__" && !_0x335e35) {
    return null;
  }
  const text = storyAssetMentionId.appearanceId === "__asset__" ? normalizeText(_0x2584b0.imageUrl) : normalizeText(_0x335e35?.imageUrl);
  if (!text) {
    return null;
  }
  return {
    origin: "asset",
    assetId: normalizeText(_0x444f06?.dataset?.assetId),
    storyAssetId: storyAssetMentionId.assetId,
    appearanceId: storyAssetMentionId.appearanceId,
    itemIndex: 0,
    type: "image",
    name: normalizeText(_0x2584b0.name) || "本集素材",
    label: normalizeText(_0x2584b0.name) || "本集素材",
    url: text,
    thumbUrl: text,
    nodeData: {
      type: "source-image",
      imageUrl: text
    }
  };
}
export function getStoryClipMentionVoiceState(_0x48e7bd, _0xedd770 = [], {
  voiceEnabled: _0x4cfe0d
} = {}) {
  const storyAssetMentionId = parseStoryAssetMentionId(_0x48e7bd?.dataset?.assetId);
  const _0x4295c5 = storyAssetMentionId ? (Array.isArray(_0xedd770) ? _0xedd770 : []).find(_0x2b9f9d => normalizeText(_0x2b9f9d?.id) === storyAssetMentionId.assetId) : null;
  const _0x433433 = _0x4295c5?.kind === "character" ? normalizeStoryCharacterVoiceReference(_0x4295c5?.voiceReference) : null;
  const text = normalizeText(_0x433433?.audioUrl || _0x433433?.localPath);
  const _0x4e953e = Boolean(_0x4295c5 && text);
  const text2 = normalizeText(_0x48e7bd?.dataset?.storyVoiceEnabled);
  const _0x25a896 = typeof _0x4cfe0d === "boolean" ? _0x4cfe0d : text2 !== "false";
  return {
    available: _0x4e953e,
    enabled: _0x4e953e && _0x25a896,
    asset: _0x4295c5,
    voiceReference: _0x433433,
    url: text
  };
}
export function setStoryClipMentionVoiceEnabled(element_eb25a8, _0x2ddea8 = [], _0x3e5326 = false) {
  if (!element_eb25a8?.dataset) {
    return getStoryClipMentionVoiceState(element_eb25a8, _0x2ddea8);
  }
  const storyClipMentionVoiceState = getStoryClipMentionVoiceState(element_eb25a8, _0x2ddea8);
  if (storyClipMentionVoiceState.available && _0x3e5326 === true) {
    element_eb25a8.dataset.storyVoiceEnabled = "true";
  } else if (storyClipMentionVoiceState.available) {
    element_eb25a8.dataset.storyVoiceEnabled = "false";
  } else {
    delete element_eb25a8.dataset.storyVoiceEnabled;
    element_eb25a8.removeAttribute?.("data-story-voice-enabled");
  }
  return getStoryClipMentionVoiceState(element_eb25a8, _0x2ddea8);
}
export function resolveStoryClipAssetMentionRefs(_0x48fa28, _0x348993 = [], {
  voiceEnabled: _0x42c9cd,
  clipFrames = [],
  resolveExternalAssetRef = null
} = {}) {
  const storyClipFrameMentionRef = resolveStoryClipFrameMentionRef(_0x48fa28, clipFrames);
  if (storyClipFrameMentionRef) {
    return storyClipFrameMentionRef;
  }
  const text = normalizeText(_0x48fa28?.dataset?.assetId);
  if (!text.startsWith(STORY_ASSET_NODE_PREFIX) && typeof resolveExternalAssetRef === "function") {
    return resolveExternalAssetRef({
      assetId: text,
      itemIndex: Number(_0x48fa28?.dataset?.assetIndex || 0)
    });
  }
  const _0x294c18 = [];
  const storyClipAssetMentionRef = resolveStoryClipAssetMentionRef(_0x48fa28, _0x348993);
  if (storyClipAssetMentionRef) {
    _0x294c18.push(storyClipAssetMentionRef);
  }
  const storyClipMentionVoiceState = getStoryClipMentionVoiceState(_0x48fa28, _0x348993, {
    voiceEnabled: _0x42c9cd
  });
  if (storyClipMentionVoiceState.enabled) {
    const text2 = normalizeText(storyClipMentionVoiceState.asset?.id);
    _0x294c18.push({
      origin: "asset",
      assetId: "" + STORY_CHARACTER_VOICE_NODE_PREFIX + encodeURIComponent(text2),
      storyAssetId: text2,
      itemIndex: 0,
      type: "audio",
      name: (normalizeText(storyClipMentionVoiceState.asset?.name) || "角色") + " · 声音参考",
      label: normalizeText(storyClipMentionVoiceState.asset?.name) || "角色声音",
      url: storyClipMentionVoiceState.url,
      audioUrl: storyClipMentionVoiceState.url,
      localPath: normalizeText(storyClipMentionVoiceState.voiceReference?.localPath),
      placeholderTypeLabel: "声音",
      nodeData: {
        type: "source-audio",
        audioUrl: storyClipMentionVoiceState.url,
        localPath: normalizeText(storyClipMentionVoiceState.voiceReference?.localPath)
      }
    });
  }
  if (_0x294c18.length === 0) {
    return null;
  }
  if (_0x294c18.length === 1) {
    return _0x294c18[0];
  } else {
    return _0x294c18;
  }
}
