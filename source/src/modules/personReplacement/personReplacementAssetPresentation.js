import { renderRequestDebugButton } from "../debugRequestWindow.js";
import { renderAIGenImageModelSelectorMarkup } from "../../components/aigenImage/modelSelector.js";
import { renderAudioPlaybackSurface } from "../../components/audio-node/audioPlaybackSurface.js";
import { getWorkspaceAssetAppearanceStats, getWorkspaceAssetAppearances, getWorkspaceAssetBaseAppearance } from "../workspaceAssetAppearance.js";
import { renderWorkspaceAssetCard, renderWorkspaceAssetLoadingOverlay, renderWorkspaceCardDeleteControl, renderWorkspacePreviewArrow } from "../workspaceAssetPresentation.js";
import { renderWorkspaceActionIcon } from "../workspaceActionIcons.js";
import { renderWorkspaceImageDownloadButton } from "../workspaceImageDownload.js";
import { PERSON_REPLACEMENT_CHARACTER_ASSET_PROMPT_PRESETS } from "./personReplacementImageGeneration.js";
import { PERSON_REPLACEMENT_DEFAULT_IMAGE_MODEL_ID } from "./personReplacementProject.js";
import { getPersonReplacementAudioSavedName, getPersonReplacementLibraryAudioRef } from "./personReplacementVoiceLibrary.js";
function normalizeText(_0x454bef) {
  return String(_0x454bef ?? "").trim();
}
function escapeHtml(_0x48280d) {
  return String(_0x48280d ?? "").replaceAll("&", "&amp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;").replaceAll("\"", "&quot;").replaceAll("'", "&apos;");
}
export function buildPersonReplacementAssetViewState(_0x1eea71) {
  const _0x48020c = ["character", "scene", "audio", "library"].includes(_0x1eea71.workspace.characterAssetTab) ? _0x1eea71.workspace.characterAssetTab : "character";
  const _0xb481ae = _0x48020c === "library";
  const _0xec6795 = _0x48020c === "scene";
  const _0x4bbec1 = _0x48020c === "audio";
  const _0x1d6e05 = _0xb481ae ? _0x1eea71.libraryAssets : _0x4bbec1 ? _0x1eea71.audioAssets : _0xec6795 ? _0x1eea71.scenes : _0x1eea71.characters;
  const _0x2218e5 = _0xb481ae ? _0x1eea71.workspace.selectedLibraryAssetId : _0x4bbec1 ? _0x1eea71.workspace.selectedAudioAssetId : _0xec6795 ? _0x1eea71.workspace.selectedSceneId : _0x1eea71.workspace.selectedCharacterId;
  const _0x4157e2 = _0x1d6e05.find(_0x56ad27 => _0x56ad27.id === _0x2218e5) || _0x1d6e05[0] || null;
  return {
    data: {
      assets: _0x1d6e05,
      project: {}
    },
    assetFilter: _0x48020c,
    selectedAssetId: _0x4157e2?.id || "",
    selectedAssetIds: _0x4bbec1 ? [] : _0x1eea71.workspace.selectedAssetIds,
    assetSelectionMode: _0x4bbec1 ? false : _0x1eea71.workspace.assetSelectionMode,
    assetAppearanceIndexes: _0x1eea71.workspace.assetAppearanceIndexes,
    assetAppearanceMotion: "",
    assetSplitRatio: _0x1eea71.workspace.assetSplitRatio,
    assetDetailSplitRatio: _0x1eea71.workspace.assetDetailSplitRatio,
    generatingAppearanceKeys: _0x1eea71.workspace.generatingAppearanceKeys,
    isBatchGenerating: false,
    batchGeneratingAssetIds: [],
    batchGeneratingAppearanceKeys: [],
    characterVoiceEditor: null,
    characterVoicePanelMotion: "",
    models: {
      image: _0x1eea71.settings.characterImageModelId || PERSON_REPLACEMENT_DEFAULT_IMAGE_MODEL_ID
    },
    imageProvider: _0x1eea71.settings.characterImageProvider || "apimart",
    imageGenerationParams: _0x1eea71.settings.characterImageGenerationParams || {},
    imageGenerationParamsByModel: _0x1eea71.settings.characterImageGenerationParamsByModel || {},
    imageProviderProfileId: _0x1eea71.settings.characterImageProviderProfileId || "",
    imageProviderProfileIdByModel: _0x1eea71.settings.characterImageProviderProfileIdByModel || {},
    assetVoiceUploadLabel: "添加声音",
    allowDeleteAssetAppearance: !_0xec6795 && !_0x4bbec1,
    allowDeleteAssetCard: !_0xb481ae,
    allowAssetRename: !_0xb481ae && !_0xec6795 && !_0x4bbec1,
    allowAssetStyleReference: false,
    hideAssetRoleTag: true,
    hideAssetNameTooltip: true,
    assetGenerateLabel: "生成素材图",
    assetPromptPresetId: _0x1eea71.workspace.assetPromptPresetId,
    assetPromptPresets: PERSON_REPLACEMENT_CHARACTER_ASSET_PROMPT_PRESETS,
    assetPromptPresetLabel: "图1 人设参考"
  };
}
function renderPromptText(_0x448ee1) {
  return escapeHtml(_0x448ee1).replace(/\r\n?|\n/g, "<br>");
}
export function readPersonReplacementAssetPromptText(_0x4fefe4 = null) {
  if (!_0x4fefe4) {
    return "";
  }
  const _0x98bcf4 = [];
  const _0x3ca862 = _0x202092 => {
    if (_0x202092) {
      _0x98bcf4.push(String(_0x202092));
    }
  };
  const _0x4028b1 = (_0x182bc0, {
    root = false
  } = {}) => {
    const _0x2eb2c7 = Number(_0x182bc0?.nodeType);
    if (_0x2eb2c7 === 3) {
      _0x3ca862(_0x182bc0.textContent || "");
      return;
    }
    if (_0x2eb2c7 !== 1 && !root) {
      return;
    }
    const _0x1128e3 = String(_0x182bc0?.tagName || "").toUpperCase();
    if (_0x1128e3 === "BR") {
      _0x3ca862("\n");
      return;
    }
    const _0x2ee3f9 = !root && ["DIV", "P"].includes(_0x1128e3);
    if (_0x2ee3f9 && _0x98bcf4.length && !_0x98bcf4.at(-1).endsWith("\n")) {
      _0x3ca862("\n");
    }
    Array.from(_0x182bc0?.childNodes || []).forEach(_0x3315e3 => _0x4028b1(_0x3315e3));
    if (_0x2ee3f9 && _0x98bcf4.length && !_0x98bcf4.at(-1).endsWith("\n")) {
      _0x3ca862("\n");
    }
  };
  _0x4028b1(_0x4fefe4, {
    root: true
  });
  return _0x98bcf4.join("").replace(/\u00a0/g, " ").replace(/\n{3,}/g, "\n\n").replace(/\n$/g, "");
}
function getSelectedAppearanceIndex(_0x1ffbef = {}, _0x131ed0 = {}) {
  const workspaceAssetAppearances = getWorkspaceAssetAppearances(_0x131ed0);
  if (!workspaceAssetAppearances.length) {
    return 0;
  }
  const _0x760a55 = Math.trunc(Number(_0x1ffbef?.assetAppearanceIndexes?.[_0x131ed0.id]) || 0);
  return Math.max(0, Math.min(workspaceAssetAppearances.length - 1, _0x760a55));
}
function getSelectedAppearance(_0x5aa6b2 = {}, _0x357a10 = {}) {
  const workspaceAssetAppearances = getWorkspaceAssetAppearances(_0x357a10);
  return workspaceAssetAppearances[getSelectedAppearanceIndex(_0x5aa6b2, _0x357a10)] || getWorkspaceAssetBaseAppearance(_0x357a10) || workspaceAssetAppearances[0] || null;
}
function isAppearanceGenerating(_0x3a8853 = {}, _0x15340b = {}, _0x578bc2 = {}) {
  if (normalizeText(_0x578bc2?.error) || normalizeText(_0x578bc2?.imageUrl)) {
    return false;
  }
  const _0x57250c = normalizeText(_0x15340b?.id) + ":" + normalizeText(_0x578bc2?.id);
  return Boolean(_0x57250c !== ":" && (_0x3a8853?.generatingAppearanceKeys?.includes?.(_0x57250c) || _0x3a8853?.isBatchGenerating === true && _0x3a8853?.batchGeneratingAppearanceKeys?.includes?.(_0x57250c)));
}
function isAssetGenerating(_0x399b55 = {}, _0x40c25b = {}) {
  const text = normalizeText(_0x40c25b?.id);
  if (!text) {
    return false;
  }
  if (_0x399b55?.isBatchGenerating === true && _0x399b55?.batchGeneratingAssetIds?.includes?.(text)) {
    return true;
  }
  const map = new Map(getWorkspaceAssetAppearances(_0x40c25b).map(_0x54682e => [normalizeText(_0x54682e?.id), _0x54682e]));
  return (Array.isArray(_0x399b55?.generatingAppearanceKeys) ? _0x399b55.generatingAppearanceKeys : []).some(_0x12e65d => {
    const text2 = normalizeText(_0x12e65d);
    if (!text2.startsWith(text + ":")) {
      return false;
    }
    const _0x2804e7 = map.get(text2.slice(text.length + 1));
    return _0x2804e7 && !normalizeText(_0x2804e7.error);
  });
}
function hasVoiceReference(_0x1268f3 = {}) {
  return Boolean(normalizeText(_0x1268f3?.voiceReference?.audioUrl || _0x1268f3?.voiceReference?.localPath || _0x1268f3?.voiceRef));
}
export function renderPersonReplacementVoicePreviewPlayer(_0x3a1a6c = {}, {
  className = "",
  showWaveform = true
} = {}) {
  if (_0x3a1a6c?.kind !== "character" || _0x3a1a6c?.isLibraryAsset || !hasVoiceReference(_0x3a1a6c)) {
    return "";
  }
  const text = normalizeText(className);
  return "<span class=\"story-character-voice-name-player" + (text ? " " + escapeHtml(text) : "") + "\" data-story-character-voice-player=\"" + escapeHtml(_0x3a1a6c.id) + "\">\n    <button type=\"button\" class=\"story-character-voice-name-play\" data-story-action=\"play-character-voice\" data-story-voice-asset-id=\"" + escapeHtml(_0x3a1a6c.id) + "\" aria-label=\"播放 " + escapeHtml(_0x3a1a6c.name) + " 的声音参考\">\n      <svg class=\"story-character-voice-name-play-icon\" viewBox=\"0 0 20 20\" aria-hidden=\"true\"><path d=\"M7 5.4v9.2l7.2-4.6L7 5.4Z\"/></svg>\n      <svg class=\"story-character-voice-name-pause-icon\" viewBox=\"0 0 20 20\" aria-hidden=\"true\"><path d=\"M6.5 5.5h2.3v9H6.5zM11.2 5.5h2.3v9h-2.3z\"/></svg>\n    </button>\n    " + (showWaveform ? "<span class=\"story-character-voice-waveform\" data-story-character-voice-waveform hidden aria-hidden=\"true\">" + Array.from({
    length: 12
  }, () => "<i></i>").join("") + "</span>" : "") + "\n  </span>";
}
function renderVoiceCapsule(_0x3674bd = {}, _0x32141c = "添加声音") {
  if (_0x3674bd?.kind !== "character" || _0x3674bd?.isLibraryAsset) {
    return "";
  }
  const hasVoiceReference2 = hasVoiceReference(_0x3674bd);
  return "<span class=\"person-replacement-add-voice-menu-wrap\">\n    <button type=\"button\" class=\"story-character-voice-capsule " + (hasVoiceReference2 ? "has-reference" : "is-missing") + "\" data-story-character-voice-capsule data-story-action=\"toggle-character-voice-menu\" aria-label=\"" + escapeHtml(_0x32141c) + "\" aria-haspopup=\"menu\" aria-expanded=\"false\">\n      <span class=\"story-character-voice-icon\"><svg viewBox=\"0 0 24 24\" fill=\"none\" aria-hidden=\"true\"><path d=\"M12 4v16M8.5 7.5v9M15.5 8.5v7M5 10v4M19 10v4\"/></svg></span>\n      <span>" + escapeHtml(_0x32141c) + "</span>\n    </button>\n    <span class=\"person-replacement-add-voice-menu\" role=\"menu\" aria-label=\"添加人物声音\" aria-hidden=\"true\">\n      <button type=\"button\" role=\"menuitem\" data-story-action=\"upload-character-voice\">上传声音</button>\n      <button type=\"button\" role=\"menuitem\" data-story-action=\"choose-character-voice-from-library\">从项目音频添加</button>\n    </span>\n  </span>";
}
function renderPromptPresetPicker(_0x5e65d0 = {}, _0x104198 = "") {
  if (_0x104198 !== "character") {
    return "";
  }
  const _0x3b6971 = Array.isArray(_0x5e65d0.assetPromptPresets) ? _0x5e65d0.assetPromptPresets : [];
  if (!_0x3b6971.length) {
    return "";
  }
  const _0x3c57e4 = _0x3b6971.find(_0x4dc031 => _0x4dc031.id === _0x5e65d0.assetPromptPresetId) || _0x3b6971[0];
  const text = normalizeText(_0x5e65d0.assetPromptPresetLabel) || "生成参考";
  return "<div class=\"story-home-param-picker story-asset-preset-picker\" data-story-asset-preset-picker>\n    <button type=\"button\" class=\"story-home-param-trigger story-menu-trigger story-asset-preset-trigger\" data-story-home-param-trigger=\"asset-preset\" aria-haspopup=\"listbox\" aria-expanded=\"false\">\n      <span>" + escapeHtml(text) + "</span><strong>" + escapeHtml(_0x3c57e4?.label || "选择预设") + "</strong>\n    </button>\n    <div class=\"story-home-param-popover story-asset-preset-popover\" role=\"listbox\" aria-label=\"" + escapeHtml(text) + "\">\n      <strong>" + escapeHtml(text) + "</strong>\n      <div class=\"story-asset-preset-options\">\n        " + _0x3b6971.map(_0x11ccc6 => "<button type=\"button\" class=\"story-asset-preset-option floating-menu-item has-subtitle " + (_0x11ccc6.id === _0x3c57e4?.id ? "active is-selected" : "") + "\" data-story-asset-preset-option=\"" + escapeHtml(_0x11ccc6.id) + "\" data-story-asset-preset-kind=\"character\" role=\"option\" aria-selected=\"" + (_0x11ccc6.id === _0x3c57e4?.id) + "\"><span class=\"fmi-content\"><span class=\"fmi-title\">" + escapeHtml(_0x11ccc6.label) + "</span><small class=\"fmi-sub\">" + escapeHtml(_0x11ccc6.description) + "</small></span></button>").join("") + "\n      </div>\n    </div>\n  </div>";
}
function renderPreviewActions({
  state = {},
  asset = {},
  appearance = {},
  readOnly = false,
  generating = false
} = {}) {
  const _0x4c7c0f = renderWorkspaceImageDownloadButton({
    action: "download-asset-image",
    enabled: Boolean(normalizeText(appearance?.imageUrl) && normalizeText(asset?.mediaKind).toLowerCase() !== "video")
  });
  if (asset.isLibraryAsset || readOnly) {
    if (_0x4c7c0f) {
      return "<div class=\"story-asset-preview-actions\">" + _0x4c7c0f + "</div>";
    } else {
      return "";
    }
  }
  const totalAssetRef = appearance?.totalAssetRef;
  const _0x101979 = totalAssetRef ? "已加入总素材" : "将当前形象加入总素材";
  return "<div class=\"story-asset-preview-actions\">\n    " + _0x4c7c0f + "\n    <button type=\"button\" class=\"story-character-voice-upload-button story-add-to-library-button " + (totalAssetRef ? "is-synced" : "") + "\" data-story-action=\"add-asset-appearance-to-library\" aria-label=\"" + _0x101979 + "\" title=\"" + _0x101979 + "\" " + (generating || totalAssetRef ? "disabled" : "") + ">" + renderWorkspaceActionIcon("addToLibrary") + "</button>\n    <button type=\"button\" class=\"story-upload-replace story-character-voice-upload-button\" data-story-action=\"upload-asset\" aria-label=\"上传替换图片\" title=\"上传替换图片\" " + (generating ? "disabled" : "") + ">" + renderWorkspaceActionIcon("upload") + "</button>\n  </div>";
}
export function renderPersonReplacementAssetCard(_0x2b9a7f, payload, {
  previewAppearance = null,
  statusText = "",
  cardStatusHtml = "",
  draggable = false,
  cardClassName = "",
  cardAttributes = "",
  shellClassName = "",
  preserveShell = false,
  accessoryHtml = "",
  cardMetaHtml = "",
  cardMediaHtml = "",
  fallbackImageUrl = "",
  workspaceAssetLibraryImage = false
} = {}) {
  const _0x4b72eb = payload.isLibraryAsset ? [payload] : getWorkspaceAssetAppearances(payload);
  const _0x3789f2 = payload.isLibraryAsset ? {
    total: 1,
    generated: payload.imageUrl ? 1 : 0,
    failed: 0,
    pending: payload.imageUrl ? 0 : 1
  } : getWorkspaceAssetAppearanceStats(payload);
  const workspaceAssetBaseAppearance = previewAppearance || getWorkspaceAssetBaseAppearance(payload) || _0x4b72eb.find(_0x2c96d0 => normalizeText(_0x2c96d0?.imageUrl)) || _0x4b72eb[0] || payload;
  const isAssetGenerating2 = isAssetGenerating(_0x2b9a7f, payload);
  const _0x40e11d = _0x2b9a7f?.allowAssetRename === true && !payload.isLibraryAsset;
  const _0x5b124c = _0x40e11d ? "data-story-asset-name-id=\"" + escapeHtml(payload.id) + "\" aria-label=\"重命名" + escapeHtml(payload.name || "未命名素材") + "\"" : "";
  const _0x360ae0 = _0x2b9a7f?.hideAssetRoleTag !== true && !["scene", "prop"].includes(normalizeText(payload?.kind)) ? "<small>" + escapeHtml(payload.role || "素材") + "</small>" : "";
  const _0x40369c = normalizeText(payload.kind).toLowerCase();
  const _0x52d9b4 = _0x40369c === "scene" ? "场景" : _0x40369c === "audio" ? "音频" : "人物";
  const _0x5c07f4 = _0x2b9a7f?.allowDeleteAssetCard && !payload.isLibraryAsset && !_0x2b9a7f.assetSelectionMode ? renderWorkspaceCardDeleteControl({
    className: "story-asset-card-delete-trigger",
    ariaLabel: "删除" + _0x52d9b4 + " " + payload.name,
    actionAttributes: {
      "data-story-action": "delete-asset-card",
      "data-story-asset-delete-id": payload.id
    },
    disabled: isAssetGenerating2
  }) : "";
  return renderWorkspaceAssetCard({
    asset: payload,
    appearances: _0x4b72eb,
    previewAppearance: workspaceAssetBaseAppearance,
    stats: _0x3789f2,
    selected: payload.id === _0x2b9a7f?.selectedAssetId,
    selectionMode: _0x2b9a7f?.assetSelectionMode === true,
    checked: _0x2b9a7f?.selectedAssetIds?.includes?.(payload.id) === true,
    loading: isAssetGenerating2,
    draggable: draggable,
    promptPreview: workspaceAssetBaseAppearance?.prompt || payload?.prompt || "",
    statusText: statusText,
    cardStatusHtml: cardStatusHtml,
    cardClassName: cardClassName,
    cardAttributes: cardAttributes,
    shellClassName: shellClassName,
    preserveShell: preserveShell || _0x2b9a7f?.allowDeleteAssetCard === true && !payload.isLibraryAsset,
    accessoryHtml: accessoryHtml,
    cardMetaHtml: cardMetaHtml,
    cardMediaHtml: cardMediaHtml,
    fallbackImageUrl: fallbackImageUrl,
    workspaceAssetLibraryImage: workspaceAssetLibraryImage,
    nameAttributes: _0x5b124c,
    roleHtml: _0x360ae0,
    deleteControlHtml: _0x5c07f4
  });
}
function renderAudioArtwork({
  compact = false
} = {}) {
  return "<span class=\"" + (compact ? "story-asset-card-image " : "") + "person-replacement-audio-artwork" + (compact ? " is-compact" : "") + "\" role=\"img\" aria-label=\"音频素材\">\n    <svg viewBox=\"0 0 24 24\" fill=\"none\" aria-hidden=\"true\"><path d=\"M5 10v4M8.5 7.5v9M12 4v16M15.5 8.5v7M19 10v4\"/></svg>\n    <span>" + (compact ? "音频" : "声音素材") + "</span>\n  </span>";
}
function getCharacterPreview(_0x19c927 = {}) {
  const workspaceAssetBaseAppearance = getWorkspaceAssetBaseAppearance(_0x19c927) || getWorkspaceAssetAppearances(_0x19c927).find(_0x9853ec => normalizeText(_0x9853ec?.imageUrl));
  return {
    imageUrl: normalizeText(workspaceAssetBaseAppearance?.imageUrl),
    name: normalizeText(_0x19c927.name) || "未命名人设"
  };
}
function getAudioAssetDisplayName(_0x1587d9 = {}) {
  return getPersonReplacementAudioSavedName(_0x1587d9);
}
export function renderPersonReplacementAudioAssetCard(_0x4692f2, _0x1305ee, {
  boundCharacters = [],
  showVoiceLibraryConfirm = false
} = {}) {
  const _0x5abda0 = Array.isArray(boundCharacters) ? boundCharacters.length : 0;
  const audioAssetDisplayName = getAudioAssetDisplayName(_0x1305ee);
  const _0x2b00ab = showVoiceLibraryConfirm ? "<button type=\"button\" class=\"story-primary-button person-replacement-audio-card-add-voice\" data-person-replacement-action=\"confirm-character-voice-library\" data-person-replacement-audio-asset-id=\"" + escapeHtml(_0x1305ee.id) + "\" aria-label=\"添加声音：" + escapeHtml(audioAssetDisplayName) + "\">添加声音</button>" : "";
  return renderPersonReplacementAssetCard(_0x4692f2, {
    ..._0x1305ee,
    name: audioAssetDisplayName,
    prompt: ""
  }, {
    cardClassName: "person-replacement-audio-asset-card",
    cardAttributes: "data-person-replacement-audio-library-asset=\"true\"",
    shellClassName: showVoiceLibraryConfirm ? "person-replacement-audio-asset-shell" : "",
    accessoryHtml: _0x2b00ab,
    cardMediaHtml: renderAudioArtwork({
      compact: true
    }),
    cardStatusHtml: "<span>" + (_0x5abda0 ? "已绑定 " + _0x5abda0 + " 个人设" : "未绑定人设") + "</span>"
  });
}
export function renderPersonReplacementAudioAssetDetail(_0x126751, {
  boundCharacters = [],
  selectedCharacterId = ""
} = {}) {
  if (!_0x126751) {
    return "<aside class=\"story-asset-detail story-empty-panel\">\n      <strong>暂无音频素材</strong>\n      <p>请先从总素材将声音加入当前项目。</p>\n    </aside>";
  }
  const text = normalizeText(_0x126751.audioUrl || _0x126751.sourceUrl || _0x126751.url);
  const audioAssetDisplayName = getAudioAssetDisplayName(_0x126751);
  const _0x544ec0 = Array.isArray(boundCharacters) ? boundCharacters : [];
  const _0x23c0bf = _0x544ec0.find(_0x11a8c6 => normalizeText(_0x11a8c6?.id) === normalizeText(selectedCharacterId)) || _0x544ec0[0] || null;
  const _0x23aa97 = _0x23c0bf ? getCharacterPreview(_0x23c0bf) : null;
  const _0x45d595 = _0x544ec0.length > 1;
  const _0x461113 = _0x23c0bf ? _0x544ec0.indexOf(_0x23c0bf) : -1;
  const _0x258dff = _0x23aa97?.imageUrl ? "<img class=\"story-asset-preview\" src=\"" + escapeHtml(_0x23aa97.imageUrl) + "\" alt=\"" + escapeHtml(_0x23aa97.name) + "\" loading=\"lazy\" decoding=\"async\">" : "<div class=\"story-asset-preview story-media-empty\" role=\"img\" aria-label=\"" + (_0x23c0bf ? "已绑定人设暂无图片" : "未绑定人设") + "\"><span>" + (_0x23c0bf ? "暂无人设图片" : "未绑定人设") + "</span></div>";
  return "<aside class=\"story-asset-detail person-replacement-audio-detail\">\n    <div class=\"story-asset-preview-wrap person-replacement-audio-preview-wrap\" data-person-replacement-audio-bound-preview data-person-replacement-audio-bound-wheel=\"" + _0x45d595 + "\" " + (_0x45d595 ? "tabindex=\"0\" aria-label=\"滚动鼠标滚轮或按左右方向键切换已绑定人设\"" : "aria-label=\"" + (_0x23c0bf ? "已绑定 1 个人设" : "未绑定人设") + "\"") + ">\n      <div class=\"story-asset-preview-slide\" data-person-replacement-audio-bound-character-id=\"" + escapeHtml(_0x23c0bf?.id || "") + "\">\n        " + _0x258dff + "\n      </div>\n      " + (_0x45d595 ? "" + renderWorkspacePreviewArrow("previous", {
    action: "previous-audio-bound-character",
    label: "上一个已绑定人设",
    actionAttributes: {
      "data-story-action": "previous-audio-bound-character"
    }
  }) + renderWorkspacePreviewArrow("next", {
    action: "next-audio-bound-character",
    label: "下一个已绑定人设",
    actionAttributes: {
      "data-story-action": "next-audio-bound-character"
    }
  }) : "") + "\n      <div class=\"story-asset-preview-caption\">\n        <div class=\"story-asset-caption-heading\">\n          <span class=\"story-asset-caption-title\"><strong>" + escapeHtml(audioAssetDisplayName) + "</strong></span>\n        </div>\n        <span>" + (_0x23aa97 ? escapeHtml(_0x23aa97.name) + " · " + (_0x461113 + 1) + "/" + _0x544ec0.length : "未绑定人设") + "</span>\n      </div>\n    </div>\n    <div class=\"story-asset-detail-panel-stage is-audio is-settled\">\n      <div class=\"person-replacement-audio-detail-panel\">\n        <strong>声音预览</strong>\n        " + (text ? renderAudioPlaybackSurface({
    audioUrl: text,
    waveformUrl: _0x126751.waveformLocalPath || _0x126751.waveformUrl,
    className: "person-replacement-audio-playback has-reference",
    playLabel: "播放声音素材",
    pauseLabel: "暂停声音素材"
  }) : "<p class=\"person-replacement-audio-unavailable\">该音频缺少可播放地址。</p>") + "\n      </div>\n    </div>\n  </aside>";
}
export function renderPersonReplacementAssetDetail(_0x19f85a, _0x5e08f0, {
  showEmptyDescription = true,
  readOnly = false,
  voiceLibrarySelection = null,
  detailSplitRatio = 50,
  detailSplitterHtml = ""
} = {}) {
  if (!_0x5e08f0) {
    const _0x1c76eb = _0x19f85a?.assetFilter === "library" ? "总素材中还没有可引用的图片或音频。" : "";
    return "<aside class=\"story-asset-detail story-empty-panel\">\n      <strong>暂无可用素材</strong>\n      " + (showEmptyDescription && _0x1c76eb ? "<p>" + _0x1c76eb + "</p>" : "") + "\n    </aside>";
  }
  const _0x4b36bb = _0x5e08f0.isLibraryAsset ? [_0x5e08f0] : getWorkspaceAssetAppearances(_0x5e08f0);
  const selectedAppearanceIndex = getSelectedAppearanceIndex(_0x19f85a, _0x5e08f0);
  const selectedAppearance = getSelectedAppearance(_0x19f85a, _0x5e08f0) || _0x5e08f0;
  const _0x4a5651 = !_0x5e08f0.isLibraryAsset && !readOnly && _0x4b36bb.length > 1;
  const _0x147158 = _0x5e08f0.kind === "character" && !_0x5e08f0.isLibraryAsset && !readOnly;
  const workspaceAssetBaseAppearance = getWorkspaceAssetBaseAppearance(_0x5e08f0);
  const _0x3b6d47 = _0x147158 && (_0x4b36bb.length === 1 ? _0x4b36bb[0]?.id === selectedAppearance?.id : workspaceAssetBaseAppearance?.id === selectedAppearance?.id);
  const isAppearanceGenerating2 = isAppearanceGenerating(_0x19f85a, _0x5e08f0, selectedAppearance);
  const _0x1dfd30 = Boolean(_0x19f85a?.allowDeleteAssetAppearance && _0x4a5651 && !_0x3b6d47);
  const text = normalizeText(selectedAppearance?.imageUrl);
  const _0x21db33 = text ? "<img class=\"story-asset-preview\" src=\"" + escapeHtml(text) + "\" alt=\"" + escapeHtml(_0x5e08f0.name + " · " + (selectedAppearance.name || "形象")) + "\" loading=\"lazy\" decoding=\"async\">" : "<div class=\"story-asset-preview story-media-empty\" role=\"img\" aria-label=\"" + escapeHtml(_0x5e08f0.name + "待生成") + "\"><span>待生成</span></div>";
  const _0x29af62 = _0x19f85a?.allowAssetRename === true && !_0x5e08f0.isLibraryAsset ? " data-story-asset-name-id=\"" + escapeHtml(_0x5e08f0.id) + "\" aria-label=\"重命名" + escapeHtml(_0x5e08f0.name) + "\"" : "";
  const text2 = normalizeText(selectedAppearance?.occurrences || _0x5e08f0?.occurrences) || "当前项目";
  const audioAsset = voiceLibrarySelection?.audioAsset || null;
  const _0x46a5d4 = audioAsset ? getPersonReplacementLibraryAudioRef(audioAsset) : "";
  const _0x41c390 = Boolean(voiceLibrarySelection);
  const _0x138e5b = _0x41c390 ? "<div class=\"story-asset-prompt-field person-replacement-voice-library-playback-field\">\n        " + (_0x46a5d4 ? renderAudioPlaybackSurface({
    audioUrl: _0x46a5d4,
    waveformUrl: audioAsset?.waveformLocalPath || audioAsset?.waveformUrl,
    className: "person-replacement-voice-library-playback has-reference",
    playLabel: "播放" + (audioAsset?.name || "所选声音"),
    pauseLabel: "暂停" + (audioAsset?.name || "所选声音")
  }) : "<div class=\"person-replacement-voice-library-playback-empty\">请从左侧选择声音</div>") + "\n      </div>" : "<div class=\"story-asset-prompt-field\">\n        <div class=\"story-asset-prompt-editor\" data-story-asset-prompt data-story-asset-prompt-asset-id=\"" + escapeHtml(_0x5e08f0.id) + "\" data-story-asset-prompt-appearance-id=\"" + escapeHtml(selectedAppearance.id) + "\" contenteditable=\"" + (_0x5e08f0.isLibraryAsset || readOnly ? "false" : "true") + "\" role=\"textbox\" aria-multiline=\"true\" aria-label=\"形象提示词\" spellcheck=\"false\">" + renderPromptText(_0x5e08f0.isLibraryAsset || readOnly ? _0x5e08f0.description || selectedAppearance.prompt || "" : selectedAppearance.prompt || "") + "</div>\n      </div>";
  const _0x299c14 = _0x5e08f0.isLibraryAsset || readOnly ? "" : _0x41c390 ? "<div class=\"story-asset-generation-bar prompt-panel-footer person-replacement-voice-library-confirm-bar\">\n          <div class=\"story-asset-generation-actions\">\n            <button type=\"button\" class=\"story-asset-generate-button story-primary-button\" data-person-replacement-action=\"confirm-character-voice-library\" " + (_0x46a5d4 ? "" : "disabled") + "><span>确认</span></button>\n          </div>\n        </div>" : "<div class=\"story-asset-generation-bar prompt-panel-footer\">\n          " + renderAIGenImageModelSelectorMarkup({
    modelId: _0x19f85a?.models?.image,
    provider: _0x19f85a?.imageProvider,
    generationParams: _0x19f85a?.imageGenerationParams,
    providerProfileId: _0x19f85a?.imageProviderProfileId,
    providerProfileIdByModel: _0x19f85a?.imageProviderProfileIdByModel,
    showSchemaControls: true,
    className: "story-asset-image-model-selector"
  }) + "\n          <div class=\"story-asset-generation-actions\">\n            " + renderPromptPresetPicker(_0x19f85a, _0x5e08f0.kind) + "\n            " + renderRequestDebugButton("data-story-action=\"debug-generation-asset\"") + "<button type=\"button\" class=\"story-asset-generate-button story-primary-button\" data-story-action=\"generate-asset\" " + (isAppearanceGenerating2 ? "disabled" : "") + "><span>" + (isAppearanceGenerating2 ? "生成中" : escapeHtml(_0x19f85a?.assetGenerateLabel || "生成素材图")) + "</span></button>\n          </div>\n        </div>";
  const _0x2b359b = "<div class=\"story-asset-preview-caption person-replacement-asset-detail-caption\">\n    <div class=\"story-asset-caption-heading\">\n      <span class=\"story-asset-caption-title\"><strong" + _0x29af62 + ">" + escapeHtml(_0x5e08f0.name || "未命名素材") + "</strong>" + renderPersonReplacementVoicePreviewPlayer(_0x5e08f0) + "</span>\n      <span class=\"story-asset-caption-tags\">\n        " + (_0x147158 ? "<button type=\"button\" class=\"story-base-appearance-button " + (_0x3b6d47 ? "is-active" : "") + "\" " + (_0x4a5651 ? "data-story-action=\"set-base-appearance\"" : "disabled") + " aria-pressed=\"" + _0x3b6d47 + "\" aria-disabled=\"" + !_0x4a5651 + "\" title=\"会以基础形象作为参考，生成角色的其他形象\">" + (_0x3b6d47 ? "基础形象" : "设为基础形象") + "</button>" : "") + "\n        " + renderVoiceCapsule(_0x5e08f0, _0x19f85a?.assetVoiceUploadLabel || "添加声音") + "\n        " + (_0x1dfd30 ? "<button type=\"button\" class=\"story-character-voice-capsule story-delete-appearance-button\" data-story-action=\"delete-appearance\">删除形象</button>" : "") + "\n      </span>\n    </div>\n    <span data-story-asset-caption-meta>" + escapeHtml(selectedAppearance.name || _0x5e08f0.role || "素材") + " · " + escapeHtml(text2) + (_0x4a5651 ? " · " + (selectedAppearanceIndex + 1) + "/" + _0x4b36bb.length : "") + "</span>\n  </div>";
  const _0x1b1772 = Math.min(68, Math.max(32, Number(detailSplitRatio) || 50));
  return "<aside class=\"story-asset-detail person-replacement-asset-detail-layout" + (_0x41c390 ? " person-replacement-voice-library-character-detail" : "") + "\" data-person-replacement-asset-detail-layout style=\"--person-replacement-asset-detail-top:" + _0x1b1772 + "%;\"" + (_0x41c390 ? " data-person-replacement-voice-library-character-detail" : "") + ">\n    <div class=\"story-asset-preview-wrap\" data-story-appearance-wheel=\"" + _0x4a5651 + "\" " + (_0x4a5651 ? "tabindex=\"0\" aria-label=\"滚动鼠标滚轮或按左右方向键切换形象\"" : "") + ">\n      <div class=\"story-asset-preview-slide " + (isAppearanceGenerating2 ? "img-preview-loading" : "") + "\" aria-busy=\"" + isAppearanceGenerating2 + "\">\n        " + _0x21db33 + "\n        " + (isAppearanceGenerating2 ? renderWorkspaceAssetLoadingOverlay() : "") + "\n      </div>\n      " + renderPreviewActions({
    state: _0x19f85a,
    asset: _0x5e08f0,
    appearance: selectedAppearance,
    readOnly: readOnly,
    generating: isAppearanceGenerating2
  }) + "\n      " + (_0x4a5651 ? "" + renderWorkspacePreviewArrow("previous", {
    action: "previous-appearance",
    label: "上一个形象",
    actionAttributes: {
      "data-story-action": "previous-appearance"
    }
  }) + renderWorkspacePreviewArrow("next", {
    action: "next-appearance",
    label: "下一个形象",
    actionAttributes: {
      "data-story-action": "next-appearance"
    }
  }) : "") + "\n    </div>\n    " + detailSplitterHtml + "\n    <div class=\"story-asset-detail-panel-stage is-image is-settled\" data-story-asset-detail-panel-stage>\n      <div class=\"story-asset-detail-panel-cube\">\n        <div class=\"story-asset-detail-copy story-asset-detail-panel-face story-asset-detail-panel-face--image\" aria-hidden=\"false\">\n          " + _0x2b359b + "\n          " + _0x138e5b + "\n          " + _0x299c14 + "\n        </div>\n      </div>\n    </div>\n  </aside>";
}
export function renderPersonReplacementBatchGenerationControl(_0x1c6b18 = {}) {
  const _0x1834f9 = Array.isArray(_0x1c6b18?.selectedAssetIds) ? _0x1c6b18.selectedAssetIds.length : 0;
  const _0x43d741 = _0x1c6b18?.isBatchGenerating === true;
  const _0x44e713 = _0x1c6b18?.batchCancelRequested === true;
  const _0xf2355a = _0x43d741 ? _0x44e713 : !_0x1834f9;
  const _0x296716 = _0x1834f9 ? " (" + _0x1834f9 + ")" : "";
  const text = normalizeText(_0x1c6b18?.batchGenerationActionLabel) || "批量生成";
  const _0x127514 = _0x43d741 ? "" + (_0x44e713 ? "正在停止" : "取消运行") + _0x296716 : "" + text + _0x296716;
  const _0x3c700a = ["scene", "prop"].includes(normalizeText(_0x1c6b18?.assetFilter)) ? "image" : "";
  const _0x13d182 = _0x43d741 ? normalizeText(_0x1c6b18.batchCancelAction) || "cancel-asset-batch-generation" : "batch-generate-assets";
  return "<button type=\"button\" class=\"story-primary-button story-asset-batch-trigger\" data-story-action=\"" + escapeHtml(_0x13d182) + "\"" + (_0x3c700a ? " data-story-asset-batch-direct-mode=\"" + _0x3c700a + "\"" : "") + " aria-busy=\"" + _0x43d741 + "\" " + (_0xf2355a ? "disabled" : "") + "><span class=\"story-asset-batch-trigger-label\">" + escapeHtml(_0x127514) + "</span></button>";
}
export function renderPersonReplacementPreviewArrow(_0x57db63, _0x1f8cb0 = {}) {
  return renderWorkspacePreviewArrow(_0x57db63, {
    ..._0x1f8cb0,
    actionAttributes: normalizeText(_0x1f8cb0?.action) ? {
      "data-story-action": _0x1f8cb0.action
    } : {}
  });
}
export function syncPersonReplacementVoicePreviewUi(_0x1c7c50, {
  audioEl = null,
  assetId = ""
} = {}) {
  const _0x5e2aef = Number(audioEl?.duration);
  const _0x346b03 = Number(audioEl?.currentTime);
  const _0x232e69 = Number.isFinite(_0x5e2aef) && _0x5e2aef > 0 ? Math.max(0, Math.min(1, _0x346b03 / _0x5e2aef)) : 0;
  const _0x417ba2 = Boolean(audioEl && audioEl.paused === false && audioEl.ended !== true);
  _0x1c7c50?.querySelectorAll?.("[data-story-character-voice-player]")?.forEach?.(element_194f18 => {
    const _0x130404 = normalizeText(element_194f18.dataset?.storyCharacterVoicePlayer) === normalizeText(assetId);
    const _0x3c9628 = element_194f18.querySelector?.("[data-story-action='play-character-voice']");
    const element_5c4ee4 = element_194f18.querySelector?.("[data-story-character-voice-waveform]");
    element_194f18.classList?.toggle?.("is-active", _0x130404);
    element_194f18.classList?.toggle?.("is-playing", _0x130404 && _0x417ba2);
    _0x3c9628?.setAttribute?.("aria-label", _0x130404 && _0x417ba2 ? "暂停声音参考" : "播放声音参考");
    if (element_5c4ee4) {
      element_5c4ee4.hidden = !_0x130404;
      element_5c4ee4.setAttribute?.("aria-hidden", String(!_0x130404));
      element_5c4ee4.style?.setProperty?.("--story-character-voice-progress", "" + _0x232e69);
      const _0x43cefb = element_5c4ee4.querySelectorAll?.("i") || [];
      _0x43cefb.forEach?.((element_d75c97, _0x5f2957) => {
        element_d75c97.classList?.toggle?.("is-played", _0x130404 && _0x232e69 >= (_0x5f2957 + 1) / _0x43cefb.length);
      });
    }
  });
  return true;
}
