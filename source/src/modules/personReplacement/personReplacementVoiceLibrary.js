function normalizeText(_0x3b2cde) {
  return String(_0x3b2cde ?? "").trim();
}
const GENERIC_AUDIO_ITEM_NAMES = new Set(["人声", "声音", "音频", "源音频", "生成音频", "AI音频", "AI 音频"]);
function normalizeItemIndex(_0x13d989) {
  return Math.max(0, Math.trunc(Number(_0x13d989) || 0));
}
function getLibrarySourceKey(_0x15065d = {}) {
  const text = normalizeText(_0x15065d.sourceAssetId || _0x15065d.assetId);
  if (!text) {
    return "";
  }
  return text + ":" + normalizeItemIndex(_0x15065d.sourceItemIndex ?? _0x15065d.itemIndex);
}
export function getPersonReplacementLibraryAudioRef(_0x1b25ed = {}) {
  return normalizeText(_0x1b25ed.audioUrl || _0x1b25ed.sourceUrl || _0x1b25ed.url);
}
export function getPersonReplacementAudioSavedName(_0x220e1e = {}) {
  const text = normalizeText(_0x220e1e.savedName);
  if (text) {
    return text;
  }
  const text2 = normalizeText(_0x220e1e.name);
  const text3 = normalizeText(_0x220e1e.assetName);
  if (text3 && (!text2 || GENERIC_AUDIO_ITEM_NAMES.has(text2))) {
    return text3;
  }
  return text2 || text3 || "未命名音频";
}
export function getPersonReplacementProjectAudioAssets(_0x5abdf2 = {}) {
  return (Array.isArray(_0x5abdf2.audioAssets) ? _0x5abdf2.audioAssets : []).filter(_0x90eb0b => normalizeText(_0x90eb0b?.mediaKind || _0x90eb0b?.type).toLowerCase() === "audio");
}
export function getPersonReplacementVoiceLibraryBoundCharacters(_0x1b4a4e = {}, _0x116971 = {}) {
  const text = normalizeText(_0x116971.id);
  const librarySourceKey = getLibrarySourceKey(_0x116971);
  return (Array.isArray(_0x1b4a4e.characters) ? _0x1b4a4e.characters : []).filter(_0x46dc88 => {
    const voiceReference = _0x46dc88?.voiceReference;
    if (!voiceReference || normalizeText(voiceReference.source).toLowerCase() !== "library") {
      return false;
    }
    if (text && normalizeText(voiceReference.libraryAssetId) === text) {
      return true;
    }
    return Boolean(librarySourceKey && getLibrarySourceKey(voiceReference) === librarySourceKey);
  });
}
export function buildPersonReplacementLibraryVoiceReference(_0x5ac696 = {}, {
  audioUrl = getPersonReplacementLibraryAudioRef(_0x5ac696),
  localPath = "",
  updatedAt = Date.now()
} = {}) {
  const text = normalizeText(audioUrl);
  if (!text) {
    throw new Error("所选音频缺少可用地址。");
  }
  return {
    audioUrl: text,
    localPath: normalizeText(localPath),
    fileName: getPersonReplacementAudioSavedName(_0x5ac696),
    source: "library",
    libraryAssetId: normalizeText(_0x5ac696.id),
    sourceAssetId: normalizeText(_0x5ac696.sourceAssetId || _0x5ac696.assetId),
    sourceItemIndex: normalizeItemIndex(_0x5ac696.sourceItemIndex ?? _0x5ac696.itemIndex),
    updatedAt: updatedAt
  };
}
