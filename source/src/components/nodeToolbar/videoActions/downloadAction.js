import { t } from "../../../i18n/index.js";
import { showMediaSaveSuccessToast } from "../mediaDownloadFeedback.js";
import { resolveNodeMediaDownloadFilename } from "../mediaDownloadFilename.js";
function toolbarText(_0x62fb7f) {
  return t("nodeToolbar.common." + _0x62fb7f);
}
export function bindVideoDownloadAction(_0x538db7) {
  const {
    toolbarEl: toolbarEl,
    fetchRemoteBlob: fetchRemoteBlob,
    _triggerHrefDownload: _triggerHrefDownload,
    _isProbablyLocalUrl: _isProbablyLocalUrl,
    _getCurrentVideoUrl: _getCurrentVideoUrl,
    _getCurrentVideoLocalPath: _getCurrentVideoLocalPath,
    _getLatestNodeData: _getLatestNodeData,
    saveMediaFile: saveMediaFile,
    showToast = globalThis.window?.showToast
  } = _0x538db7;
  const element_180ba5 = toolbarEl.querySelector(".act-download");
  if (element_180ba5) {
    element_180ba5.addEventListener("click", async event_3bb661 => {
      event_3bb661.stopPropagation();
      const _0x4953d4 = _getCurrentVideoUrl();
      if (!_0x4953d4) {
        alert(toolbarText("noDownloadableVideo"));
        return;
      }
      const _0x1a2dd4 = _getLatestNodeData?.() || {};
      const nodeMediaDownloadFilename = resolveNodeMediaDownloadFilename({
        nodeName: _0x1a2dd4.name,
        fileName: _0x1a2dd4.fileName,
        kind: "video",
        sources: [_0x4953d4],
        fallbackBase: "video_" + Date.now()
      });
      if (typeof saveMediaFile === "function") {
        try {
          const _0x11de4e = await saveMediaFile({
            kind: "video",
            localPath: _getCurrentVideoLocalPath?.() || "",
            url: _0x4953d4,
            filename: nodeMediaDownloadFilename
          });
          if (_0x11de4e?.canceled) {
            return;
          }
          if (_0x11de4e?.success !== false) {
            showMediaSaveSuccessToast({
              result: _0x11de4e,
              kind: "video",
              showToast: showToast
            });
            return;
          }
          throw new Error(_0x11de4e?.error || "视频保存失败");
        } catch (error_4e399b) {
          const _0x31f83c = String(error_4e399b?.message || error_4e399b || "视频保存失败");
          if (typeof showToast === "function") {
            showToast(_0x31f83c, "error");
          } else {
            alert(_0x31f83c);
          }
          return;
        }
      }
      if (_isProbablyLocalUrl(_0x4953d4)) {
        _triggerHrefDownload(_0x4953d4, nodeMediaDownloadFilename);
        return;
      }
      try {
        const abortController = new AbortController();
        const _0x179264 = setTimeout(() => abortController.abort(), 20000);
        const remoteBlob = await fetchRemoteBlob(_0x4953d4, {
          signal: abortController.signal
        });
        clearTimeout(_0x179264);
        const objectURL = window.URL.createObjectURL(remoteBlob);
        _triggerHrefDownload(objectURL, nodeMediaDownloadFilename);
        setTimeout(() => window.URL.revokeObjectURL(objectURL), 1500);
      } catch {
        _triggerHrefDownload(_0x4953d4, nodeMediaDownloadFilename);
      }
    });
  }
}
