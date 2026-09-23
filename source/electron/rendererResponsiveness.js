const BACKGROUND_THROTTLE_SWITCHES = Object.freeze(["disable-background-timer-throttling", "disable-renderer-backgrounding", "disable-backgrounding-occluded-windows"]);
const DISABLED_BACKGROUND_FEATURES = "CalculateNativeWinOcclusion,IntensiveWakeUpThrottling,UseEcoQoSForBackgroundProcess";
const MEDIA_ACCELERATION_ENV = "AIC_ELECTRON_MEDIA_ACCELERATION";
const CANVAS_ACCELERATION_ENV = "AIC_ELECTRON_CANVAS_ACCELERATION";
const DISABLE_RENDERER_ACCESSIBILITY_ENV = "AIC_ELECTRON_DISABLE_RENDERER_ACCESSIBILITY";
const MEDIA_ACCELERATION_DISABLE_VALUES = new Set(["0", "false", "no", "off", "disable", "disabled", "default", "system"]);
const MEDIA_ACCELERATION_ENABLE_VALUES = new Set(["1", "true", "yes", "on", "enable", "enabled", "media", "balanced"]);
const WINDOWS_MEDIA_ACCELERATION_SWITCHES = Object.freeze([["autoplay-policy", "no-user-gesture-required"], ["ignore-gpu-blocklist", ""]]);
const WINDOWS_CANVAS_ACCELERATION_SWITCHES = Object.freeze([["ignore-gpu-blocklist", ""], ["enable-gpu-rasterization", ""], ["force-gpu-rasterization", ""], ["enable-zero-copy", ""], ["use-angle", "d3d11"]]);
function readEnvToggle(_0x37b950, _0x569075) {
  return String(_0x37b950?.[_0x569075] || "").trim().toLowerCase();
}
function shouldInstallMediaAccelerationProfile(_0x2399db = process.env, _0xf301e2 = process.platform) {
  const envToggle = readEnvToggle(_0x2399db, MEDIA_ACCELERATION_ENV);
  if (MEDIA_ACCELERATION_DISABLE_VALUES.has(envToggle)) {
    return false;
  }
  if (MEDIA_ACCELERATION_ENABLE_VALUES.has(envToggle)) {
    return true;
  }
  if (envToggle) {
    return true;
  }
  return false;
}
function shouldInstallCanvasAccelerationProfile(_0x255c91 = process.env, _0x209f68 = process.platform) {
  const envToggle = readEnvToggle(_0x255c91, CANVAS_ACCELERATION_ENV);
  if (MEDIA_ACCELERATION_DISABLE_VALUES.has(envToggle)) {
    return false;
  }
  if (MEDIA_ACCELERATION_ENABLE_VALUES.has(envToggle)) {
    return _0x209f68 === "win32";
  }
  if (envToggle) {
    return _0x209f68 === "win32";
  }
  return _0x209f68 === "win32";
}
function shouldDisableRendererAccessibility(_0xaef0e9 = process.env) {
  const envToggle = readEnvToggle(_0xaef0e9, DISABLE_RENDERER_ACCESSIBILITY_ENV);
  if (MEDIA_ACCELERATION_DISABLE_VALUES.has(envToggle)) {
    return false;
  }
  if (MEDIA_ACCELERATION_ENABLE_VALUES.has(envToggle)) {
    return true;
  }
  return !!envToggle;
}
function appendChromiumSwitch(_0x497876, _0x3d6fdc, _0x13c645 = "") {
  try {
    if (_0x13c645) {
      _0x497876.appendSwitch(_0x3d6fdc, _0x13c645);
    } else {
      _0x497876.appendSwitch(_0x3d6fdc);
    }
  } catch (error_3b1386) {
    const _0x2c211 = _0x13c645 ? "=" + _0x13c645 : "";
    console.warn("[electron] failed to append Chromium switch " + _0x3d6fdc + _0x2c211 + ":", error_3b1386);
  }
}
export function configureRendererResponsiveness(_0x4b34be) {
  const commandLine = _0x4b34be?.commandLine;
  if (!commandLine?.appendSwitch) {
    return;
  }
  for (const _0x309c40 of BACKGROUND_THROTTLE_SWITCHES) {
    appendChromiumSwitch(commandLine, _0x309c40);
  }
  try {
    commandLine.appendSwitch("disable-features", DISABLED_BACKGROUND_FEATURES);
  } catch (error_4a9af9) {
    console.warn("[electron] failed to disable Chromium background features:", error_4a9af9);
  }
  if (shouldInstallCanvasAccelerationProfile(_0x4b34be?.env || process.env, _0x4b34be?.platform || process.platform)) {
    for (const [_0x4121ef, _0x4b1641] of WINDOWS_CANVAS_ACCELERATION_SWITCHES) {
      appendChromiumSwitch(commandLine, _0x4121ef, _0x4b1641);
    }
  }
  if (shouldInstallMediaAccelerationProfile(_0x4b34be?.env || process.env, _0x4b34be?.platform || process.platform)) {
    for (const [_0x5bb3fc, _0x1334b1] of WINDOWS_MEDIA_ACCELERATION_SWITCHES) {
      appendChromiumSwitch(commandLine, _0x5bb3fc, _0x1334b1);
    }
  }
  if (shouldDisableRendererAccessibility(_0x4b34be?.env || process.env)) {
    appendChromiumSwitch(commandLine, "disable-renderer-accessibility");
  }
}
export const __rendererResponsivenessForTest = {
  BACKGROUND_THROTTLE_SWITCHES: BACKGROUND_THROTTLE_SWITCHES,
  CANVAS_ACCELERATION_ENV: CANVAS_ACCELERATION_ENV,
  DISABLED_BACKGROUND_FEATURES: DISABLED_BACKGROUND_FEATURES,
  DISABLE_RENDERER_ACCESSIBILITY_ENV: DISABLE_RENDERER_ACCESSIBILITY_ENV,
  MEDIA_ACCELERATION_ENV: MEDIA_ACCELERATION_ENV,
  WINDOWS_CANVAS_ACCELERATION_SWITCHES: WINDOWS_CANVAS_ACCELERATION_SWITCHES,
  WINDOWS_MEDIA_ACCELERATION_SWITCHES: WINDOWS_MEDIA_ACCELERATION_SWITCHES,
  shouldInstallCanvasAccelerationProfile: shouldInstallCanvasAccelerationProfile,
  shouldDisableRendererAccessibility: shouldDisableRendererAccessibility,
  shouldInstallMediaAccelerationProfile: shouldInstallMediaAccelerationProfile
};
