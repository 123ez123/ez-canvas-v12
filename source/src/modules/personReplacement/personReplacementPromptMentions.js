import { sanitizePromptHtmlForCommit } from "../nodePromptShared.js";
import { resolveAssetMentionRef } from "../assetMentionRegistry.js";
import { getWorkspaceAssetAppearances } from "../workspaceAssetAppearance.js";
import { localPathToUrl } from "../../utils/localMediaPath.js";
import { buildPersonReplacementPromptPackage } from "./personReplacementPromptCompiler.js";
import { PERSON_REPLACEMENT_PROMPT_MODE_MANUAL } from "./personReplacementPromptMode.js";
import { resolvePersonReplacementLocationGuidePreview } from "./personReplacementLocationGuideSvg.js";
export const PERSON_REPLACEMENT_PROMPT_ASSET_PREFIX = "person-replacement-asset:";
function normalizeText(_0x4cc936, _0x290447 = "") {
  const _0x46f35b = String(_0x4cc936 ?? "").trim();
  return _0x46f35b || _0x290447;
}
function normalizeMediaUrl(_0x47eed9) {
  const text = normalizeText(_0x47eed9);
  if (!text) {
    return "";
  }
  return localPathToUrl(text) || text;
}
function escapeHtml(_0x5bb7e5) {
  return String(_0x5bb7e5 ?? "").replaceAll("&", "&amp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;").replaceAll("\"", "&quot;").replaceAll("'", "&#039;");
}
function encodeMentionPart(_0x7293bf, _0x3b889b = "__asset__") {
  return encodeURIComponent(normalizeText(_0x7293bf, _0x3b889b));
}
function buildMentionId(_0x2a8f40, _0x5579ba, _0x5977b0 = "__asset__") {
  return "" + PERSON_REPLACEMENT_PROMPT_ASSET_PREFIX + encodeURIComponent(_0x2a8f40) + ":" + encodeMentionPart(_0x5579ba) + ":" + encodeMentionPart(_0x5977b0);
}
function parseMentionId(_0x4e08c0 = "") {
  const text = normalizeText(_0x4e08c0);
  if (!text.startsWith(PERSON_REPLACEMENT_PROMPT_ASSET_PREFIX)) {
    return null;
  }
  const _0x1293ca = text.slice(PERSON_REPLACEMENT_PROMPT_ASSET_PREFIX.length).split(":");
  if (_0x1293ca.length !== 3) {
    return null;
  }
  try {
    const [_0x2a3d65, _0x3aed5b, _0xf96768] = _0x1293ca.map(_0x5e48a9 => decodeURIComponent(_0x5e48a9));
    if (_0x2a3d65 && _0x3aed5b) {
      return {
        kind: _0x2a3d65,
        assetId: _0x3aed5b,
        itemId: _0xf96768
      };
    } else {
      return null;
    }
  } catch {
    return null;
  }
}
function matchesQuery(_0x282b42, _0x3d2b07 = "") {
  const _0x3c1598 = normalizeText(_0x3d2b07).replace(/^@+/, "").toLowerCase();
  if (!_0x3c1598) {
    return true;
  }
  return [_0x282b42?.label, _0x282b42?.subtitle, _0x282b42?.pillLabel, _0x282b42?.assetName, _0x282b42?.menuGroup].map(_0x34add7 => normalizeText(_0x34add7).toLowerCase()).some(_0xd5c4bf => _0xd5c4bf.includes(_0x3c1598));
}
function createImageMentionCandidate({
  kind: _0xa5025f,
  assetId: _0x54f315,
  itemId: _0x4ae998,
  label: _0x1b815d,
  subtitle: _0x4ad87d,
  assetName: _0xcbcf2d,
  thumbUrl: _0x20ce88,
  menuGroup: _0x57d280,
  menuSection: _0x4d6de6,
  sourceItemIndex = 0
} = {}) {
  const text = normalizeText(_0x1b815d, "图片素材");
  const mediaUrl = normalizeMediaUrl(_0x20ce88);
  return {
    origin: "asset",
    menuDirect: true,
    suppressTooltip: true,
    assetId: buildMentionId(_0xa5025f, _0x54f315, _0x4ae998),
    assetIndex: 0,
    type: "image",
    label: text,
    pillLabel: text,
    subtitle: normalizeText(_0x4ad87d),
    assetName: normalizeText(_0xcbcf2d, text),
    thumbUrl: mediaUrl,
    iconType: "image",
    menuPage: "assets",
    menuGroup: _0x57d280,
    menuSection: _0x4d6de6,
    personReplacementAssetKind: _0xa5025f,
    personReplacementSourceItemIndex: sourceItemIndex
  };
}
function getSelectedShot(_0x42c54d = {}) {
  const text = normalizeText(_0x42c54d.workspace?.selectedShotId);
  const _0x66d907 = Array.isArray(_0x42c54d.shots) ? _0x42c54d.shots : [];
  return _0x66d907.find(_0x3f9d90 => normalizeText(_0x3f9d90?.id) === text) || _0x66d907[0] || null;
}
function resolvePromptPackage(_0x2f66ed = {}, {
  promptPackage = null,
  shot = null
} = {}) {
  if (promptPackage) {
    return promptPackage;
  }
  const selectedShot = shot || getSelectedShot(_0x2f66ed);
  if (!selectedShot) {
    return null;
  }
  return buildPersonReplacementPromptPackage({
    project: _0x2f66ed,
    shot: selectedShot
  });
}
function describePromptReference(_0x2e1bb2 = {}, _0x3b21a7 = {}) {
  const _0x41ddf5 = Math.max(1, Number(_0x2e1bb2.slot) || 1);
  const text = normalizeText(_0x2e1bb2.label, "图" + _0x41ddf5);
  if (_0x2e1bb2.role === "source-keyframe") {
    return {
      slotLabel: text,
      subtitle: "当前首帧",
      assetName: "当前首帧"
    };
  }
  if (_0x2e1bb2.role === "person-location-guide") {
    return {
      slotLabel: text,
      subtitle: "主体定位图",
      assetName: "主体定位图"
    };
  }
  const _0x4c2510 = (Array.isArray(_0x3b21a7.characters) ? _0x3b21a7.characters : []).find(_0x1e8e9c => normalizeText(_0x1e8e9c?.id) === normalizeText(_0x2e1bb2.targetCharacterId));
  const text2 = normalizeText(_0x4c2510?.name, "目标形象");
  return {
    slotLabel: text,
    subtitle: text2,
    assetName: text2
  };
}
function buildCurrentReferenceCandidates(_0x3b8ebf = {}, {
  query = "",
  promptPackage = null,
  shot = null
} = {}) {
  const promptPackage2 = resolvePromptPackage(_0x3b8ebf, {
    promptPackage: promptPackage,
    shot: shot
  });
  const _0x194e72 = Array.isArray(promptPackage2?.referenceImages) ? promptPackage2.referenceImages : [];
  return _0x194e72.filter(_0x209013 => normalizeMediaUrl(_0x209013?.ref)).map((_0x2ecfa6, _0x1fd7f8) => {
    const _0x394856 = Math.max(1, Number(_0x2ecfa6.slot) || _0x1fd7f8 + 1);
    const {
      slotLabel: slotLabel,
      subtitle: subtitle,
      assetName: assetName
    } = describePromptReference(_0x2ecfa6, _0x3b8ebf);
    return createImageMentionCandidate({
      kind: "reference",
      assetId: String(_0x394856),
      itemId: normalizeText([_0x2ecfa6.role, _0x2ecfa6.targetCharacterId, _0x2ecfa6.targetAppearanceId].filter(Boolean).join(":"), String(_0x1fd7f8)),
      label: slotLabel,
      subtitle: subtitle,
      assetName: assetName,
      thumbUrl: _0x2ecfa6.role === "person-location-guide" ? resolvePersonReplacementLocationGuidePreview(_0x2ecfa6.ref) : _0x2ecfa6.ref,
      menuGroup: "当前入参",
      menuSection: "图像"
    });
  }).filter(_0x33ed2c => matchesQuery(_0x33ed2c, query));
}
function buildProjectAssetCandidates(_0x561569 = {}) {
  return (Array.isArray(_0x561569.characters) ? _0x561569.characters : []).map(_0xabbb66 => {
    const _0x55ddfd = getWorkspaceAssetAppearances(_0xabbb66).filter(_0x37e48f => normalizeText(_0x37e48f?.imageUrl));
    if (!_0x55ddfd.length) {
      return null;
    }
    const _0x737290 = Math.max(0, Math.min(_0x55ddfd.length - 1, Math.trunc(Number(_0x561569.workspace?.assetAppearanceIndexes?.[_0xabbb66.id]) || 0)));
    const _0x35715b = _0x55ddfd.map(_0x17a91b => createImageMentionCandidate({
      kind: "character",
      assetId: _0xabbb66.id,
      itemId: _0x17a91b.id,
      label: normalizeText(_0xabbb66.name, "人物素材") + " · " + normalizeText(_0x17a91b.name, "形象"),
      subtitle: "项目素材",
      assetName: normalizeText(_0xabbb66.name, "人物素材"),
      thumbUrl: _0x17a91b.imageUrl,
      menuGroup: "项目素材",
      menuSection: "人物"
    }));
    return {
      ..._0x35715b[_0x737290],
      mentionVariants: _0x35715b,
      mentionVariantIndex: _0x737290
    };
  }).filter(_0xb717bd => _0xb717bd && matchesQuery(_0xb717bd));
}
function buildProjectSceneCandidates(_0x57dd08 = {}, _0x132a33 = "") {
  return (Array.isArray(_0x57dd08.scenes) ? _0x57dd08.scenes : []).map(_0x503caa => {
    const _0x954153 = getWorkspaceAssetAppearances(_0x503caa).filter(_0x45e0d1 => normalizeText(_0x45e0d1?.imageUrl));
    if (!_0x954153.length) {
      return null;
    }
    const _0x168eeb = Math.max(0, Math.min(_0x954153.length - 1, Math.trunc(Number(_0x57dd08.workspace?.assetAppearanceIndexes?.[_0x503caa.id]) || 0)));
    const _0x4ca7d7 = _0x954153.map(_0x299790 => createImageMentionCandidate({
      kind: "scene",
      assetId: _0x503caa.id,
      itemId: _0x299790.id,
      label: normalizeText(_0x503caa.name, "场景素材") + " · " + normalizeText(_0x299790.name, "场景图"),
      subtitle: "项目素材",
      assetName: normalizeText(_0x503caa.name, "场景素材"),
      thumbUrl: _0x299790.imageUrl,
      menuGroup: "项目素材",
      menuSection: "场景"
    }));
    return {
      ..._0x4ca7d7[_0x168eeb],
      mentionVariants: _0x4ca7d7,
      mentionVariantIndex: _0x168eeb
    };
  }).filter(_0x5c6243 => _0x5c6243 && matchesQuery(_0x5c6243, _0x132a33));
}
function buildLibraryAssetCandidates(_0x195a00 = {}) {
  return (Array.isArray(_0x195a00.libraryAssets) ? _0x195a00.libraryAssets : []).filter(_0x388415 => normalizeText(_0x388415?.mediaKind || _0x388415?.type).toLowerCase() === "image" && normalizeText(_0x388415?.imageUrl || _0x388415?.sourceUrl)).map(asset => createImageMentionCandidate({
    kind: "library",
    assetId: normalizeText(asset.sourceAssetId || asset.assetId || asset.id),
    itemId: normalizeText(asset.sourceItemIndex ?? asset.itemIndex, "0"),
    sourceItemIndex: Math.max(0, Math.trunc(Number(asset.sourceItemIndex ?? asset.itemIndex) || 0)),
    label: normalizeText(asset.name, "画布图片"),
    subtitle: normalizeText(asset.assetName, "总素材"),
    assetName: normalizeText(asset.assetName, "总素材"),
    thumbUrl: asset.imageUrl || asset.thumbnailUrl || asset.sourceUrl,
    menuGroup: "总素材",
    menuSection: "图片"
  })).filter(_0xdb29e8 => _0xdb29e8);
}
export function buildPersonReplacementPromptMentionCandidates(_0x5bbdae = {}, {
  query = "",
  promptPackage = null,
  shot = null
} = {}) {
  const _0x577cfe = (shot || getSelectedShot(_0x5bbdae))?.replacementPromptMode === PERSON_REPLACEMENT_PROMPT_MODE_MANUAL;
  return [...buildCurrentReferenceCandidates(_0x5bbdae, {
    query: query,
    promptPackage: promptPackage,
    shot: shot
  }), ...buildProjectSceneCandidates(_0x5bbdae, query), ...(_0x577cfe ? [...buildProjectAssetCandidates(_0x5bbdae), ...buildLibraryAssetCandidates(_0x5bbdae)].filter(_0x391221 => matchesQuery(_0x391221, query)) : [])];
}
export function resolvePersonReplacementPromptMentionRef(_0x204656, {
  project = {},
  promptPackage = null,
  shot = null,
  resolveExternalAssetRef = resolveAssetMentionRef
} = {}) {
  const mentionId = parseMentionId(_0x204656?.dataset?.assetId || _0x204656?.getAttribute?.("data-asset-id"));
  if (!mentionId) {
    if (typeof resolveExternalAssetRef !== "function") {
      return null;
    }
    return resolveExternalAssetRef({
      assetId: _0x204656?.dataset?.assetId || _0x204656?.getAttribute?.("data-asset-id"),
      itemIndex: Number(_0x204656?.dataset?.assetIndex || _0x204656?.getAttribute?.("data-asset-index") || 0)
    });
  }
  if (mentionId.kind === "reference") {
    const promptPackage2 = resolvePromptPackage(project, {
      promptPackage: promptPackage,
      shot: shot
    });
    const _0x44e7a = Array.isArray(promptPackage2?.referenceImages) ? promptPackage2.referenceImages : [];
    const _0x38cdd2 = _0x44e7a.find(_0x1d409f => [_0x1d409f.role, _0x1d409f.targetCharacterId, _0x1d409f.targetAppearanceId].filter(Boolean).join(":") === mentionId.itemId);
    const mediaUrl = normalizeMediaUrl(_0x38cdd2?.ref);
    if (!_0x38cdd2 || !mediaUrl) {
      return null;
    }
    const {
      slotLabel: slotLabel,
      subtitle: subtitle
    } = describePromptReference(_0x38cdd2, project);
    return {
      origin: "asset",
      assetId: mentionId.assetId,
      itemIndex: 0,
      type: "image",
      name: slotLabel + " · " + subtitle,
      label: slotLabel,
      referenceSlot: _0x38cdd2.slot,
      url: mediaUrl,
      thumbUrl: mediaUrl,
      nodeData: {
        type: "source-image",
        imageUrl: mediaUrl
      }
    };
  }
  if (mentionId.kind === "character") {
    const _0x992127 = (Array.isArray(project.characters) ? project.characters : []).find(_0x168b24 => normalizeText(_0x168b24?.id) === mentionId.assetId);
    const _0x147ca9 = getWorkspaceAssetAppearances(_0x992127).find(_0x5423ee => normalizeText(_0x5423ee?.id) === mentionId.itemId);
    const mediaUrl = normalizeMediaUrl(_0x147ca9?.imageUrl);
    if (!_0x992127 || !_0x147ca9 || !mediaUrl) {
      return null;
    }
    return {
      origin: "asset",
      assetId: mentionId.assetId,
      itemIndex: 0,
      type: "image",
      name: normalizeText(_0x992127.name, "人物素材") + " · " + normalizeText(_0x147ca9.name, "形象"),
      label: normalizeText(_0x992127.name, "人物素材") + " · " + normalizeText(_0x147ca9.name, "形象"),
      url: mediaUrl,
      thumbUrl: mediaUrl,
      nodeData: {
        type: "source-image",
        imageUrl: mediaUrl
      }
    };
  }
  if (mentionId.kind === "scene") {
    const _0x17b7bd = (Array.isArray(project.scenes) ? project.scenes : []).find(_0x182e14 => normalizeText(_0x182e14?.id) === mentionId.assetId);
    const _0x4407e1 = getWorkspaceAssetAppearances(_0x17b7bd).find(_0x2352db => normalizeText(_0x2352db?.id) === mentionId.itemId);
    const mediaUrl = normalizeMediaUrl(_0x4407e1?.imageUrl);
    if (!_0x17b7bd || !_0x4407e1 || !mediaUrl) {
      return null;
    }
    return {
      origin: "asset",
      assetId: mentionId.assetId,
      itemIndex: 0,
      type: "image",
      name: normalizeText(_0x17b7bd.name, "场景素材") + " · " + normalizeText(_0x4407e1.name, "场景图"),
      label: normalizeText(_0x17b7bd.name, "场景素材") + " · " + normalizeText(_0x4407e1.name, "场景图"),
      url: mediaUrl,
      thumbUrl: mediaUrl,
      nodeData: {
        type: "source-image",
        imageUrl: mediaUrl
      }
    };
  }
  if (mentionId.kind === "library") {
    const _0x5ae4e0 = Math.max(0, Math.trunc(Number(mentionId.itemId) || 0));
    const _0x41f131 = (Array.isArray(project.libraryAssets) ? project.libraryAssets : []).find(_0x180ef8 => normalizeText(_0x180ef8?.sourceAssetId || _0x180ef8?.assetId || _0x180ef8?.id) === mentionId.assetId && Math.max(0, Math.trunc(Number(_0x180ef8?.sourceItemIndex ?? _0x180ef8?.itemIndex) || 0)) === _0x5ae4e0);
    const mediaUrl = normalizeMediaUrl(_0x41f131?.sourceUrl || _0x41f131?.imageUrl);
    if (!_0x41f131 || !mediaUrl) {
      return null;
    }
    return {
      origin: "asset",
      assetId: mentionId.assetId,
      itemIndex: _0x5ae4e0,
      type: "image",
      name: normalizeText(_0x41f131.name, "画布图片"),
      label: normalizeText(_0x41f131.name, "画布图片"),
      url: mediaUrl,
      thumbUrl: normalizeMediaUrl(_0x41f131.imageUrl || _0x41f131.thumbnailUrl || _0x41f131.sourceUrl),
      nodeData: {
        type: "source-image",
        imageUrl: mediaUrl
      }
    };
  }
  return null;
}
export function renderPersonReplacementPromptHtml(_0x27f7b0 = "") {
  const _0x30de06 = String(_0x27f7b0 ?? "");
  if (!_0x30de06) {
    return "";
  }
  if (/<(?:br\b|span\b[^>]*\bref-pill\b)/iu.test(_0x30de06)) {
    return sanitizePromptHtmlForCommit(_0x30de06);
  }
  return escapeHtml(_0x30de06).replace(/\r\n?|\n/gu, "<br>");
}
