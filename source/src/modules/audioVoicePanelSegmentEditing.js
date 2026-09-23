import { localPathToUrl, normalizeLocalPath } from "../utils/localMediaPath.js";
import { cloneAudioVoiceSegment, createAudioVoicePayloadError, firstNonEmptyString } from "./audioVoicePanelSegmentState.js";
export const AUDIO_VOICE_SOURCE_CLIP_MIN_MS = 100;
function buildAudioVoiceSegmentFingerprint(_0x4660f5 = {}) {
  return JSON.stringify(cloneAudioVoiceSegment(_0x4660f5));
}
export function buildAudioVoicePendingSegmentMerge(_0x401836 = {}, _0x3b4f07 = {}) {
  const _0x3b51d4 = String(_0x401836.id || "").trim();
  const _0x3a9d46 = String(_0x3b4f07.id || "").trim();
  if (!_0x3b51d4 || !_0x3a9d46) {
    return null;
  }
  const _0x3511b0 = Math.max(0, Math.round(Number(_0x401836.startMs) || 0));
  const _0x2741e8 = Math.max(_0x3511b0, Math.round(Number(_0x3b4f07.endMs) || _0x3511b0));
  const _0x53eebd = cloneAudioVoiceSegment({
    ..._0x401836,
    startMs: _0x3511b0,
    endMs: _0x2741e8,
    sourceText: [_0x401836.sourceText, _0x3b4f07.sourceText].filter(Boolean).join(" "),
    targetText: [_0x401836.targetText, _0x3b4f07.targetText].filter(Boolean).join(" "),
    convertedAudioLocalPath: "",
    convertedAudioUrl: "",
    convertedAudioDuration: 0,
    convertedAudioReady: false,
    activeAudio: "source",
    status: "edited",
    error: "",
    rhTaskId: ""
  });
  return {
    currentSegmentId: _0x3b51d4,
    nextSegmentId: _0x3a9d46,
    currentFingerprint: buildAudioVoiceSegmentFingerprint(_0x401836),
    nextFingerprint: buildAudioVoiceSegmentFingerprint(_0x3b4f07),
    draftSegment: _0x53eebd
  };
}
export function projectAudioVoicePendingSegmentMerges(_0x5a9aa2 = [], _0xc080e3 = []) {
  const _0x1b78e3 = Array.isArray(_0x5a9aa2) ? _0x5a9aa2 : [];
  const _0x51be04 = (Array.isArray(_0xc080e3) ? _0xc080e3 : []).filter(_0x5b7546 => _0x5b7546?.currentSegmentId && _0x5b7546?.nextSegmentId && _0x5b7546?.draftSegment);
  if (_0x51be04.length <= 0) {
    return [..._0x1b78e3];
  }
  const map = new Map(_0x51be04.map(_0x1dc304 => [String(_0x1dc304.currentSegmentId), _0x1dc304.draftSegment]));
  const set = new Set(_0x51be04.map(_0x5d943c => String(_0x5d943c.nextSegmentId)));
  return _0x1b78e3.filter(_0x4c3da5 => !set.has(String(_0x4c3da5?.id || ""))).map(_0x1e30d4 => map.get(String(_0x1e30d4?.id || "")) || _0x1e30d4);
}
export function isAudioVoicePendingSegmentMergeCurrent(_0x34a174 = {}, _0x297e45 = []) {
  const _0x50f79a = (Array.isArray(_0x297e45) ? _0x297e45 : []).filter(_0x16adc7 => _0x16adc7?.status !== "removed");
  const index = _0x50f79a.findIndex(_0x574959 => String(_0x574959?.id || "") === String(_0x34a174.currentSegmentId || ""));
  if (index < 0) {
    return false;
  }
  const _0x4fae7d = _0x50f79a[index];
  const _0x4a0ff4 = _0x50f79a[index + 1];
  if (!_0x4a0ff4 || String(_0x4a0ff4.id || "") !== String(_0x34a174.nextSegmentId || "")) {
    return false;
  }
  return buildAudioVoiceSegmentFingerprint(_0x4fae7d) === String(_0x34a174.currentFingerprint || "") && buildAudioVoiceSegmentFingerprint(_0x4a0ff4) === String(_0x34a174.nextFingerprint || "");
}
export async function mergeAudioVoiceSourceSegments(_0x543b13 = {}, _0x2b9880 = {}, _0x3f69ba = {}) {
  const composeAudio = _0x3f69ba.composeAudio;
  if (typeof composeAudio !== "function") {
    throw new TypeError("composeAudio is required");
  }
  const localPath = normalizeLocalPath(_0x543b13.sourceAudioLocalPath || "");
  const localPath2 = normalizeLocalPath(_0x2b9880.sourceAudioLocalPath || "");
  if (!localPath || !localPath2) {
    throw createAudioVoicePayloadError("audioMissing");
  }
  const _0x16f14b = Math.max(0, Math.round(Number(_0x543b13.endMs) || 0) - Math.round(Number(_0x543b13.startMs) || 0)) + Math.max(0, Math.round(Number(_0x2b9880.endMs) || 0) - Math.round(Number(_0x2b9880.startMs) || 0));
  const _0x5a28b3 = await composeAudio([localPath, localPath2], {
    durationMs: _0x16f14b
  });
  const localPath3 = normalizeLocalPath(_0x5a28b3?.localPath || _0x5a28b3?.path || "");
  const _0x49ad10 = firstNonEmptyString(_0x5a28b3?.audioUrl, _0x5a28b3?.url, localPathToUrl(localPath3));
  if (!localPath3 && !_0x49ad10) {
    throw createAudioVoicePayloadError("sourceClipFailed");
  }
  const audioVoicePendingSegmentMerge = buildAudioVoicePendingSegmentMerge(_0x543b13, _0x2b9880);
  if (!audioVoicePendingSegmentMerge) {
    throw createAudioVoicePayloadError("sourceClipFailed");
  }
  const draftSegment = audioVoicePendingSegmentMerge.draftSegment;
  const startMs = draftSegment.startMs;
  const endMs = draftSegment.endMs;
  return cloneAudioVoiceSegment({
    ...draftSegment,
    ...buildAudioVoiceApplySourceClipPatch(draftSegment, {
      startMs: startMs,
      endMs: endMs,
      localPath: localPath3,
      audioUrl: _0x49ad10,
      sourceClipBaseAudioLocalPath: localPath3,
      sourceClipBaseAudioUrl: _0x49ad10,
      sourceClipBaseStartMs: startMs,
      sourceClipBaseEndMs: startMs + _0x16f14b
    })
  });
}
export function buildAudioVoiceTextEditPatch(_0xcdbd = {}, _0x10c1c7 = "") {
  const _0x1f158d = String(_0xcdbd.sourceText || "");
  const _0x5d1bc8 = String(_0x10c1c7 || "");
  const _0x535489 = _0x5d1bc8.trim() && _0x5d1bc8.trim() !== _0x1f158d.trim();
  return {
    targetText: _0x535489 ? _0x5d1bc8 : "",
    convertedAudioLocalPath: "",
    convertedAudioUrl: "",
    convertedAudioDuration: 0,
    convertedAudioReady: false,
    activeAudio: "source",
    status: _0x535489 ? "edited" : _0xcdbd.sourceAudioReady ? "detected" : "edited",
    error: "",
    rhTaskId: ""
  };
}
export function shouldCloseAudioVoiceEmptyConvertedTextEdit(_0x2d22ea = {}, _0xc2080f = {}) {
  return _0x2d22ea?.key === "Backspace" && _0xc2080f?.dataset?.audioVoiceTextKind === "converted" && String(_0xc2080f?.value ?? "") === "";
}
export function applyAudioVoiceTranslationResults(_0xc068d4 = [], _0x535a44 = []) {
  const map = new Map((Array.isArray(_0x535a44) ? _0x535a44 : []).map(_0x3c61ff => [String(_0x3c61ff?.id || "").trim(), String(_0x3c61ff?.targetText || "").trim()]).filter(([_0x233f0c, _0x2d37c8]) => _0x233f0c && _0x2d37c8));
  return (Array.isArray(_0xc068d4) ? _0xc068d4 : []).map(_0x59e4c1 => {
    const _0x25ce2a = map.get(String(_0x59e4c1?.id || "").trim());
    if (!_0x25ce2a) {
      return _0x59e4c1;
    }
    return {
      ..._0x59e4c1,
      ...buildAudioVoiceTextEditPatch(_0x59e4c1, _0x25ce2a),
      targetText: _0x25ce2a,
      status: "edited"
    };
  });
}
export function buildAudioVoiceApplySourceClipPatch(_0x3c82e3 = {}, _0x4e226c = {}) {
  const _0x52a898 = Math.max(0, Math.round(Number(_0x4e226c.startMs ?? _0x3c82e3.startMs) || 0));
  const _0x49160b = Math.max(_0x52a898, Math.round(Number(_0x4e226c.endMs ?? _0x3c82e3.endMs) || _0x52a898));
  const localPath = normalizeLocalPath(_0x4e226c.localPath || _0x4e226c.sourceAudioLocalPath || "");
  const _0x32c1c6 = firstNonEmptyString(_0x4e226c.audioUrl, _0x4e226c.sourceAudioUrl, localPathToUrl(localPath));
  const hasAudioVoiceSourceClipBase2 = hasAudioVoiceSourceClipBase(_0x3c82e3);
  const _0x2a8f32 = hasAudioVoiceSourceClipBase2 ? _0x3c82e3.sourceClipBaseStartMs : _0x3c82e3.startMs;
  const _0x3eda11 = hasAudioVoiceSourceClipBase2 ? _0x3c82e3.sourceClipBaseEndMs : _0x3c82e3.endMs;
  const _0x50c450 = Math.max(0, Math.round(Number(_0x4e226c.sourceClipBaseStartMs ?? _0x2a8f32) || 0));
  const _0x17f60e = Math.max(_0x50c450, Math.round(Number(_0x4e226c.sourceClipBaseEndMs ?? _0x3eda11) || _0x50c450));
  const localPath2 = normalizeLocalPath(_0x4e226c.sourceClipBaseAudioLocalPath || _0x3c82e3.sourceClipBaseAudioLocalPath || _0x3c82e3.sourceAudioLocalPath || localPath);
  const _0x341468 = firstNonEmptyString(_0x4e226c.sourceClipBaseAudioUrl, _0x3c82e3.sourceClipBaseAudioUrl, localPath2 ? localPathToUrl(localPath2) : "");
  return {
    startMs: _0x52a898,
    endMs: _0x49160b,
    sourceAudioLocalPath: localPath,
    sourceAudioUrl: _0x32c1c6,
    sourceClipBaseAudioLocalPath: localPath2,
    sourceClipBaseAudioUrl: _0x341468,
    sourceClipBaseStartMs: _0x50c450,
    sourceClipBaseEndMs: _0x17f60e,
    sourceAudioReady: !!_0x32c1c6,
    convertedAudioLocalPath: "",
    convertedAudioUrl: "",
    convertedAudioDuration: 0,
    convertedAudioReady: false,
    activeAudio: "source",
    status: "edited",
    error: "",
    rhTaskId: "",
    needsSourceAudioRecut: false
  };
}
function hasAudioVoiceSourceClipBase(_0x4ae345 = {}) {
  return !!normalizeLocalPath(_0x4ae345.sourceClipBaseAudioLocalPath || "") || !!String(_0x4ae345.sourceClipBaseAudioUrl || "").trim() || Math.round(Number(_0x4ae345.sourceClipBaseEndMs) || 0) > Math.round(Number(_0x4ae345.sourceClipBaseStartMs) || 0);
}
export function resolveAudioVoiceSourceClipEditBase(_0x38c933 = {}, _0x33792f = {}) {
  const hasAudioVoiceSourceClipBase2 = hasAudioVoiceSourceClipBase(_0x38c933);
  const localPath = normalizeLocalPath(_0x38c933.sourceClipBaseAudioLocalPath || "");
  const localPath2 = normalizeLocalPath(_0x38c933.sourceAudioLocalPath || "");
  const localPath3 = normalizeLocalPath(_0x33792f.analysisSourceAudioLocalPath || _0x33792f.localPath || "");
  const _0x44c768 = localPath || localPath2 || localPath3;
  const _0x168cfa = firstNonEmptyString(_0x38c933.sourceClipBaseAudioUrl, !localPath ? _0x38c933.sourceAudioUrl : "", _0x33792f.analysisSourceAudioUrl, _0x33792f.audioUrl, localPathToUrl(_0x44c768));
  const _0x1cf84e = Math.max(0, Math.round(Number(_0x38c933.startMs) || 0));
  const _0x5cfe8a = Math.max(_0x1cf84e, Math.round(Number(_0x38c933.endMs) || _0x1cf84e));
  const _0x439ab0 = Math.max(0, Math.round(Number(hasAudioVoiceSourceClipBase2 ? _0x38c933.sourceClipBaseStartMs : _0x1cf84e) || 0));
  const _0x452578 = Math.max(_0x439ab0, Math.round(Number(hasAudioVoiceSourceClipBase2 ? _0x38c933.sourceClipBaseEndMs : _0x5cfe8a) || _0x439ab0));
  return {
    localPath: _0x44c768,
    audioUrl: _0x168cfa,
    startMs: _0x439ab0,
    endMs: _0x452578,
    durationMs: Math.max(0, _0x452578 - _0x439ab0)
  };
}
function splitAudioVoiceTextAtRatio(_0x54e328 = "", _0x301752 = 0.5) {
  const _0x1ba487 = String(_0x54e328 || "");
  if (!_0x1ba487) {
    return ["", ""];
  }
  const _0x1bbffc = Array.from(_0x1ba487);
  if (_0x1bbffc.length <= 1) {
    return [_0x1ba487, ""];
  }
  const _0x54881c = Math.max(0, Math.min(1, Number(_0x301752) || 0));
  const _0x51eedd = Math.max(1, Math.min(_0x1bbffc.length - 1, Math.round(_0x1bbffc.length * _0x54881c)));
  return [_0x1bbffc.slice(0, _0x51eedd).join("").trim(), _0x1bbffc.slice(_0x51eedd).join("").trim()];
}
export function buildAudioVoiceSplitSourceSegmentDraft(_0x492430 = {}, _0x2967f6 = {}) {
  const _0xc2354b = Math.max(0, Math.round(Number(_0x2967f6.selectionStartMs) || 0));
  const _0x10a55d = Math.max(_0xc2354b, Math.round(Number(_0x2967f6.selectionEndMs) || 0));
  const _0x267280 = Math.round(Number(_0x2967f6.splitAtMs) || 0);
  if (_0x267280 - _0xc2354b < AUDIO_VOICE_SOURCE_CLIP_MIN_MS || _0x10a55d - _0x267280 < AUDIO_VOICE_SOURCE_CLIP_MIN_MS) {
    return null;
  }
  const _0x3c2f84 = {
    sourceAudioLocalPath: "",
    sourceAudioUrl: "",
    sourceAudioReady: false,
    convertedAudioLocalPath: "",
    convertedAudioUrl: "",
    convertedAudioDuration: 0,
    convertedAudioReady: false,
    activeAudio: "source",
    status: "edited",
    error: "",
    rhTaskId: "",
    needsSourceAudioRecut: true
  };
  const _0x5cb529 = _0x10a55d > _0xc2354b ? (_0x267280 - _0xc2354b) / (_0x10a55d - _0xc2354b) : 0.5;
  const [_0x192702, _0x4cb88d] = splitAudioVoiceTextAtRatio(_0x492430.sourceText, _0x5cb529);
  const [_0x45af0c, _0x5bd950] = splitAudioVoiceTextAtRatio(_0x492430.targetText, _0x5cb529);
  const _0x62de04 = cloneAudioVoiceSegment({
    ..._0x492430,
    ..._0x3c2f84,
    startMs: _0xc2354b,
    endMs: _0x267280,
    sourceText: _0x192702,
    targetText: _0x45af0c
  });
  const _0x588ee5 = cloneAudioVoiceSegment({
    ..._0x492430,
    ..._0x3c2f84,
    id: String(_0x2967f6.newSegmentId || "audio-voice-split-" + Date.now()),
    startMs: _0x267280,
    endMs: _0x10a55d,
    sourceText: _0x4cb88d,
    targetText: _0x5bd950
  });
  return [_0x62de04, _0x588ee5];
}
function normalizeAudioVoiceSourceClipRanges(_0xdf4e2 = []) {
  if (!Array.isArray(_0xdf4e2) || _0xdf4e2.length < 2) {
    return null;
  }
  const _0x212fbe = _0xdf4e2.map((_0x23df51, _0x510f23) => {
    const _0x3b4bf3 = Math.max(0, Math.round(Number(_0x23df51?.startMs) || 0));
    const _0x165db5 = Math.max(_0x3b4bf3, Math.round(Number(_0x23df51?.endMs) || 0));
    return {
      id: String(_0x23df51?.id || (_0x510f23 === 0 ? "left" : "right")),
      startMs: _0x3b4bf3,
      endMs: _0x165db5
    };
  }).filter(_0x131055 => _0x131055.endMs - _0x131055.startMs >= AUDIO_VOICE_SOURCE_CLIP_MIN_MS).sort((_0x1edcf6, _0x1ad88f) => _0x1edcf6.startMs - _0x1ad88f.startMs).slice(0, 2);
  if (_0x212fbe.length < 2) {
    return null;
  }
  if (_0x212fbe[0].endMs > _0x212fbe[1].startMs) {
    return null;
  }
  return _0x212fbe;
}
function buildAudioVoiceRangeSourceSegmentDraft(_0x1c85fe = {}, _0x2ea0bd = {}) {
  const audioVoiceSourceClipRanges = normalizeAudioVoiceSourceClipRanges(_0x2ea0bd.rangesMs);
  if (!audioVoiceSourceClipRanges) {
    return null;
  }
  const _0x2dd8e3 = {
    sourceAudioLocalPath: "",
    sourceAudioUrl: "",
    sourceAudioReady: false,
    convertedAudioLocalPath: "",
    convertedAudioUrl: "",
    convertedAudioDuration: 0,
    convertedAudioReady: false,
    activeAudio: "source",
    status: "edited",
    error: "",
    rhTaskId: "",
    needsSourceAudioRecut: true
  };
  const _0xab3f2f = audioVoiceSourceClipRanges.reduce((_0x2e3401, _0x1dc0f3) => _0x2e3401 + Math.max(0, _0x1dc0f3.endMs - _0x1dc0f3.startMs), 0);
  const _0x69add0 = _0xab3f2f > 0 ? (audioVoiceSourceClipRanges[0].endMs - audioVoiceSourceClipRanges[0].startMs) / _0xab3f2f : 0.5;
  const [_0x4aaa27, _0x2a76d9] = splitAudioVoiceTextAtRatio(_0x1c85fe.sourceText, _0x69add0);
  const [_0x304277, _0xc72d1f] = splitAudioVoiceTextAtRatio(_0x1c85fe.targetText, _0x69add0);
  const _0x4f2789 = [[_0x4aaa27, _0x304277], [_0x2a76d9, _0xc72d1f]];
  return audioVoiceSourceClipRanges.map((_0x14abe4, _0x826663) => cloneAudioVoiceSegment({
    ..._0x1c85fe,
    ..._0x2dd8e3,
    id: _0x826663 === 0 ? _0x1c85fe.id : String(_0x2ea0bd.newSegmentId || "audio-voice-split-" + Date.now()),
    startMs: _0x14abe4.startMs,
    endMs: _0x14abe4.endMs,
    sourceText: _0x4f2789[_0x826663]?.[0] || "",
    targetText: _0x4f2789[_0x826663]?.[1] || ""
  }));
}
export async function commitAudioVoiceSourceClipEdit(_0x3cc927 = {}, _0x5dbf54 = {}) {
  const cutRange = _0x5dbf54.cutRange;
  if (typeof cutRange !== "function") {
    throw new TypeError("cutRange is required");
  }
  const audioVoiceSourceClipEditBase = resolveAudioVoiceSourceClipEditBase(_0x3cc927, _0x5dbf54.editBase || {});
  const _0x20df89 = Math.max(0, Math.round(Number(_0x5dbf54.selectionStartMs) || 0));
  const _0x35e8df = Math.max(_0x20df89, Math.round(Number(_0x5dbf54.selectionEndMs) || 0));
  if (_0x35e8df - _0x20df89 < AUDIO_VOICE_SOURCE_CLIP_MIN_MS) {
    throw createAudioVoicePayloadError("sourceClipInvalidSelection");
  }
  const isArray = Array.isArray(_0x5dbf54.rangesMs) && _0x5dbf54.rangesMs.length > 0;
  const _0x1b411a = isArray ? buildAudioVoiceRangeSourceSegmentDraft(_0x3cc927, {
    rangesMs: _0x5dbf54.rangesMs,
    newSegmentId: _0x5dbf54.newSegmentId
  }) : null;
  if (isArray && !_0x1b411a) {
    throw createAudioVoicePayloadError("sourceClipSplitAtMiddle");
  }
  const _0x2c1d05 = !isArray && _0x5dbf54.splitAtMs !== undefined && _0x5dbf54.splitAtMs !== null;
  const _0x18cfe8 = _0x2c1d05 ? buildAudioVoiceSplitSourceSegmentDraft(_0x3cc927, {
    selectionStartMs: _0x20df89,
    selectionEndMs: _0x35e8df,
    splitAtMs: _0x5dbf54.splitAtMs,
    newSegmentId: _0x5dbf54.newSegmentId
  }) : null;
  if (_0x2c1d05 && !_0x18cfe8) {
    throw createAudioVoicePayloadError("sourceClipSplitAtMiddle");
  }
  const _0x169ad2 = _0x1b411a || _0x18cfe8 || [cloneAudioVoiceSegment({
    ..._0x3cc927,
    startMs: _0x20df89,
    endMs: _0x35e8df
  })];
  const _0x5aa923 = [];
  for (const _0x396a7f of _0x169ad2) {
    const _0x3659fb = await cutRange({
      startMs: _0x396a7f.startMs,
      endMs: _0x396a7f.endMs
    });
    const localPath = normalizeLocalPath(_0x3659fb?.localPath || _0x3659fb?.path || _0x3659fb?.sourceAudioLocalPath || "");
    const _0x363975 = firstNonEmptyString(_0x3659fb?.audioUrl, _0x3659fb?.url, _0x3659fb?.sourceAudioUrl, localPathToUrl(localPath));
    const _0x1cfdc6 = _0x1b411a || _0x18cfe8 ? {
      sourceClipBaseAudioLocalPath: localPath,
      sourceClipBaseAudioUrl: _0x363975,
      sourceClipBaseStartMs: _0x396a7f.startMs,
      sourceClipBaseEndMs: _0x396a7f.endMs
    } : {
      sourceClipBaseAudioLocalPath: audioVoiceSourceClipEditBase.localPath,
      sourceClipBaseAudioUrl: audioVoiceSourceClipEditBase.audioUrl,
      sourceClipBaseStartMs: audioVoiceSourceClipEditBase.startMs,
      sourceClipBaseEndMs: audioVoiceSourceClipEditBase.endMs
    };
    _0x5aa923.push(cloneAudioVoiceSegment({
      ..._0x396a7f,
      ...buildAudioVoiceApplySourceClipPatch(_0x396a7f, {
        startMs: _0x396a7f.startMs,
        endMs: _0x396a7f.endMs,
        localPath: localPath,
        audioUrl: _0x363975,
        ..._0x1cfdc6
      })
    }));
  }
  return _0x5aa923;
}
