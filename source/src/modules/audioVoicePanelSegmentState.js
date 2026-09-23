import { pickAudioDurationSec } from "../services/audioMetadataService.js";
import { localPathToUrl, normalizeLocalPath } from "../utils/localMediaPath.js";
const AUDIO_VOICE_HISTORY_LIMIT = 5;
export function firstNonEmptyString(..._0x1ebd61) {
  for (const _0x22b661 of _0x1ebd61) {
    const _0x5d68a8 = String(_0x22b661 || "").trim();
    if (_0x5d68a8) {
      return _0x5d68a8;
    }
  }
  return "";
}
export function resolveSegmentLocalAudioUrl(_0x5339a0, _0x100e59) {
  return firstNonEmptyString(_0x5339a0, localPathToUrl(_0x100e59));
}
function normalizeAudioVoiceHistoryEntry(_0x379196 = {}) {
  const localPath = normalizeLocalPath(_0x379196.localPath || _0x379196.convertedAudioLocalPath || "");
  const segmentLocalAudioUrl = resolveSegmentLocalAudioUrl(firstNonEmptyString(_0x379196.audioUrl, _0x379196.src, _0x379196.convertedAudioUrl), localPath);
  if (!segmentLocalAudioUrl && !localPath) {
    return null;
  }
  const _0x43dac3 = Number(_0x379196.createdAt || 0) || Date.now();
  return {
    id: String(_0x379196.id || "audio-voice-history-" + _0x43dac3).trim(),
    createdAt: _0x43dac3,
    modelId: String(_0x379196.modelId || "").trim(),
    modelLabel: String(_0x379196.modelLabel || "").trim(),
    localPath: localPath,
    audioUrl: segmentLocalAudioUrl,
    audioDuration: pickAudioDurationSec(_0x379196.audioDuration, _0x379196.duration)
  };
}
export function normalizeAudioVoiceHistory(_0x366304 = []) {
  const _0x323449 = [];
  const set = new Set();
  for (const _0x4ae7a1 of Array.isArray(_0x366304) ? _0x366304 : []) {
    const audioVoiceHistoryEntry = normalizeAudioVoiceHistoryEntry(_0x4ae7a1);
    if (!audioVoiceHistoryEntry) {
      continue;
    }
    const _0x4cbcfe = audioVoiceHistoryEntry.localPath + "::" + audioVoiceHistoryEntry.audioUrl;
    if (set.has(_0x4cbcfe)) {
      continue;
    }
    set.add(_0x4cbcfe);
    _0x323449.push(audioVoiceHistoryEntry);
  }
  return _0x323449.sort((_0x46d3dd, _0x3e2ab3) => Number(_0x3e2ab3.createdAt || 0) - Number(_0x46d3dd.createdAt || 0)).slice(0, AUDIO_VOICE_HISTORY_LIMIT);
}
export function buildAudioVoiceHistoryEntry(_0x5a50e1 = {}, _0x1ad689 = {}) {
  const _0xf7d39e = Number(_0x1ad689.createdAt || 0) || Date.now();
  return normalizeAudioVoiceHistoryEntry({
    id: _0x1ad689.id || "audio-voice-history-" + _0xf7d39e + "-" + Math.round(Math.random() * 1000),
    createdAt: _0xf7d39e,
    modelId: _0x1ad689.modelId,
    modelLabel: _0x1ad689.modelLabel,
    localPath: _0x5a50e1.localPath,
    audioUrl: firstNonEmptyString(_0x5a50e1.audioUrl, _0x5a50e1.src),
    audioDuration: _0x5a50e1.audioDuration
  });
}
export function prependAudioVoiceHistory(_0x20f48d = [], _0x54bf8a = null) {
  return prependAudioVoiceHistoryEntries(_0x20f48d, _0x54bf8a);
}
export function prependAudioVoiceHistoryEntries(_0x428f74 = [], _0xab4c15 = []) {
  const _0x21d5d0 = Array.isArray(_0xab4c15) ? _0xab4c15 : [_0xab4c15];
  return normalizeAudioVoiceHistory([..._0x21d5d0, ...(Array.isArray(_0x428f74) ? _0x428f74 : [])].filter(Boolean));
}
export function createAudioVoicePayloadError(_0x5c93b2) {
  const error = new Error(_0x5c93b2);
  error.code = _0x5c93b2;
  return error;
}
export function getVisibleAudioVoiceSegments(_0x209b6f = []) {
  return _0x209b6f.filter(response_2db0c6 => response_2db0c6.status !== "removed");
}
function normalizeAudioVoiceModelSelectionMode(_0xa4cc9c) {
  const _0x5133c5 = String(_0xa4cc9c || "").trim().toLowerCase();
  if (_0x5133c5 === "segment" || _0x5133c5 === "global") {
    return _0x5133c5;
  } else {
    return "";
  }
}
function hasAudioVoiceGenerationRecord(response_36a4c6 = {}, _0x2a4b51 = "") {
  const _0x3192c = String(_0x2a4b51 || "").trim();
  return response_36a4c6.isGenerating === true || String(response_36a4c6.status || "").trim().toLowerCase() === "generating" || Number(response_36a4c6.generationStartTime || response_36a4c6.rhTaskStartedAt || 0) > 0 || !!String(response_36a4c6.rhTaskId || "").trim() || Array.isArray(response_36a4c6.convertedAudioHistory) && response_36a4c6.convertedAudioHistory.some(_0x5bdddc => String(_0x5bdddc?.modelId || "").trim() === _0x3192c);
}
export function normalizeAudioVoiceSegmentModelSelection(_0x2d2f0a = {}, _0x58e1d1 = "") {
  const _0x1cf8c8 = String(_0x2d2f0a.voiceModelId || "").trim();
  const _0x2f0a74 = String(_0x2d2f0a.taskModelId || "").trim();
  const audioVoiceModelSelectionMode = normalizeAudioVoiceModelSelectionMode(_0x2d2f0a.voiceModelSelectionMode);
  if (audioVoiceModelSelectionMode) {
    return {
      ..._0x2d2f0a,
      voiceModelId: audioVoiceModelSelectionMode === "segment" ? _0x1cf8c8 : "",
      voiceModelSelectionMode: audioVoiceModelSelectionMode,
      taskModelId: _0x2f0a74
    };
  }
  const _0x36fb53 = String(_0x58e1d1 || "").trim();
  const hasAudioVoiceGenerationRecord2 = !!_0x1cf8c8 && _0x1cf8c8 === _0x36fb53 && (!_0x2f0a74 || _0x2f0a74 === _0x1cf8c8) && hasAudioVoiceGenerationRecord(_0x2d2f0a, _0x1cf8c8);
  if (hasAudioVoiceGenerationRecord2) {
    return {
      ..._0x2d2f0a,
      voiceModelId: "",
      voiceModelSelectionMode: "global",
      taskModelId: _0x2f0a74 || _0x1cf8c8
    };
  }
  return {
    ..._0x2d2f0a,
    voiceModelId: _0x1cf8c8,
    voiceModelSelectionMode: _0x1cf8c8 ? "segment" : "global",
    taskModelId: _0x2f0a74
  };
}
export function cloneAudioVoiceSegment(response_4a092b = {}) {
  const _0x583fa6 = String(response_4a092b.voiceModelId || "").trim();
  const audioVoiceModelSelectionMode = normalizeAudioVoiceModelSelectionMode(response_4a092b.voiceModelSelectionMode) || (_0x583fa6 ? "" : "global");
  return {
    id: String(response_4a092b.id || "segment-" + Date.now()),
    startMs: Number(response_4a092b.startMs || 0),
    endMs: Number(response_4a092b.endMs || 0),
    sourceText: String(response_4a092b.sourceText || ""),
    targetText: String(response_4a092b.targetText || ""),
    ...(String(response_4a092b.speakerId || "").trim() ? {
      speakerId: String(response_4a092b.speakerId).trim()
    } : {}),
    ...(String(response_4a092b.speaker || "").trim() ? {
      speaker: String(response_4a092b.speaker).trim()
    } : {}),
    sourceAudioLocalPath: normalizeLocalPath(response_4a092b.sourceAudioLocalPath || ""),
    sourceAudioUrl: resolveSegmentLocalAudioUrl(response_4a092b.sourceAudioUrl, response_4a092b.sourceAudioLocalPath),
    sourceClipBaseAudioLocalPath: normalizeLocalPath(response_4a092b.sourceClipBaseAudioLocalPath || ""),
    sourceClipBaseAudioUrl: resolveSegmentLocalAudioUrl(response_4a092b.sourceClipBaseAudioUrl, response_4a092b.sourceClipBaseAudioLocalPath),
    sourceClipBaseStartMs: Math.max(0, Math.round(Number(response_4a092b.sourceClipBaseStartMs) || 0)),
    sourceClipBaseEndMs: Math.max(0, Math.round(Number(response_4a092b.sourceClipBaseEndMs) || 0)),
    convertedAudioLocalPath: normalizeLocalPath(response_4a092b.convertedAudioLocalPath || ""),
    convertedAudioUrl: resolveSegmentLocalAudioUrl(response_4a092b.convertedAudioUrl, response_4a092b.convertedAudioLocalPath),
    convertedAudioDuration: pickAudioDurationSec(response_4a092b.convertedAudioDuration, response_4a092b.audioDuration),
    voiceRefNodeId: String(response_4a092b.voiceRefNodeId || ""),
    voiceRefAudioLocalPath: normalizeLocalPath(response_4a092b.voiceRefAudioLocalPath || ""),
    voiceRefAudioUrl: resolveSegmentLocalAudioUrl(response_4a092b.voiceRefAudioUrl, response_4a092b.voiceRefAudioLocalPath),
    voiceRefName: String(response_4a092b.voiceRefName || ""),
    voiceRefImageUrl: String(response_4a092b.voiceRefImageUrl || ""),
    voiceModelId: audioVoiceModelSelectionMode === "global" ? "" : _0x583fa6,
    voiceModelSelectionMode: audioVoiceModelSelectionMode,
    taskModelId: String(response_4a092b.taskModelId || "").trim(),
    imitateToneEnabled: response_4a092b.imitateToneEnabled === true,
    sourceAudioReady: response_4a092b.sourceAudioReady === true || !!resolveSegmentLocalAudioUrl(response_4a092b.sourceAudioUrl, response_4a092b.sourceAudioLocalPath),
    convertedAudioReady: response_4a092b.convertedAudioReady === true,
    activeAudio: response_4a092b.activeAudio === "converted" ? "converted" : "source",
    status: String(response_4a092b.status || "detected"),
    needsSourceAudioRecut: response_4a092b.needsSourceAudioRecut === true,
    error: String(response_4a092b.error || ""),
    rhTaskId: String(response_4a092b.rhTaskId || ""),
    rhTaskStatus: String(response_4a092b.rhTaskStatus || ""),
    rhStatusMessage: String(response_4a092b.rhStatusMessage || ""),
    rhTaskStartedAt: Number(response_4a092b.rhTaskStartedAt || 0) || 0,
    rhTaskUseOpenapiQuery: response_4a092b.rhTaskUseOpenapiQuery === true,
    isGenerating: response_4a092b.isGenerating === true,
    jobStatus: String(response_4a092b.jobStatus || ""),
    jobError: response_4a092b.jobError == null ? null : String(response_4a092b.jobError || ""),
    generationStartTime: Number(response_4a092b.generationStartTime || 0) || 0,
    generationDuration: response_4a092b.generationDuration === null || response_4a092b.generationDuration === undefined ? null : Math.max(0, Number(response_4a092b.generationDuration || 0) || 0),
    convertedAudioHistory: normalizeAudioVoiceHistory(response_4a092b.convertedAudioHistory)
  };
}
export function createAudioVoiceSegmentAfter(_0x4d72b4 = {}, _0x490fc8 = null) {
  const _0x4b0556 = Number(_0x4d72b4.endMs || 0);
  const _0x540a1a = _0x490fc8 ? Math.max(_0x4b0556 + 200, Math.round((_0x4b0556 + Number(_0x490fc8.startMs || _0x4b0556)) / 2)) : _0x4b0556 + 1500;
  return {
    id: "mock-insert-" + Date.now() + "-" + Math.round(Math.random() * 1000),
    startMs: _0x4b0556,
    endMs: _0x540a1a,
    sourceText: "",
    targetText: "",
    sourceAudioLocalPath: "",
    sourceAudioUrl: "",
    convertedAudioLocalPath: "",
    convertedAudioUrl: "",
    convertedAudioDuration: 0,
    voiceRefNodeId: "",
    voiceRefAudioLocalPath: "",
    voiceRefAudioUrl: "",
    voiceModelId: "",
    voiceModelSelectionMode: "global",
    taskModelId: "",
    imitateToneEnabled: false,
    sourceAudioReady: false,
    convertedAudioReady: false,
    activeAudio: "source",
    status: "edited"
  };
}
