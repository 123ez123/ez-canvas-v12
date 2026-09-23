import AppStoreDefault from "../core/stores/appStore.js";
import { t } from "../i18n/index.js";
import { uploadFile } from "./project.js";
import { readFileNaturalSize } from "../services/fileService.js";
import { applyUploadedPreviewAudioResult, applyUploadedPreviewImageResult, applyUploadedPreviewVideoResult } from "./previewUploadResult.js";
const PREVIEW_UPLOAD_TYPES = {
  image: {
    accept: "image/*",
    mimePrefix: "image/",
    labelKey: "previewUpload.types.image",
    successMessageKey: "previewUpload.success.image",
    applyResult: applyUploadedPreviewImageResult,
    nodeTypes: new Set(["source-image", "image", "ai-image"])
  },
  video: {
    accept: "video/*",
    mimePrefix: "video/",
    labelKey: "previewUpload.types.video",
    successMessageKey: "previewUpload.success.video",
    applyResult: applyUploadedPreviewVideoResult,
    nodeTypes: new Set(["source-video", "video", "ai-video"])
  },
  audio: {
    accept: "audio/*",
    mimePrefix: "audio/",
    labelKey: "previewUpload.types.audio",
    successMessageKey: "previewUpload.success.audio",
    applyResult: applyUploadedPreviewAudioResult,
    nodeTypes: new Set(["source-audio", "audio", "ai-audio"])
  }
};
const OPTIMISTIC_IMAGE_PREVIEW_SELECTOR = ".preview-upload-optimistic-media";
const DEFAULT_OPTIMISTIC_PREVIEW_FINALIZE_DELAY_MS = 350;
const DEFAULT_OPTIMISTIC_PREVIEW_COMMIT_TIMEOUT_MS = 30000;
function shouldReadPreviewUploadNaturalSize(_0x4cf582 = {}) {
  return _0x4cf582.kind === "image";
}
function previewUploadText(_0x524c7d, _0x2b000d = {}) {
  return t("previewUpload." + _0x524c7d, _0x2b000d);
}
function getPreviewUploadTypeLabel(_0x2ffa1e) {
  return t(_0x2ffa1e.labelKey);
}
function getPreviewUploadSuccessMessage(_0x4324bf) {
  return t(_0x4324bf.successMessageKey);
}
function getState(_0x4efdd9) {
  return _0x4efdd9?.getState?.() || {};
}
function getToast(_0x10c1ce) {
  if (typeof _0x10c1ce === "function") {
    return _0x10c1ce;
  } else {
    return globalThis.window?.showToast;
  }
}
function setButtonBusy(_0x45c5e3, _0x1eee28) {
  if (!_0x45c5e3) {
    return;
  }
  if (_0x1eee28) {
    if (!_0x45c5e3.dataset.previewUploadLabel) {
      _0x45c5e3.dataset.previewUploadLabel = _0x45c5e3.textContent || previewUploadText("upload");
    }
    _0x45c5e3.disabled = true;
    _0x45c5e3.textContent = previewUploadText("uploading");
    return;
  }
  _0x45c5e3.disabled = false;
  _0x45c5e3.textContent = _0x45c5e3.dataset.previewUploadLabel || previewUploadText("upload");
}
function setToolbarUploadButtonBusy(element_428e01, _0x931827) {
  if (!element_428e01) {
    return;
  }
  element_428e01.disabled = _0x931827 === true;
  element_428e01.classList?.toggle?.("is-uploading", _0x931827 === true);
  element_428e01.classList?.toggle?.("is-task-running", _0x931827 === true);
  if (_0x931827 === true) {
    element_428e01.setAttribute?.("aria-busy", "true");
  } else {
    element_428e01.removeAttribute?.("aria-busy");
  }
}
function createToolbarUploadInput(_0xd9b49f) {
  const ownerDocument = _0xd9b49f?.ownerDocument || globalThis.document || null;
  if (!ownerDocument?.createElement) {
    return null;
  }
  const element = ownerDocument.createElement("input");
  element.type = "file";
  element.hidden = true;
  element.className = "node-toolbar-upload-input";
  const parentNode = _0xd9b49f?.closest?.(".node-floating-toolbar") || _0xd9b49f?.parentNode || ownerDocument.body || null;
  parentNode?.appendChild?.(element);
  return element;
}
function getUrlApi() {
  return globalThis.URL || globalThis.webkitURL || null;
}
function safelyCreateObjectUrl(_0x9f2e23) {
  const urlApi = getUrlApi();
  if (!_0x9f2e23 || typeof urlApi?.createObjectURL !== "function") {
    return "";
  }
  try {
    return String(urlApi.createObjectURL(_0x9f2e23) || "").trim();
  } catch {
    return "";
  }
}
function safelyRevokeObjectUrl(_0x5d3aec) {
  if (!_0x5d3aec || !String(_0x5d3aec).startsWith("blob:")) {
    return;
  }
  const urlApi = getUrlApi();
  try {
    urlApi?.revokeObjectURL?.(_0x5d3aec);
  } catch {}
}
function getMountedPreviewElement(_0x24e3a3) {
  const _0x1966e7 = String(_0x24e3a3 || "").trim();
  if (!_0x1966e7) {
    return null;
  }
  const v2Renderer = globalThis.window?.v2Renderer;
  try {
    v2Renderer?.hydrateDeferredNodeForImmediateMedia?.(_0x1966e7);
  } catch {}
  try {
    const _0x285d53 = v2Renderer?.queryMountedNodeElement?.(_0x1966e7, ".img-node-preview");
    if (_0x285d53) {
      return _0x285d53;
    }
  } catch {}
  const document = globalThis.document;
  const element_4d1928 = typeof v2Renderer?.getMountedWrapper === "function" ? v2Renderer.getMountedWrapper(_0x1966e7) : null;
  if (element_4d1928?.querySelector) {
    return element_4d1928.querySelector(".img-node-preview");
  }
  const _0x2b8c5a = typeof document?.getElementById === "function" ? document.getElementById(_0x1966e7) : null;
  return _0x2b8c5a?.querySelector?.(".img-node-preview") || null;
}
function clearExistingOptimisticImagePreview(element_2f495e) {
  if (!element_2f495e) {
    return;
  }
  if (typeof element_2f495e._previewUploadOptimisticCleanup === "function") {
    element_2f495e._previewUploadOptimisticCleanup({
      delayMs: 0,
      force: true
    });
    return;
  }
  element_2f495e.querySelectorAll?.(OPTIMISTIC_IMAGE_PREVIEW_SELECTOR)?.forEach(_0x48dad4 => _0x48dad4.remove?.());
}
function hasClassName(_0x292d6f, _0xb1dc6c) {
  return _0x292d6f?.classList?.contains?.(_0xb1dc6c) || String(_0x292d6f?.className || "").split(/\s+/).includes(_0xb1dc6c);
}
function getPreviewImageElements(_0x344317) {
  const _0x5f40a4 = Array.from(_0x344317?.querySelectorAll?.("img") || []);
  return _0x5f40a4.filter(_0x3473c6 => !hasClassName(_0x3473c6, "preview-upload-optimistic-media"));
}
function getImageElementSrc(_0x2b4f78) {
  return String(_0x2b4f78?.currentSrc || _0x2b4f78?.src || _0x2b4f78?.getAttribute?.("src") || "").trim();
}
function getImageElementAttributeSrc(_0x39a500) {
  return String(_0x39a500?.src || _0x39a500?.getAttribute?.("src") || "").trim();
}
function normalizeUrlPathForCompare(_0x427fab = "") {
  const _0x2d97cb = String(_0x427fab || "").trim();
  if (!_0x2d97cb) {
    return "";
  }
  try {
    return new URL(_0x2d97cb, "http://aic.local").pathname.replace(/\/+/g, "/");
  } catch {
    return _0x2d97cb.split("?")[0].split("#")[0].replace(/\\/g, "/");
  }
}
function imageSrcMatchesExpected(_0x373c64 = "", _0x2baa3f = []) {
  const urlPathForCompare = normalizeUrlPathForCompare(_0x373c64);
  if (!urlPathForCompare) {
    return false;
  }
  const _0x5b4eec = _0x2baa3f.map(_0x4f2e51 => normalizeUrlPathForCompare(_0x4f2e51)).filter(Boolean);
  if (_0x5b4eec.length === 0) {
    return true;
  }
  return _0x5b4eec.some(_0x53628e => urlPathForCompare === _0x53628e || urlPathForCompare.endsWith(_0x53628e));
}
function toUploadedPreviewLocalUrl(_0x50941f = "") {
  const _0x4630bb = String(_0x50941f || "").trim().replace(/\\/g, "/");
  if (!_0x4630bb) {
    return "";
  }
  if (/^(?:https?:|blob:|data:|aic-local-preview:)/i.test(_0x4630bb)) {
    return _0x4630bb;
  }
  if (_0x4630bb.startsWith("/")) {
    return _0x4630bb;
  } else {
    return "/" + _0x4630bb;
  }
}
function resolveUploadedPreviewImageExpectedUrls(_0x1d2efa = {}) {
  return Array.from(new Set([_0x1d2efa?.displayUrl, _0x1d2efa?.originalUrl, _0x1d2efa?.url, toUploadedPreviewLocalUrl(_0x1d2efa?.displayLocalPath), toUploadedPreviewLocalUrl(_0x1d2efa?.originalLocalPath), toUploadedPreviewLocalUrl(_0x1d2efa?.localPath)].map(_0x118dd1 => String(_0x118dd1 || "").trim()).filter(Boolean)));
}
function getMountedPreviewImageSrc(_0x2e860d) {
  const previewImageElements = getPreviewImageElements(_0x2e860d);
  for (const _0x243031 of previewImageElements) {
    const imageElementSrc = getImageElementSrc(_0x243031);
    if (imageElementSrc) {
      return imageElementSrc;
    }
  }
  return "";
}
function waitForUploadedPreviewImageCommit({
  nodeId: _0x4114f5,
  previousSrc = "",
  expectedUrls = [],
  timeoutMs = DEFAULT_OPTIMISTIC_PREVIEW_COMMIT_TIMEOUT_MS,
  onPoll = null
} = {}) {
  const _0x3c22f6 = String(_0x4114f5 || "").trim();
  if (!_0x3c22f6) {
    return Promise.resolve(false);
  }
  return new Promise(_0x5dfc93 => {
    let _0x995784 = false;
    let _0x2b3717 = null;
    let _0x4c82ca = null;
    const set = new Set();
    const _0x341c07 = [];
    const _0x23076b = _0x2a2b2d => {
      if (_0x995784) {
        return;
      }
      _0x995784 = true;
      if (_0x2b3717 !== null) {
        clearTimeout(_0x2b3717);
      }
      if (_0x4c82ca !== null) {
        clearTimeout(_0x4c82ca);
      }
      for (const _0x5d2841 of _0x341c07.splice(0)) {
        _0x5d2841();
      }
      _0x5dfc93(_0x2a2b2d);
    };
    const _0x2938fa = element_90e080 => {
      if (!element_90e080?.addEventListener || set.has(element_90e080)) {
        return;
      }
      set.add(element_90e080);
      const imageElementAttributeSrc = String(element_90e080.currentSrc || "").trim() || getImageElementAttributeSrc(element_90e080) || getImageElementSrc(element_90e080);
      if (element_90e080.complete && imageElementAttributeSrc !== previousSrc && imageSrcMatchesExpected(imageElementAttributeSrc, expectedUrls)) {
        _0x23076b(true);
        return;
      }
      const _0x3bdb64 = () => {
        const imageElementSrc = String(element_90e080.currentSrc || "").trim() || getImageElementSrc(element_90e080);
        if (imageElementSrc !== previousSrc && imageSrcMatchesExpected(imageElementSrc, expectedUrls)) {
          _0x23076b(true);
        }
      };
      const _0x531899 = () => {
        const imageElementAttributeSrc2 = getImageElementAttributeSrc(element_90e080) || getImageElementSrc(element_90e080);
        if (imageElementAttributeSrc2 !== previousSrc && imageSrcMatchesExpected(imageElementAttributeSrc2, expectedUrls)) {
          _0x23076b(true);
        }
      };
      element_90e080.addEventListener("load", _0x3bdb64, {
        once: true
      });
      element_90e080.addEventListener("error", _0x531899, {
        once: true
      });
      _0x341c07.push(() => {
        element_90e080.removeEventListener?.("load", _0x3bdb64);
        element_90e080.removeEventListener?.("error", _0x531899);
      });
    };
    const _0x31f620 = () => {
      if (typeof onPoll === "function") {
        onPoll();
      }
      const mountedPreviewElement = getMountedPreviewElement(_0x3c22f6);
      const previewImageElements = getPreviewImageElements(mountedPreviewElement);
      for (const _0x1b0ee5 of previewImageElements) {
        const imageElementAttributeSrc = getImageElementAttributeSrc(_0x1b0ee5) || getImageElementSrc(_0x1b0ee5);
        if (!imageElementAttributeSrc || imageElementAttributeSrc === previousSrc) {
          continue;
        }
        if (!imageSrcMatchesExpected(imageElementAttributeSrc, expectedUrls)) {
          continue;
        }
        _0x2938fa(_0x1b0ee5);
        return false;
      }
      return false;
    };
    const _0x342007 = () => {
      if (_0x995784 || _0x31f620()) {
        return;
      }
      _0x2b3717 = setTimeout(_0x342007, 80);
    };
    _0x4c82ca = setTimeout(() => _0x23076b(false), Math.max(0, Number(timeoutMs) || 0));
    _0x342007();
  });
}
function applyOptimisticImageUploadPreview({
  nodeId: _0x1b436d,
  file: _0x5d99f3
} = {}) {
  if (!String(_0x5d99f3?.type || "").startsWith("image/")) {
    return null;
  }
  const mountedPreviewElement = getMountedPreviewElement(_0x1b436d);
  const ownerDocument = mountedPreviewElement?.ownerDocument || globalThis.document;
  if (!mountedPreviewElement?.appendChild || !ownerDocument?.createElement) {
    return null;
  }
  const _0x33c9c6 = safelyCreateObjectUrl(_0x5d99f3);
  if (!_0x33c9c6) {
    return null;
  }
  clearExistingOptimisticImagePreview(mountedPreviewElement);
  const mountedPreviewImageSrc = getMountedPreviewImageSrc(mountedPreviewElement);
  const element = ownerDocument.createElement("img");
  element.className = "preview-upload-optimistic-media";
  element.draggable = false;
  element.alt = "";
  element.dataset.previewUploadOptimistic = "true";
  element.src = _0x33c9c6;
  let _0x15b898 = false;
  let _0xd56d93 = null;
  let _0x2e8b3a = null;
  const _0x325c9d = (element_390d4c = getMountedPreviewElement(_0x1b436d)) => {
    if (_0x15b898 || !element_390d4c?.appendChild) {
      return false;
    }
    if (_0x2e8b3a && _0x2e8b3a !== element_390d4c && _0x2e8b3a._previewUploadOptimisticCleanup === _0x8bfa5f) {
      delete _0x2e8b3a._previewUploadOptimisticCleanup;
    }
    if (element.parentNode !== element_390d4c) {
      element_390d4c.appendChild(element);
    }
    element_390d4c._previewUploadOptimisticCleanup = _0x8bfa5f;
    _0x2e8b3a = element_390d4c;
    return true;
  };
  const _0x3f2619 = () => {
    if (_0x15b898) {
      return;
    }
    _0x15b898 = true;
    _0xd56d93 = null;
    element.remove?.();
    safelyRevokeObjectUrl(_0x33c9c6);
    if (_0x2e8b3a?._previewUploadOptimisticCleanup === _0x8bfa5f) {
      delete _0x2e8b3a._previewUploadOptimisticCleanup;
    }
  };
  function _0x8bfa5f({
    delayMs = 0,
    force = false
  } = {}) {
    if (_0x15b898) {
      return;
    }
    if (_0xd56d93 !== null) {
      clearTimeout(_0xd56d93);
      _0xd56d93 = null;
    }
    const _0x41d203 = () => {
      _0x3f2619();
    };
    const _0x16ec5f = Math.max(0, Number(delayMs) || 0);
    if (!force && _0x16ec5f > 0 && typeof setTimeout === "function") {
      _0xd56d93 = setTimeout(_0x41d203, _0x16ec5f);
    } else {
      _0x41d203();
    }
  }
  _0x325c9d(mountedPreviewElement);
  return {
    cleanup: _0x8bfa5f,
    ensureMounted: _0x325c9d,
    objectUrl: _0x33c9c6,
    previousMediaSrc: mountedPreviewImageSrc
  };
}
function flushUploadedPreviewNode(_0x5e4f3e) {
  const _0x167f66 = String(_0x5e4f3e || "").trim();
  if (!_0x167f66) {
    return false;
  }
  try {
    return globalThis.window?.v2Renderer?.flushNode?.(_0x167f66) === true;
  } catch {
    return false;
  }
}
export function resolvePreviewUploadTarget(_0x44cdf6 = {}) {
  const _0x4f78f7 = Array.isArray(_0x44cdf6.selectedNodeIds) ? _0x44cdf6.selectedNodeIds.filter(Boolean) : [];
  if (_0x4f78f7.length !== 1) {
    return {
      ok: false,
      message: previewUploadText("selectSingleNode")
    };
  }
  const _0x51391b = _0x4f78f7[0];
  const _0x203a1a = _0x44cdf6.nodes?.[_0x51391b];
  if (!_0x203a1a) {
    return {
      ok: false,
      message: previewUploadText("selectedNodeMissing")
    };
  }
  const _0x112ccc = String(_0x203a1a.type || "").trim();
  for (const [_0x19c042, _0x4af583] of Object.entries(PREVIEW_UPLOAD_TYPES)) {
    if (!_0x4af583.nodeTypes.has(_0x112ccc)) {
      continue;
    }
    return {
      ok: true,
      kind: _0x19c042,
      nodeId: _0x51391b,
      node: _0x203a1a,
      accept: _0x4af583.accept,
      mimePrefix: _0x4af583.mimePrefix,
      label: getPreviewUploadTypeLabel(_0x4af583),
      successMessage: getPreviewUploadSuccessMessage(_0x4af583),
      applyResult: _0x4af583.applyResult
    };
  }
  return {
    ok: false,
    message: previewUploadText("unsupportedNode")
  };
}
export async function handlePreviewUploadFile({
  file: _0x5923f2,
  button = null,
  storeApi = AppStoreDefault,
  uploadFileImpl = uploadFile,
  showToast = null,
  getProjectId = () => globalThis.window?.currentProjectId || "default_v2_project",
  applyResults = {},
  optimisticPreviewFinalizeDelayMs = DEFAULT_OPTIMISTIC_PREVIEW_FINALIZE_DELAY_MS
} = {}) {
  const toast = getToast(showToast);
  const previewUploadTarget = resolvePreviewUploadTarget(getState(storeApi));
  if (!previewUploadTarget.ok) {
    toast?.(previewUploadTarget.message, "warn");
    return false;
  }
  if (!_0x5923f2) {
    return false;
  }
  if (!String(_0x5923f2.type || "").startsWith(previewUploadTarget.mimePrefix)) {
    toast?.(previewUploadText("invalidFileType", {
      label: previewUploadTarget.label
    }), "error");
    return false;
  }
  setButtonBusy(button, true);
  const _0x11593d = previewUploadTarget.kind === "image" ? applyOptimisticImageUploadPreview({
    nodeId: previewUploadTarget.nodeId,
    file: _0x5923f2
  }) : null;
  const _0x110af9 = shouldReadPreviewUploadNaturalSize(previewUploadTarget) ? readFileNaturalSize(_0x5923f2, "source-image").catch(() => null) : Promise.resolve(null);
  try {
    const _0xb3e285 = await uploadFileImpl(_0x5923f2, getProjectId());
    const _0x764371 = await _0x110af9;
    const applyResult = applyResults[previewUploadTarget.kind] || previewUploadTarget.applyResult;
    applyResult({
      nodeId: previewUploadTarget.nodeId,
      uploadRes: _0xb3e285,
      fileName: _0x5923f2.name,
      mediaNaturalSize: _0x764371
    });
    flushUploadedPreviewNode(previewUploadTarget.nodeId);
    if (_0x11593d) {
      _0x11593d.ensureMounted?.();
      waitForUploadedPreviewImageCommit({
        nodeId: previewUploadTarget.nodeId,
        previousSrc: _0x11593d.previousMediaSrc,
        expectedUrls: resolveUploadedPreviewImageExpectedUrls(_0xb3e285),
        onPoll: () => _0x11593d.ensureMounted?.()
      }).catch(() => false).then(() => {
        _0x11593d.cleanup({
          delayMs: optimisticPreviewFinalizeDelayMs
        });
      });
    }
    toast?.(previewUploadTarget.successMessage, "success");
    return true;
  } catch (error_2e430b) {
    _0x11593d?.cleanup({
      delayMs: 0
    });
    toast?.(error_2e430b?.message || previewUploadText("uploadFailed"), "error");
    return false;
  } finally {
    setButtonBusy(button, false);
  }
}
export function bindPreviewUploadEntry({
  button: element_65cd2e,
  input: element_20096d,
  storeApi = AppStoreDefault,
  uploadFileImpl = uploadFile,
  showToast = null,
  getProjectId: _0xb072f3,
  applyResults: _0x3e2492
} = {}) {
  if (!element_65cd2e || !element_20096d) {
    return null;
  }
  const toast = getToast(showToast);
  const _0x2d07d4 = () => {
    const previewUploadTarget = resolvePreviewUploadTarget(getState(storeApi));
    if (!previewUploadTarget.ok) {
      toast?.(previewUploadTarget.message, "warn");
      return;
    }
    element_20096d.accept = previewUploadTarget.accept;
    element_20096d.value = "";
    element_20096d.click?.();
  };
  const _0x156980 = async () => {
    const _0x1d411c = element_20096d.files?.[0];
    if (!_0x1d411c) {
      return;
    }
    try {
      await handlePreviewUploadFile({
        file: _0x1d411c,
        button: element_65cd2e,
        storeApi: storeApi,
        uploadFileImpl: uploadFileImpl,
        showToast: showToast,
        getProjectId: _0xb072f3,
        applyResults: _0x3e2492
      });
    } finally {
      element_20096d.value = "";
    }
  };
  element_65cd2e.addEventListener("click", _0x2d07d4);
  element_20096d.addEventListener("change", _0x156980);
  return () => {
    element_65cd2e.removeEventListener?.("click", _0x2d07d4);
    element_20096d.removeEventListener?.("change", _0x156980);
  };
}
export function bindPreviewUploadToolbarAction({
  button: element_4c15cf,
  input = null,
  storeApi = AppStoreDefault,
  uploadFileImpl = uploadFile,
  showToast = null,
  getProjectId: _0x228652,
  applyResults: _0x29836f
} = {}) {
  if (!element_4c15cf) {
    return () => {};
  }
  const toolbarUploadInput = input || createToolbarUploadInput(element_4c15cf);
  if (!toolbarUploadInput) {
    return () => {};
  }
  const toast = getToast(showToast);
  const _0x28c6a2 = _0x30dc62 => {
    _0x30dc62?.preventDefault?.();
    _0x30dc62?.stopPropagation?.();
    const previewUploadTarget = resolvePreviewUploadTarget(getState(storeApi));
    if (!previewUploadTarget.ok) {
      toast?.(previewUploadTarget.message, "warn");
      return;
    }
    toolbarUploadInput.accept = previewUploadTarget.accept;
    toolbarUploadInput.value = "";
    toolbarUploadInput.click?.();
  };
  const _0x2184d5 = async () => {
    const _0x58682f = toolbarUploadInput.files?.[0];
    if (!_0x58682f) {
      return;
    }
    setToolbarUploadButtonBusy(element_4c15cf, true);
    try {
      await handlePreviewUploadFile({
        file: _0x58682f,
        button: null,
        storeApi: storeApi,
        uploadFileImpl: uploadFileImpl,
        showToast: showToast,
        getProjectId: _0x228652,
        applyResults: _0x29836f
      });
    } finally {
      setToolbarUploadButtonBusy(element_4c15cf, false);
      toolbarUploadInput.value = "";
    }
  };
  element_4c15cf.addEventListener("click", _0x28c6a2);
  toolbarUploadInput.addEventListener("change", _0x2184d5);
  return () => {
    element_4c15cf.removeEventListener?.("click", _0x28c6a2);
    toolbarUploadInput.removeEventListener?.("change", _0x2184d5);
  };
}
