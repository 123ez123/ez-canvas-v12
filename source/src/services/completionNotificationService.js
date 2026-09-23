import { loadCompletionSoundSettings } from "./completionSoundService.js";
import { desktopBridge } from "./desktopBridge.js";
import { t } from "../i18n/index.js";
import { ensureVideoResultThumbnail } from "../../api/videoResultThumbnailApi.js";
import { normalizeLocalPath } from "../utils/localMediaPath.js";
const IMAGE_FILE_EXTENSION_RE = /\.(?:png|jpe?g|webp|gif|bmp|avif)$/i;
const clickSubscribers = new Set();
let unsubscribeDesktopClicks = null;
export function dispatchCompletionClick(_0x2a83fe) {
  for (const _0x59e5c0 of clickSubscribers) {
    try {
      _0x59e5c0(_0x2a83fe);
    } catch (error_110801) {
      console.warn("[completionNotification] navigation failed:", error_110801);
    }
  }
}
function showCompletionToast(_0xc1ba10) {
  const navigation = _0xc1ba10?.navigation;
  if (!["canvas", "replacement-studio"].includes(navigation?.source)) {
    return;
  }
  const text = normalizeText(_0xc1ba10.nodeName || _0xc1ba10.node?.name || _0xc1ba10.node?.title);
  const text2 = normalizeText(_0xc1ba10.body) || (text ? t("coreServices.completion.notificationNodeBody", {
    name: text
  }) : t("coreServices.completion.notificationBody"));
  const _0xa33234 = {
    ...navigation
  };
  globalThis.window?.showToast?.(text2, "success", 10000, {
    ariaLabel: text2 + "，点击查看结果",
    onClick: () => dispatchCompletionClick(_0xa33234)
  });
}
function getNotificationApi() {
  return desktopBridge.notification;
}
function normalizeText(_0x309546) {
  return String(_0x309546 || "").replace(/\s+/g, " ").trim();
}
function normalizeMediaKind(_0x60572c) {
  const _0x2d9bc1 = normalizeText(_0x60572c).toLowerCase();
  if (_0x2d9bc1 === "video" || _0x2d9bc1.includes("video")) {
    return "video";
  }
  if (_0x2d9bc1 === "image" || _0x2d9bc1.includes("image")) {
    return "image";
  }
  return "";
}
function getPrimaryMediaItem(_0x2f6b87 = {}, _0x35e2b7 = "") {
  const _0x30710c = _0x35e2b7 === "video" ? "videos" : "images";
  const _0x6a624a = _0x35e2b7 === "video" ? "mainVideoIndex" : "mainImageIndex";
  const _0x8c0e28 = Array.isArray(_0x2f6b87?.[_0x30710c]) ? _0x2f6b87[_0x30710c] : [];
  if (_0x8c0e28.length === 0) {
    return _0x2f6b87;
  }
  const _0x1ae178 = Math.max(0, Math.trunc(Number(_0x2f6b87?.[_0x6a624a]) || 0));
  const _0x22b3a5 = _0x8c0e28[_0x1ae178] || _0x8c0e28.find(_0x43e840 => _0x43e840 && !_0x43e840.error);
  if (_0x22b3a5 && typeof _0x22b3a5 === "object") {
    return {
      ..._0x2f6b87,
      ..._0x22b3a5
    };
  } else {
    return _0x2f6b87;
  }
}
function resolveMediaKind(_0x3e5b7b = {}, _0x58e0af = {}) {
  const _0x486f2e = [_0x3e5b7b?.mediaKind, _0x58e0af?.outputType, _0x58e0af?.taskType, _0x58e0af?.type];
  for (const _0x42ab54 of _0x486f2e) {
    const mediaKind = normalizeMediaKind(_0x42ab54);
    if (mediaKind) {
      return mediaKind;
    }
  }
  if (Array.isArray(_0x58e0af?.videos) || normalizeText(_0x58e0af?.videoUrl || _0x58e0af?.outputVideoUrl)) {
    return "video";
  }
  if (Array.isArray(_0x58e0af?.images) || normalizeText(_0x58e0af?.imageUrl || _0x58e0af?.outputUrl)) {
    return "image";
  }
  return "";
}
function resolveImageThumbnailLocalPath(asset = {}) {
  const _0x10d787 = [asset?.thumbLocalPath, asset?.thumbnailLocalPath, asset?.posterLocalPath, asset?.displayLocalPath, asset?.localPath, asset?.originalLocalPath, asset?.thumbUrl, asset?.thumbnailUrl, asset?.posterUrl, asset?.imageUrl, asset?.sourceUrl, asset?.outputUrl];
  for (const _0x35b0af of _0x10d787) {
    const localPath = normalizeLocalPath(_0x35b0af);
    if (localPath && IMAGE_FILE_EXTENSION_RE.test(localPath)) {
      return localPath;
    }
  }
  return "";
}
export async function buildGenerationCompleteNotificationRequest(_0x47df8b = {}, {
  ensureVideoThumbnail = ensureVideoResultThumbnail
} = {}) {
  const _0x24b514 = _0x47df8b?.node && typeof _0x47df8b.node === "object" && !Array.isArray(_0x47df8b.node) ? _0x47df8b.node : {};
  const text = normalizeText(_0x47df8b?.nodeName || _0x24b514?.name || _0x24b514?.title);
  const mediaKind = resolveMediaKind(_0x47df8b, _0x24b514);
  let primaryMediaItem = getPrimaryMediaItem(_0x24b514, mediaKind);
  if (mediaKind === "video" && typeof ensureVideoThumbnail === "function") {
    try {
      primaryMediaItem = await ensureVideoThumbnail(primaryMediaItem);
    } catch {}
  }
  const _0x385784 = mediaKind === "image" || mediaKind === "video" ? resolveImageThumbnailLocalPath(primaryMediaItem) : "";
  const _0x33a5ab = text ? t("coreServices.completion.notificationNodeBody", {
    name: text
  }) : t("coreServices.completion.notificationBody");
  return {
    title: normalizeText(_0x47df8b?.title) || "EZ Canvas",
    body: normalizeText(_0x47df8b?.body) || _0x33a5ab,
    ...(_0x385784 ? {
      thumbnailLocalPath: _0x385784
    } : {}),
    ...(_0x47df8b?.navigation && typeof _0x47df8b.navigation === "object" ? {
      navigation: {
        ..._0x47df8b.navigation
      }
    } : {})
  };
}
export function subscribeGenerationCompleteNotificationClicks(_0x336389) {
  if (typeof _0x336389 !== "function") {
    return () => {};
  }
  clickSubscribers.add(_0x336389);
  if (!unsubscribeDesktopClicks) {
    unsubscribeDesktopClicks = getNotificationApi()?.onGenerationCompleteClick?.(dispatchCompletionClick) || (() => {});
  }
  return () => {
    clickSubscribers.delete(_0x336389);
    if (clickSubscribers.size) {
      return;
    }
    unsubscribeDesktopClicks?.();
    unsubscribeDesktopClicks = null;
  };
}
export function showGenerationCompleteNotification(_0x432834 = {}) {
  showCompletionToast(_0x432834);
  const notificationApi = getNotificationApi();
  const showGenerationComplete = notificationApi?.showGenerationComplete;
  if (notificationApi?.isAvailable?.() === false || typeof showGenerationComplete !== "function") {
    return Promise.resolve({
      success: true,
      shown: false,
      reason: "unavailable"
    });
  }
  const _0x9439e3 = (async () => {
    const completionSoundSettings = await loadCompletionSoundSettings();
    if (completionSoundSettings.notificationEnabled === false) {
      return {
        success: true,
        shown: false,
        reason: "disabled"
      };
    }
    const generationCompleteNotificationRequest = await buildGenerationCompleteNotificationRequest(_0x432834);
    return showGenerationComplete(generationCompleteNotificationRequest);
  })();
  if (_0x9439e3 && typeof _0x9439e3.catch === "function") {
    _0x9439e3.catch(_0x42cb2b => {
      console.warn("[completionNotification] show failed:", _0x42cb2b);
    });
  }
  return _0x9439e3;
}
