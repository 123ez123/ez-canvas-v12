import { t } from "../../../i18n/index.js";
import { showMediaSaveSuccessToast } from "../mediaDownloadFeedback.js";
import { resolveNodeMediaDownloadFilename } from "../mediaDownloadFilename.js";
function toolbarText(_0x1438e9) {
  return t("nodeToolbar.common." + _0x1438e9);
}
export function bindImageDownloadAction(_0x330ea6) {
  const {
    toolbarEl: toolbarEl,
    getNodeData: getNodeData,
    getImage: getImage,
    localPathToUrl: localPathToUrl,
    fetchRemoteBlob: fetchRemoteBlob,
    saveMediaFile: saveMediaFile,
    showToast = globalThis.window?.showToast
  } = _0x330ea6;
  const element_1ec5c2 = toolbarEl.querySelector(".act-download");
  if (element_1ec5c2) {
    element_1ec5c2.addEventListener("click", async event_5c9523 => {
      event_5c9523.stopPropagation();
      const nodeData = getNodeData();
      if (!nodeData) {
        alert(toolbarText("nodeMissing"));
        return;
      }
      const _0x122818 = _0x2dbcb9 => {
        const _0x482882 = String(_0x2dbcb9 || "").trim();
        if (!_0x482882) {
          return "";
        }
        if (_0x482882.startsWith("http://") || _0x482882.startsWith("https://") || _0x482882.startsWith("blob:") || _0x482882.startsWith("data:")) {
          return _0x482882;
        }
        if (_0x482882.startsWith("/")) {
          return _0x482882;
        }
        return localPathToUrl(_0x482882) || "/" + _0x482882.replace(/^\/+/, "");
      };
      const _0x41a959 = _0x27ec69 => {
        const _0x2b5c85 = String(_0x27ec69 || "").trim();
        if (!_0x2b5c85) {
          return false;
        }
        if (_0x2b5c85.startsWith("/") && !_0x2b5c85.startsWith("//")) {
          return true;
        }
        try {
          const uRL = new URL(_0x2b5c85, window.location.href);
          return uRL.origin === window.location.origin;
        } catch {
          return false;
        }
      };
      const _0x3115af = _0x42b366 => {
        const _0x30dcd5 = String(_0x42b366 || "").trim();
        if (!_0x30dcd5) {
          return "";
        }
        try {
          const uRL = new URL(_0x30dcd5, window.location.href);
          if (uRL.protocol === "http:" || uRL.protocol === "https:") {
            return uRL.href;
          } else {
            return "";
          }
        } catch {
          return "";
        }
      };
      const _0x214efb = _0x4e186 => {
        return resolveNodeMediaDownloadFilename({
          nodeName: nodeData.name,
          fileName: nodeData.fileName,
          kind: "image",
          sources: [_0x4e186],
          fallbackBase: "image_" + Date.now()
        });
      };
      const _0x4b3063 = (_0x12a417, _0x2f4c1b) => {
        const element = document.createElement("a");
        element.href = _0x12a417;
        element.download = _0x2f4c1b;
        element.rel = "noopener";
        document.body.appendChild(element);
        element.click();
        element.remove();
      };
      const _0x3afb22 = _0x122818(nodeData.localPath);
      const _0x33619c = (_0x41a959(_0x3afb22) ? _0x3afb22 : "") || (_0x41a959(nodeData.src) ? nodeData.src : "");
      const sourceUrl = nodeData.sourceUrl || nodeData.src || nodeData.resultUrl || nodeData.imageUrl || nodeData.thumbUrl;
      const _0x42c975 = String(nodeData.type || "").trim() === "ai-image" && !_0x41a959(sourceUrl) ? "" : sourceUrl;
      const _0x2b5187 = _0x214efb(_0x33619c || _0x42c975);
      if (!_0x33619c && !_0x42c975 && !nodeData.sourceId) {
        if (String(nodeData.type || "").trim() === "ai-image") {
          const _0x5298e2 = "生成图片尚未成功保存到本地，请重新生成后再下载。";
          if (typeof showToast === "function") {
            showToast(_0x5298e2, "error");
          } else {
            alert(_0x5298e2);
          }
          return;
        }
        alert(toolbarText("noDownloadableImage"));
        return;
      }
      const _0x1e90c9 = _0x33619c ? nodeData.localPath || _0x33619c : _0x41a959(_0x42c975) ? _0x42c975 : "";
      const _0x1f225f = _0x1e90c9 ? _0x33619c || _0x42c975 : _0x3115af(_0x42c975);
      if (typeof saveMediaFile === "function" && (_0x1e90c9 || _0x1f225f)) {
        try {
          const _0xc63af0 = await saveMediaFile({
            kind: "image",
            localPath: _0x1e90c9,
            url: _0x1f225f,
            filename: _0x2b5187
          });
          if (_0xc63af0?.canceled) {
            return;
          }
          if (_0xc63af0?.success !== false) {
            showMediaSaveSuccessToast({
              result: _0xc63af0,
              kind: "image",
              showToast: showToast
            });
            return;
          }
          throw new Error(_0xc63af0?.error || "图片保存失败");
        } catch (error_5e13a1) {
          const _0x1cd1c2 = String(error_5e13a1?.message || error_5e13a1 || "图片保存失败");
          if (typeof showToast === "function") {
            showToast(_0x1cd1c2, "error");
          } else {
            alert(_0x1cd1c2);
          }
          return;
        }
      }
      if (_0x33619c) {
        _0x4b3063(_0x33619c, _0x2b5187);
        return;
      }
      if (nodeData.sourceId) {
        let _0x471262 = null;
        try {
          _0x471262 = await getImage(nodeData.sourceId);
        } catch {}
        if (_0x471262) {
          if (typeof saveMediaFile === "function") {
            try {
              const _0x46204e = await saveMediaFile({
                kind: "image",
                blob: _0x471262,
                filename: _0x2b5187
              });
              if (_0x46204e?.canceled) {
                return;
              }
              if (_0x46204e?.success !== false) {
                showMediaSaveSuccessToast({
                  result: _0x46204e,
                  kind: "image",
                  showToast: showToast
                });
                return;
              }
              throw new Error(_0x46204e?.error || "图片保存失败");
            } catch (error_b053c7) {
              const _0xd1b949 = String(error_b053c7?.message || error_b053c7 || "图片保存失败");
              if (typeof showToast === "function") {
                showToast(_0xd1b949, "error");
              } else {
                alert(_0xd1b949);
              }
              return;
            }
          }
          const objectURL = window.URL.createObjectURL(_0x471262);
          _0x4b3063(objectURL, _0x2b5187);
          setTimeout(() => window.URL.revokeObjectURL(objectURL), 1000);
          return;
        }
      }
      if (!_0x42c975) {
        alert(toolbarText("noDownloadableImage"));
        return;
      }
      if (_0x41a959(_0x42c975)) {
        _0x4b3063(_0x42c975, _0x2b5187);
        return;
      }
      try {
        const abortController = new AbortController();
        const _0x2feab5 = setTimeout(() => abortController.abort(), 15000);
        const remoteBlob = await fetchRemoteBlob(_0x42c975, {
          signal: abortController.signal
        });
        clearTimeout(_0x2feab5);
        const objectURL = window.URL.createObjectURL(remoteBlob);
        _0x4b3063(objectURL, _0x2b5187);
        setTimeout(() => window.URL.revokeObjectURL(objectURL), 1000);
      } catch {
        _0x4b3063(_0x42c975, _0x2b5187);
      }
    });
  }
}
