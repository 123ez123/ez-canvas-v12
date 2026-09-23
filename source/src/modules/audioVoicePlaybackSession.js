import { attachMediaElementPlaybackSource, clearDesktopMediaPlaybackSourceMetadata, isMediaElementPlaybackSource, normalizeMediaPlaybackSourceUrl } from "../services/desktopMediaBlobSource.js";
import { beginAudioPlayback, registerAudioPlaybackClient } from "./audioPlaybackCoordinator.js";
const AUDIO_VOICE_PREVIEW_ACTIONS = new Set(["play-source", "play-converted", "play-history"]);
let audioVoicePlaybackOwnerSequence = 0;
function normalizeAudioUrl(_0x390641) {
  return String(_0x390641 || "").trim();
}
function getAudioCacheKey(_0x5ec0f1) {
  const audioUrl = normalizeAudioUrl(_0x5ec0f1);
  if (audioUrl) {
    return normalizeMediaPlaybackSourceUrl(audioUrl) || audioUrl;
  } else {
    return "";
  }
}
export async function prepareAudioVoicePlaybackElement(_0x23d920, _0x196a27, {
  attachSource = attachMediaElementPlaybackSource,
  isPlaybackSource = isMediaElementPlaybackSource,
  preload = "auto",
  shouldAssign: _0x9b0b3f
} = {}) {
  const audioUrl = normalizeAudioUrl(_0x196a27);
  if (!_0x23d920 || !audioUrl) {
    return "";
  }
  const _0x59b7e4 = preload === "metadata" ? "metadata" : "auto";
  const _0x5ebb6a = String(_0x23d920.__audioVoiceRequestedPreload || "");
  const _0x1a6ca4 = _0x59b7e4 === "auto" || _0x5ebb6a === "auto" ? "auto" : "metadata";
  _0x23d920.__audioVoiceRequestedPreload = _0x1a6ca4;
  const _0x60b39d = String(_0x23d920.preload || "");
  const isPlaybackSource2 = isPlaybackSource(_0x23d920, audioUrl);
  _0x23d920.preload = _0x1a6ca4;
  if (typeof attachSource === "function") {
    const _0x38f717 = {
      preload: _0x1a6ca4
    };
    if (typeof _0x9b0b3f === "function") {
      _0x38f717.shouldAssign = _0x9b0b3f;
    }
    const _0x7a5c24 = await attachSource(_0x23d920, audioUrl, _0x38f717);
    const _0x4d010b = _0x23d920.__audioVoiceRequestedPreload === "auto" ? "auto" : _0x1a6ca4;
    if (_0x7a5c24 && isPlaybackSource(_0x23d920, audioUrl) && _0x4d010b === "auto" && (_0x23d920.preload !== "auto" || isPlaybackSource2 && _0x1a6ca4 === "auto" && _0x60b39d !== "auto")) {
      _0x23d920.preload = "auto";
      _0x23d920.load?.();
    }
    return _0x7a5c24;
  }
  if (typeof _0x9b0b3f === "function" && _0x9b0b3f() !== true) {
    return "";
  }
  _0x23d920.src = audioUrl;
  _0x23d920.load?.();
  return audioUrl;
}
export function isAudioVoicePreviewControlTarget(_0x499cbc) {
  const _0x41be26 = String(_0x499cbc?.closest?.("[data-audio-voice-action]")?.dataset?.audioVoiceAction || "").trim();
  return AUDIO_VOICE_PREVIEW_ACTIONS.has(_0x41be26);
}
export function createAudioVoicePlaybackSession({
  windowObject = globalThis.window,
  documentObject = globalThis.document,
  createAudioElement = () => {
    const Audio = windowObject?.Audio || globalThis.Audio;
    if (typeof Audio === "function") {
      return new Audio();
    } else {
      return null;
    }
  },
  attachSource = attachMediaElementPlaybackSource,
  clearPlaybackMetadata = clearDesktopMediaPlaybackSourceMetadata,
  isPlaybackSource = isMediaElementPlaybackSource,
  isPreviewControlTarget = isAudioVoicePreviewControlTarget,
  beginPlayback = beginAudioPlayback,
  registerPlaybackClient = registerAudioPlaybackClient,
  ownerId = "audio-voice-preview:" + ++audioVoicePlaybackOwnerSequence,
  maxCachedAudioElements = 16
} = {}) {
  const map = new Map();
  const _0x1521d9 = Math.max(1, Number(maxCachedAudioElements) || 16);
  let element_2ba759 = null;
  let _0x2e417c = "";
  let _0x17ac87 = null;
  let _0x4a5905 = null;
  let _0x4ba352 = 0;
  let _0x283534 = 0;
  let _0x41edaa = false;
  const _0x400fd1 = registerPlaybackClient(ownerId, {
    stopForExternalPlayback: () => _0x380c24()
  });
  function _0x23d528(element_153c95) {
    if (!element_153c95) {
      return;
    }
    try {
      element_153c95.pause?.();
    } catch {}
    try {
      element_153c95.removeAttribute?.("src");
      clearPlaybackMetadata(element_153c95);
      delete element_153c95.__audioVoiceRequestedPreload;
      element_153c95.preload = "none";
      element_153c95.load?.();
    } catch {}
  }
  function _0x3b0884() {
    if (!element_2ba759 || !_0x17ac87) {
      _0x17ac87 = null;
      return;
    }
    element_2ba759.removeEventListener?.("ended", _0x17ac87);
    element_2ba759.removeEventListener?.("error", _0x17ac87);
    _0x17ac87 = null;
  }
  function _0x22bebb(element_6618c8) {
    _0x3b0884();
    if (!element_6618c8?.addEventListener) {
      return;
    }
    _0x17ac87 = () => {
      if (element_2ba759 !== element_6618c8) {
        return;
      }
      _0x3b0884();
      element_2ba759 = null;
      _0x2e417c = "";
      _0xdeeed8();
    };
    element_6618c8.addEventListener("ended", _0x17ac87);
    element_6618c8.addEventListener("error", _0x17ac87);
  }
  function _0xb9b567(_0x34c1f6, _0x2dcff5) {
    if (map.get(_0x34c1f6) !== _0x2dcff5) {
      return;
    }
    map.delete(_0x34c1f6);
    _0x283534 += 1;
    _0x23d528(_0x2dcff5);
  }
  function _0x1890e6() {
    while (map.size > _0x1521d9) {
      const _0x49afb4 = [...map.entries()].find(([, _0x304b22]) => _0x304b22 !== element_2ba759);
      if (!_0x49afb4) {
        return;
      }
      const [_0x433d0c, _0x63bd69] = _0x49afb4;
      _0xb9b567(_0x433d0c, _0x63bd69);
    }
  }
  function _0x418b8f(_0x32ae07) {
    const audioUrl = normalizeAudioUrl(_0x32ae07);
    if (!audioUrl || _0x41edaa) {
      return null;
    }
    const audioCacheKey = getAudioCacheKey(audioUrl);
    const _0x253bf9 = map.get(audioCacheKey);
    if (_0x253bf9) {
      map.delete(audioCacheKey);
      map.set(audioCacheKey, _0x253bf9);
      return _0x253bf9;
    }
    const audioElement = createAudioElement(audioUrl);
    if (!audioElement) {
      return null;
    }
    audioElement.preload = "auto";
    map.set(audioCacheKey, audioElement);
    _0x1890e6();
    return audioElement;
  }
  function _0xdeeed8() {
    if (!_0x4a5905) {
      return;
    }
    documentObject?.removeEventListener?.("pointerdown", _0x4a5905, true);
    _0x4a5905 = null;
  }
  function _0x1a7517() {
    const _0x6469a9 = element_2ba759;
    _0x3b0884();
    element_2ba759 = null;
    _0x2e417c = "";
    if (!_0x6469a9) {
      return;
    }
    try {
      _0x6469a9.pause?.();
    } catch {}
  }
  function _0xf9d363() {
    _0x4ba352 += 1;
    _0x1a7517();
    _0xdeeed8();
  }
  function _0x12e6b8() {
    if (_0x4a5905) {
      return;
    }
    _0x4a5905 = _0x10123d => {
      if (isPreviewControlTarget(_0x10123d.target)) {
        return;
      }
      _0xf9d363();
    };
    documentObject?.addEventListener?.("pointerdown", _0x4a5905, true);
  }
  async function _0x57db8c(_0x58d806) {
    const audioUrl = normalizeAudioUrl(_0x58d806);
    const audioCacheKey = getAudioCacheKey(audioUrl);
    const _0x573706 = _0x418b8f(audioUrl);
    if (!_0x573706) {
      return {
        status: audioUrl ? "unavailable" : "missing"
      };
    }
    const _0x25e4c6 = _0x283534;
    const _0x26909c = () => !_0x41edaa && _0x25e4c6 === _0x283534 && map.get(audioCacheKey) === _0x573706;
    try {
      const audioVoicePlaybackElement = await prepareAudioVoicePlaybackElement(_0x573706, audioUrl, {
        attachSource: attachSource,
        isPlaybackSource: isPlaybackSource,
        preload: "auto",
        shouldAssign: _0x26909c
      });
      return {
        status: audioVoicePlaybackElement && _0x26909c() ? "ready" : "unavailable",
        audioEl: _0x573706
      };
    } catch {
      return {
        status: "failed",
        audioEl: _0x573706
      };
    }
  }
  async function _0x88a450(_0x304404 = [], {
    limit = 4
  } = {}) {
    const _0x42aaa5 = [...new Set((Array.isArray(_0x304404) ? _0x304404 : []).map(normalizeAudioUrl).filter(Boolean))].slice(0, Math.max(0, Number(limit) || 0));
    return await Promise.all(_0x42aaa5.map(_0x57db8c));
  }
  async function _0x21fcf1(_0x56fd2e) {
    const audioUrl = normalizeAudioUrl(_0x56fd2e);
    if (!audioUrl) {
      return {
        status: "missing"
      };
    }
    const audioCacheKey = getAudioCacheKey(audioUrl);
    if (element_2ba759 && _0x2e417c !== audioCacheKey) {
      _0x1a7517();
    }
    const _0x1e1439 = _0x418b8f(audioUrl);
    if (!_0x1e1439) {
      return {
        status: "unavailable"
      };
    }
    const _0xa863af = ++_0x4ba352;
    element_2ba759 = _0x1e1439;
    _0x2e417c = audioCacheKey;
    const _0x2f80da = () => !_0x41edaa && _0xa863af === _0x4ba352 && element_2ba759 === _0x1e1439;
    beginPlayback(ownerId);
    try {
      const audioVoicePlaybackElement = await prepareAudioVoicePlaybackElement(_0x1e1439, audioUrl, {
        attachSource: attachSource,
        isPlaybackSource: isPlaybackSource,
        preload: "auto",
        shouldAssign: _0x2f80da
      });
      if (!audioVoicePlaybackElement || !_0x2f80da()) {
        return {
          status: "stale",
          audioEl: _0x1e1439
        };
      }
      try {
        if (Number.isFinite(_0x1e1439.duration) || _0x1e1439.currentTime > 0) {
          _0x1e1439.currentTime = 0;
        }
      } catch {}
      _0x12e6b8();
      _0x22bebb(_0x1e1439);
      const _0x5cd99f = _0x1e1439.play?.();
      if (_0x5cd99f && typeof _0x5cd99f.then === "function") {
        await _0x5cd99f;
      }
      if (!_0x2f80da()) {
        try {
          _0x1e1439.pause?.();
        } catch {}
        return {
          status: "stale",
          audioEl: _0x1e1439
        };
      }
      return {
        status: "playing",
        audioEl: _0x1e1439
      };
    } catch (error_2af9f6) {
      if (!_0x2f80da()) {
        return {
          status: "stale",
          audioEl: _0x1e1439
        };
      }
      _0xf9d363();
      _0xb9b567(audioCacheKey, _0x1e1439);
      return {
        status: "failed",
        audioEl: _0x1e1439,
        error: error_2af9f6
      };
    }
  }
  function _0x380c24() {
    _0x283534 += 1;
    _0xf9d363();
    map.forEach(_0x455dfa => {
      _0x23d528(_0x455dfa);
    });
    map.clear();
  }
  function _0x10e021() {
    if (_0x41edaa) {
      return;
    }
    _0x380c24();
    _0x400fd1?.();
    _0x41edaa = true;
  }
  return {
    clear: _0x380c24,
    destroy: _0x10e021,
    play: _0x21fcf1,
    stop: _0xf9d363,
    warm: _0x57db8c,
    warmMany: _0x88a450,
    getCacheSize: () => map.size
  };
}
