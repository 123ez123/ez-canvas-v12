import { fetchUserSettingsFromServer } from "../../api/userSettingsApi.js";
import { t } from "../i18n/index.js";
import { desktopBridge } from "./desktopBridge.js";
export const BUILT_IN_COMPLETION_SOUND_PATH = "assets/sounds/notify.mp3";
export const COMPLETION_SOUND_DEFAULTS = Object.freeze({
  enabled: true,
  notificationEnabled: true,
  volume: 0.7,
  builtInPath: BUILT_IN_COMPLETION_SOUND_PATH,
  selectedFilePath: BUILT_IN_COMPLETION_SOUND_PATH,
  updatedAt: 0
});
let cachedSettings = null;
let hasReportedPlaybackFailure = false;
let audioFactory = _0x401a0b => new Audio(_0x401a0b);
function normalizeText(_0x1ac4c5) {
  return String(_0x1ac4c5 || "").trim();
}
function normalizePathKey(_0x410328) {
  return normalizeText(_0x410328).replace(/\\/g, "/").toLowerCase();
}
function clampVolume(_0x1454bd) {
  const _0x4fec83 = Number(_0x1454bd);
  if (!Number.isFinite(_0x4fec83)) {
    return COMPLETION_SOUND_DEFAULTS.volume;
  }
  return Math.max(0, Math.min(1, _0x4fec83));
}
export function normalizeCompletionSoundSettings(_0x185edb = {}) {
  const _0x3b5a31 = _0x185edb && typeof _0x185edb === "object" && !Array.isArray(_0x185edb) ? _0x185edb : {};
  const text = normalizeText(_0x3b5a31.selectedFilePath) || normalizeText(_0x3b5a31.customFilePath) || normalizeText(_0x3b5a31.builtInPath) || BUILT_IN_COMPLETION_SOUND_PATH;
  return {
    enabled: _0x3b5a31.enabled !== false,
    notificationEnabled: _0x3b5a31.notificationEnabled !== false,
    volume: clampVolume(_0x3b5a31.volume),
    builtInPath: normalizeText(_0x3b5a31.builtInPath) || BUILT_IN_COMPLETION_SOUND_PATH,
    selectedFilePath: text,
    updatedAt: Number(_0x3b5a31.updatedAt || 0) || 0
  };
}
export function setCompletionSoundSettingsCache(_0x202465) {
  cachedSettings = normalizeCompletionSoundSettings(_0x202465);
  return cachedSettings;
}
export function clearCompletionSoundSettingsCache() {
  cachedSettings = null;
  hasReportedPlaybackFailure = false;
}
export async function loadCompletionSoundSettings({
  force = false
} = {}) {
  if (cachedSettings && !force) {
    return cachedSettings;
  }
  try {
    const userSettingsFromServer = await fetchUserSettingsFromServer();
    return setCompletionSoundSettingsCache(userSettingsFromServer?.completionSound || {});
  } catch (error_39f3f8) {
    console.warn("[completionSound] load settings failed:", error_39f3f8);
    return setCompletionSoundSettingsCache(COMPLETION_SOUND_DEFAULTS);
  }
}
async function resolveHttpCompatSystemSoundUrl(_0x26a0b3) {
  if (!isDesktopHttpShimRuntime() || !desktopBridge.notificationSound.isAvailable()) {
    return "";
  }
  const _0x2af995 = await desktopBridge.notificationSound.listSystemSounds();
  const pathKey = normalizePathKey(_0x26a0b3);
  const _0x1a6e61 = (Array.isArray(_0x2af995?.files) ? _0x2af995.files : []).find(_0x3b0cb9 => normalizePathKey(_0x3b0cb9?.path) === pathKey);
  return normalizeText(_0x1a6e61?.playbackUrl);
}
async function resolvePlaybackUrl(_0x5ac754) {
  const completionSoundSettings = normalizeCompletionSoundSettings(_0x5ac754);
  const text = normalizeText(completionSoundSettings.selectedFilePath) || completionSoundSettings.builtInPath;
  if (!text) {
    return "";
  }
  if (!/^(?:[a-zA-Z]:[\\/]|\\\\|\/)/.test(text)) {
    return text;
  }
  if (isDesktopHttpShimRuntime()) {
    const httpCompatSystemSoundUrl = await resolveHttpCompatSystemSoundUrl(text);
    if (httpCompatSystemSoundUrl) {
      return httpCompatSystemSoundUrl;
    }
    throw new Error("System completion sound is unavailable to the browser runtime");
  }
  if (!desktopBridge.mediaPreview.isAvailable()) {
    return text;
  }
  const localPreviewUrl = await desktopBridge.mediaPreview.getLocalPreviewUrl({
    path: text,
    type: "audio/mpeg"
  });
  return normalizeText(localPreviewUrl?.url || localPreviewUrl);
}
function getNotificationSoundPlayer() {
  if (desktopBridge.notificationSound.isAvailable()) {
    return _0x322413 => desktopBridge.notificationSound.play(_0x322413);
  } else {
    return null;
  }
}
function isDesktopHttpShimRuntime() {
  return desktopBridge.usesHttpCompat;
}
async function playNativeCompletionSound(_0x4a0374) {
  const notificationSoundPlayer = getNotificationSoundPlayer();
  if (typeof notificationSoundPlayer !== "function") {
    return {
      ok: false,
      skipped: "unavailable"
    };
  }
  const completionSoundSettings = normalizeCompletionSoundSettings(_0x4a0374);
  const text = normalizeText(completionSoundSettings.selectedFilePath) || completionSoundSettings.builtInPath;
  if (!text) {
    return {
      ok: false,
      skipped: "missing-file"
    };
  }
  const _0x575a39 = await notificationSoundPlayer({
    filePath: text,
    volume: completionSoundSettings.volume,
    reason: "generation-success"
  });
  if (_0x575a39?.success === false) {
    return {
      ok: false,
      skipped: _0x575a39.reason || "native-failed",
      result: _0x575a39
    };
  }
  return {
    ok: true,
    native: true,
    result: _0x575a39
  };
}
async function playResolvedSound(_0x4dd03d) {
  const completionSoundSettings = normalizeCompletionSoundSettings(_0x4dd03d);
  if (completionSoundSettings.enabled === false) {
    return {
      ok: false,
      skipped: "disabled"
    };
  }
  const isDesktopHttpShimRuntime2 = isDesktopHttpShimRuntime();
  if (isDesktopHttpShimRuntime2) {
    let _0x48f87a = null;
    try {
      const response_ed5179 = await playNativeCompletionSound(completionSoundSettings);
      if (response_ed5179.ok) {
        return response_ed5179;
      }
      _0x48f87a = response_ed5179.result || response_ed5179;
    } catch (error_3fd1fe) {
      _0x48f87a = error_3fd1fe;
    }
    console.warn("[completionSound] native playback failed; falling back to browser audio:", _0x48f87a);
  }
  if (typeof audioFactory !== "function") {
    return {
      ok: false,
      skipped: "no-audio-factory"
    };
  }
  const playbackUrl = await resolvePlaybackUrl(completionSoundSettings);
  if (!playbackUrl) {
    return {
      ok: false,
      skipped: "missing-url"
    };
  }
  const _0x11d2f7 = audioFactory(playbackUrl);
  if (!_0x11d2f7) {
    return {
      ok: false,
      skipped: "missing-audio"
    };
  }
  _0x11d2f7.volume = completionSoundSettings.volume;
  try {
    const _0x5cb9cc = _0x11d2f7.play?.();
    if (_0x5cb9cc && typeof _0x5cb9cc.then === "function") {
      await _0x5cb9cc;
    }
  } catch (error_554839) {
    if (!isDesktopHttpShimRuntime2) {
      try {
        const response_2b3f20 = await playNativeCompletionSound(completionSoundSettings);
        if (response_2b3f20.ok) {
          return response_2b3f20;
        }
      } catch {}
    }
    throw error_554839;
  }
  return {
    ok: true,
    url: playbackUrl
  };
}
function reportPlaybackFailure(_0x21efdc) {
  console.warn("[completionSound] playback failed:", _0x21efdc);
  if (hasReportedPlaybackFailure) {
    return;
  }
  hasReportedPlaybackFailure = true;
  globalThis.window?.showToast?.(t("coreServices.completion.soundPlaybackFailed"), "warn");
}
export async function previewCompletionSound(_0x552f35 = null) {
  const completionSoundSettings = _0x552f35 == null ? await loadCompletionSoundSettings() : normalizeCompletionSoundSettings(_0x552f35);
  try {
    return await playResolvedSound(completionSoundSettings);
  } catch (error_558a39) {
    reportPlaybackFailure(error_558a39);
    return {
      ok: false,
      error: error_558a39
    };
  }
}
export function playCompletionSound(_0x5284f5 = "generation-success") {
  _0x5284f5;
  const _0x412171 = (async () => {
    const completionSoundSettings = await loadCompletionSoundSettings();
    return await playResolvedSound(completionSoundSettings);
  })();
  _0x412171.catch(reportPlaybackFailure);
  return _0x412171;
}
export const __completionSoundServiceForTest = {
  setAudioFactory(_0xe8e831) {
    audioFactory = _0xe8e831;
  },
  reset() {
    audioFactory = _0x4c77a0 => new Audio(_0x4c77a0);
    clearCompletionSoundSettingsCache();
  },
  resolvePlaybackUrl: resolvePlaybackUrl
};
