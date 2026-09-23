import { buildImageNodeStorageFields } from "../../services/imageDerivativeService.js";
import { pickResultLocalPath, urlToLocalPath } from "../../utils/localMediaPath.js";
import { t } from "../../i18n/index.js";
export function registerResourceUploadEntry({
  store: _0x1abd0a,
  uploadFile: _0x261ff4,
  getBaseName: _0x2dbc41,
  getCurrentProjectId: _0x4c3f5f
}) {
  const _0x146785 = async _0x5af1c5 => {
    const id = _0x5af1c5?.detail?.id;
    const file = _0x5af1c5?.detail?.file;
    if (!id || !file) {
      return;
    }
    const _0x35f2b1 = _0x1abd0a.getState().nodes[id];
    if (!_0x35f2b1) {
      return;
    }
    try {
      const _0x54ae13 = _0x4c3f5f?.() || "default_v2_project";
      const response_d6f5bd = await _0x261ff4(file, _0x54ae13);
      const _0x2813bc = _0x2dbc41(file.name);
      if (_0x2813bc) {
        _0x1abd0a.renameNode(id, _0x2813bc);
      }
      const elementById = document.getElementById(id);
      const __v2_name_el = elementById?.__v2_name_el;
      if (__v2_name_el && _0x2813bc) {
        __v2_name_el.textContent = _0x2813bc;
      }
      const url = response_d6f5bd.url;
      const resultLocalPath = pickResultLocalPath(response_d6f5bd) || urlToLocalPath(url);
      _0x1abd0a.updateNodeData(id, {
        src: url,
        localPath: resultLocalPath,
        assetId: response_d6f5bd.assetId || "",
        originalLocalPath: response_d6f5bd.originalLocalPath || response_d6f5bd.localPath || "",
        posterLocalPath: response_d6f5bd.posterLocalPath || "",
        waveformLocalPath: response_d6f5bd.waveformLocalPath || "",
        derivativeStatus: response_d6f5bd.derivativeStatus || response_d6f5bd.status || "",
        mediaTaskId: response_d6f5bd.mediaTaskId || "",
        mediaTaskKind: response_d6f5bd.mediaTaskKind || "",
        mediaTaskStatus: response_d6f5bd.mediaTaskStatus || "",
        mediaTaskProgress: Number(response_d6f5bd.mediaTaskProgress || 0) || 0,
        mediaTaskError: response_d6f5bd.mediaTaskError || "",
        ...buildImageNodeStorageFields(response_d6f5bd),
        fileName: file.name || response_d6f5bd.filename
      });
    } catch (error_4a14e7) {
      console.error("上传失败:", error_4a14e7);
      window.showToast(t("previewUpload.uploadFailed"));
    }
  };
  window.addEventListener("v2:resource-upload", _0x146785);
  return () => window.removeEventListener("v2:resource-upload", _0x146785);
}
