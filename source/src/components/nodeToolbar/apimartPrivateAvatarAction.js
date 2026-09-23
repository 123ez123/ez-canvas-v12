import { submitApimartSeedance2PrivateAvatar } from "../../../api/apimartPrivateAvatarApi.js";
import { APIMART_PRIVATE_AVATAR_ASSET_KEY, buildApimartPrivateAvatarPatch, readApimartPrivateAvatarAsset } from "../../modules/apimartPrivateAvatarAssets.js";
import { DEFAULT_APIMART_API_URL } from "../../modules/providers.js";
import { showProviderApiKeyMissingToast } from "../../modules/providerApiKeyMissingToast.js";
import { t } from "../../i18n/index.js";
const ACTION_CLASS = ".act-apimart-face-detect";
function faceDetectText(_0x48b7de, _0xb1fc1b = {}) {
  return t("nodeToolbar.faceDetect." + _0x48b7de, _0xb1fc1b);
}
function getNodeId(_0x2b7a30 = {}) {
  return String(_0x2b7a30.nodeId || _0x2b7a30.nodeData?.id || "").trim();
}
function getLatestNodeData(_0x1a6ee4 = {}) {
  const nodeId = getNodeId(_0x1a6ee4);
  const _0x352f10 = typeof _0x1a6ee4.getStateSnapshot === "function" ? _0x1a6ee4.getStateSnapshot() : {};
  return _0x352f10?.nodes?.[nodeId] || _0x1a6ee4.getNodeData?.() || _0x1a6ee4.nodeData || {};
}
function basenameFromUrl(_0x410196) {
  const _0x4bba8d = String(_0x410196 || "").split(/[?#]/, 1)[0];
  const _0x24a1cb = _0x4bba8d.split(/[\\/]/).filter(Boolean);
  return _0x24a1cb[_0x24a1cb.length - 1] || "";
}
function resolveLocalPathUrl(_0x1ea02a, _0x55bb9b) {
  const _0x5d2ca0 = String(_0x55bb9b || "").trim();
  if (!_0x5d2ca0) {
    return "";
  }
  if (/^(https?:|blob:|data:|asset:\/\/)/i.test(_0x5d2ca0)) {
    return _0x5d2ca0;
  }
  if (_0x5d2ca0.startsWith("/")) {
    return _0x5d2ca0;
  }
  return _0x1ea02a.localPathToUrl?.(_0x5d2ca0) || _0x5d2ca0;
}
function resolveImageSourceUrl(_0x2f425f, asset = {}) {
  const _0x2d1445 = [_0x2f425f.resolveCanvasImagePreviewUrl?.(asset), asset.originalLocalPath, asset.displayLocalPath, asset.localPath, asset.imageUrl, asset.sourceUrl, asset.src, asset.url];
  for (const _0x49e03d of _0x2d1445) {
    const localPathUrl = resolveLocalPathUrl(_0x2f425f, _0x49e03d);
    if (localPathUrl) {
      return localPathUrl;
    }
  }
  return "";
}
function resolveVideoSourceUrl(_0x53fced, asset = {}) {
  const _0x1da1e7 = _0x53fced._getCurrentVideoUrl?.();
  if (_0x1da1e7) {
    return _0x1da1e7;
  }
  const _0x1f0af5 = Array.isArray(asset.videos) ? asset.videos : [];
  const _0x1bd148 = Number.isFinite(Number(asset.mainVideoIndex)) ? Math.max(0, Math.trunc(Number(asset.mainVideoIndex))) : 0;
  const _0x3cc2c3 = _0x1f0af5[_0x1bd148] || _0x1f0af5[0] || {};
  const _0x1a8e9b = [_0x3cc2c3.originalLocalPath, _0x3cc2c3.displayLocalPath, _0x3cc2c3.localPath, _0x3cc2c3.videoUrl, asset.originalLocalPath, asset.displayLocalPath, asset.localPath, asset.videoLocalPath, asset.videoUrl, asset.sourceUrl, asset.src, asset.url];
  for (const _0x10ed91 of _0x1a8e9b) {
    const localPathUrl = resolveLocalPathUrl(_0x53fced, _0x10ed91);
    if (localPathUrl) {
      return localPathUrl;
    }
  }
  return "";
}
function resolveSource(_0x241df4, _0x50bb8d = {}) {
  const _0x354e40 = String(_0x241df4.mediaKind || "").toLowerCase();
  if (_0x354e40 === "video") {
    const videoSourceUrl = resolveVideoSourceUrl(_0x241df4, _0x50bb8d);
    return {
      url: videoSourceUrl,
      assetType: "Video",
      sourceKind: "video"
    };
  }
  const imageSourceUrl = resolveImageSourceUrl(_0x241df4, _0x50bb8d);
  return {
    url: imageSourceUrl,
    assetType: "Image",
    sourceKind: "image"
  };
}
function applyButtonState(element_4937c1, _0x1415f5) {
  const _0x414d75 = String(_0x1415f5?.status || "").trim().toLowerCase();
  const _0x5ef480 = _0x414d75 === "processing";
  const _0x5e03cc = element_4937c1.querySelector?.("svg");
  element_4937c1.classList.toggle("is-provider-asset-pass", _0x414d75 === "passed");
  element_4937c1.classList.toggle("is-provider-asset-fail", _0x414d75 === "failed");
  element_4937c1.classList.toggle("is-provider-asset-running", _0x5ef480);
  _0x5e03cc?.classList?.toggle?.("v2-spinning", _0x5ef480);
  element_4937c1.dataset.loading = _0x5ef480 ? "true" : "false";
  element_4937c1.disabled = _0x5ef480;
  element_4937c1.setAttribute("aria-busy", _0x5ef480 ? "true" : "false");
  if (_0x414d75 === "passed") {
    element_4937c1.dataset.tooltip = faceDetectText("passedTooltip");
  } else if (_0x414d75 === "failed") {
    element_4937c1.dataset.tooltip = _0x1415f5?.error ? faceDetectText("failedTooltipWithError", {
      error: _0x1415f5.error
    }) : faceDetectText("failedTooltip");
  } else if (_0x414d75 === "processing") {
    element_4937c1.dataset.tooltip = faceDetectText("processingTooltip");
  } else {
    element_4937c1.dataset.tooltip = faceDetectText("defaultTooltip");
  }
}
function persistAsset(_0xd2b5a8, _0x394129, _0x207322) {
  const nodeId = getNodeId(_0xd2b5a8);
  if (!nodeId) {
    return;
  }
  const apimartPrivateAvatarPatch = buildApimartPrivateAvatarPatch(_0x394129, _0x207322);
  _0xd2b5a8.store?.updateNodeData?.(nodeId, apimartPrivateAvatarPatch);
  if (_0x394129 && typeof _0x394129 === "object") {
    _0x394129.providerAssetRefs = apimartPrivateAvatarPatch.providerAssetRefs;
  }
}
export function bindApimartPrivateAvatarAction(_0x3b0601 = {}) {
  const element_3e7835 = _0x3b0601.toolbarEl?.querySelector?.(ACTION_CLASS);
  if (!element_3e7835) {
    return () => {};
  }
  const nodeId = getNodeId(_0x3b0601);
  if (!nodeId) {
    return () => {};
  }
  const _0x3dde68 = () => {
    applyButtonState(element_3e7835, readApimartPrivateAvatarAsset(getLatestNodeData(_0x3b0601)));
  };
  _0x3dde68();
  const _0x469668 = typeof _0x3b0601.store?.subscribeSelector === "function" ? _0x3b0601.store.subscribeSelector(_0x472251 => _0x472251.nodes?.[nodeId]?.providerAssetRefs?.[APIMART_PRIVATE_AVATAR_ASSET_KEY], () => _0x3dde68()) : null;
  element_3e7835._cleanupApimartPrivateAvatarState?.();
  element_3e7835._cleanupApimartPrivateAvatarState = () => _0x469668?.();
  element_3e7835.addEventListener("click", async event_2fdbc6 => {
    event_2fdbc6.preventDefault();
    event_2fdbc6.stopPropagation();
    if (element_3e7835.dataset.loading === "true") {
      return;
    }
    const latestNodeData = getLatestNodeData(_0x3b0601);
    const {
      url: url,
      assetType: assetType,
      sourceKind: sourceKind
    } = resolveSource(_0x3b0601, latestNodeData);
    if (!url) {
      persistAsset(_0x3b0601, latestNodeData, {
        provider: "apimart",
        capability: "seedance2PrivateAvatar",
        status: "failed",
        error: faceDetectText("missingUrlError")
      });
      window.showToast?.(faceDetectText("missingUrlToast"), "error");
      _0x3dde68();
      return;
    }
    persistAsset(_0x3b0601, latestNodeData, {
      provider: "apimart",
      capability: "seedance2PrivateAvatar",
      status: "processing",
      sourceUrl: url,
      sourceKind: sourceKind,
      assetType: assetType,
      checkedAt: new Date().toISOString()
    });
    _0x3dde68();
    const ensureConfig = _0x3b0601.ensureConfig;
    const getProviderConfig = _0x3b0601.getProviderConfig;
    try {
      await ensureConfig?.();
      const _0x49502e = getProviderConfig?.("apimart") || {};
      const _0x2832a1 = getProviderConfig?.("runninghub") || {};
      const _0x21a833 = String(_0x49502e.apiKey || "").trim();
      const _0x3cd294 = String(_0x49502e.apiUrl || DEFAULT_APIMART_API_URL).trim();
      const _0x38e306 = String(_0x2832a1.modelApiKey || _0x2832a1.apiKey || "").trim();
      const _0x9e9d02 = String(_0x2832a1.apiUrl || "").trim();
      if (!_0x21a833) {
        throw new Error(faceDetectText("apiKeyMissing"));
      }
      window.showToast?.(faceDetectText("running"), "info");
      const _0xb4b67a = await submitApimartSeedance2PrivateAvatar({
        apiKey: _0x21a833,
        apiUrl: _0x3cd294,
        runningHubApiKey: _0x38e306,
        runningHubApiUrl: _0x9e9d02,
        url: url,
        assetType: assetType,
        name: basenameFromUrl(url) || sourceKind + "-asset"
      });
      persistAsset(_0x3b0601, getLatestNodeData(_0x3b0601), {
        provider: "apimart",
        capability: "seedance2PrivateAvatar",
        status: "passed",
        assetUrl: _0xb4b67a.assetUrl,
        sourceUrl: url,
        uploadedSourceUrl: _0xb4b67a.sourceUrl || "",
        sourceKind: sourceKind,
        assetType: _0xb4b67a.assetType || assetType,
        taskId: _0xb4b67a.taskId || "",
        checkedAt: new Date().toISOString()
      });
      window.showToast?.(faceDetectText("passedToast"), "success");
    } catch (error_136242) {
      const message = error_136242?.message || faceDetectText("failedFallback");
      persistAsset(_0x3b0601, getLatestNodeData(_0x3b0601), {
        provider: "apimart",
        capability: "seedance2PrivateAvatar",
        status: "failed",
        sourceUrl: url,
        sourceKind: sourceKind,
        assetType: assetType,
        checkedAt: new Date().toISOString(),
        error: message
      });
      if (message === faceDetectText("apiKeyMissing")) {
        showProviderApiKeyMissingToast(message, {
          providerId: "apimart",
          type: "error"
        });
      } else {
        window.showToast?.(faceDetectText("failedToastWithError", {
          error: message
        }), "error");
      }
    } finally {
      _0x3dde68();
    }
  });
  return element_3e7835._cleanupApimartPrivateAvatarState;
}
