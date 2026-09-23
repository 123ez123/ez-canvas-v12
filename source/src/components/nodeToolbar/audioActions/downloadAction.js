import { saveMediaDownload } from "../../../services/downloadSaveService.js";
import { normalizeLocalPath } from "../../../utils/localMediaPath.js";
import { showMediaSaveSuccessToast } from "../mediaDownloadFeedback.js";
import { resolveNodeMediaDownloadFilename } from "../mediaDownloadFilename.js";
function firstNonEmptyString(..._0x497a35) {
  for (const _0x351eb2 of _0x497a35) {
    const _0x4f5733 = String(_0x351eb2 || "").trim();
    if (_0x4f5733) {
      return _0x4f5733;
    }
  }
  return "";
}
function normalizeAudioDownloadUrl(_0x2c3029) {
  const _0x522ac4 = String(_0x2c3029 || "").trim();
  if (!_0x522ac4) {
    return "";
  }
  if (/^(?:https?:|blob:|data:)/i.test(_0x522ac4)) {
    return _0x522ac4;
  }
  if (_0x522ac4.startsWith("/")) {
    return _0x522ac4;
  }
  return "/" + _0x522ac4.replace(/^\/+/, "");
}
export function resolveAudioDownloadTarget({
  nodeData = {},
  audioElement = null
} = {}) {
  const _0x578b67 = firstNonEmptyString(nodeData.localPath, nodeData.audioUrl, nodeData.src, nodeData.url, nodeData.resultUrl, audioElement?.currentSrc, audioElement?.src);
  const audioDownloadUrl = normalizeAudioDownloadUrl(_0x578b67);
  if (!audioDownloadUrl) {
    return null;
  }
  return {
    url: audioDownloadUrl,
    filename: resolveNodeMediaDownloadFilename({
      nodeName: nodeData.name,
      fileName: nodeData.fileName,
      kind: "audio",
      sources: [nodeData.localPath, nodeData.audioUrl, nodeData.src, nodeData.url, nodeData.resultUrl, audioDownloadUrl],
      fallbackBase: "audio"
    })
  };
}
export function triggerAudioDownload(_0x4bb847, _0x360760 = globalThis.document) {
  if (!_0x4bb847?.url || !_0x360760?.createElement || !_0x360760?.body) {
    return false;
  }
  const element = _0x360760.createElement("a");
  element.href = _0x4bb847.url;
  element.download = _0x4bb847.filename || "audio.mp3";
  element.rel = "noopener";
  _0x360760.body.appendChild(element);
  element.click();
  element.remove?.();
  if (element.parentNode) {
    element.parentNode.removeChild(element);
  }
  return true;
}
export function bindAudioDownloadAction({
  button: element_4f0706,
  getNodeData: _0x544e8c,
  getAudioElement: _0x7a8e94,
  notifyMissing: _0x407be0,
  saveMediaFile = saveMediaDownload,
  documentRef = globalThis.document,
  showToast = globalThis.window?.showToast
} = {}) {
  if (!element_4f0706) {
    return () => {};
  }
  const _0x2adee2 = async _0x13f4f5 => {
    _0x13f4f5?.preventDefault?.();
    _0x13f4f5?.stopPropagation?.();
    const audioDownloadTarget = resolveAudioDownloadTarget({
      nodeData: typeof _0x544e8c === "function" ? _0x544e8c() : {},
      audioElement: typeof _0x7a8e94 === "function" ? _0x7a8e94() : null
    });
    if (!audioDownloadTarget) {
      if (typeof _0x407be0 === "function") {
        _0x407be0();
      }
      return;
    }
    if (typeof saveMediaFile !== "function") {
      triggerAudioDownload(audioDownloadTarget, documentRef);
      return;
    }
    try {
      const _0x5cd759 = await saveMediaFile({
        kind: "audio",
        localPath: normalizeLocalPath(audioDownloadTarget.url),
        url: audioDownloadTarget.url,
        filename: audioDownloadTarget.filename
      });
      if (_0x5cd759?.canceled) {
        return;
      }
      if (_0x5cd759?.success !== false) {
        showMediaSaveSuccessToast({
          result: _0x5cd759,
          kind: "audio",
          showToast: showToast
        });
        return;
      }
      throw new Error(_0x5cd759?.error || "音频保存失败");
    } catch (error_324821) {
      const _0x287295 = String(error_324821?.message || error_324821 || "音频保存失败");
      if (typeof showToast === "function") {
        showToast(_0x287295, "error");
      }
    }
  };
  element_4f0706.addEventListener("click", _0x2adee2);
  return () => element_4f0706.removeEventListener("click", _0x2adee2);
}
