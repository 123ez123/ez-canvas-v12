export const APIMART_PRIVATE_AVATAR_ASSET_KEY = "apimartSeedance2PrivateAvatar";
export const APIMART_PRIVATE_AVATAR_CAPABILITY = "seedance2PrivateAvatar";
const PASSED_STATUSES = new Set(["passed", "active", "completed", "success"]);
export function normalizeApimartPrivateAvatarAsset(response_2ce7e3 = {}) {
  if (!response_2ce7e3 || typeof response_2ce7e3 !== "object" || Array.isArray(response_2ce7e3)) {
    return null;
  }
  const _0x466d17 = String(response_2ce7e3.status || "").trim().toLowerCase();
  const _0x233da9 = String(response_2ce7e3.assetUrl || response_2ce7e3.asset_url || response_2ce7e3.url || "").trim();
  return {
    provider: "apimart",
    capability: APIMART_PRIVATE_AVATAR_CAPABILITY,
    status: _0x466d17,
    assetUrl: _0x233da9,
    sourceUrl: String(response_2ce7e3.sourceUrl || response_2ce7e3.source_url || "").trim(),
    uploadedSourceUrl: String(response_2ce7e3.uploadedSourceUrl || response_2ce7e3.uploaded_source_url || "").trim(),
    sourceKind: String(response_2ce7e3.sourceKind || response_2ce7e3.kind || response_2ce7e3.assetType || "").trim(),
    assetType: String(response_2ce7e3.assetType || response_2ce7e3.asset_type || "").trim(),
    taskId: String(response_2ce7e3.taskId || response_2ce7e3.task_id || "").trim(),
    checkedAt: String(response_2ce7e3.checkedAt || response_2ce7e3.checked_at || "").trim(),
    error: String(response_2ce7e3.error || response_2ce7e3.message || "").trim()
  };
}
export function readApimartPrivateAvatarAsset(_0x3bf51e = {}) {
  const providerAssetRefs = _0x3bf51e?.providerAssetRefs;
  return normalizeApimartPrivateAvatarAsset(providerAssetRefs?.[APIMART_PRIVATE_AVATAR_ASSET_KEY] || _0x3bf51e?.apimartPrivateAvatarAsset);
}
export function isApimartPrivateAvatarAssetPassed(_0x5bc4b8) {
  const apimartPrivateAvatarAsset = normalizeApimartPrivateAvatarAsset(_0x5bc4b8);
  return Boolean(apimartPrivateAvatarAsset?.assetUrl && (!apimartPrivateAvatarAsset.status || PASSED_STATUSES.has(apimartPrivateAvatarAsset.status)));
}
export function buildApimartPrivateAvatarPatch(_0x96c0ae = {}, _0x27ae0c = {}) {
  const apimartPrivateAvatarAsset = normalizeApimartPrivateAvatarAsset(_0x27ae0c) || {};
  return {
    providerAssetRefs: {
      ...(_0x96c0ae?.providerAssetRefs || {}),
      [APIMART_PRIVATE_AVATAR_ASSET_KEY]: apimartPrivateAvatarAsset
    }
  };
}
export function collectApimartPrivateAvatarProviderAssetRefs(_0x2f9f30 = {}, {
  kind = "",
  sourceUrl = "",
  refSlot = "",
  edgeId = ""
} = {}) {
  const apimartPrivateAvatarAsset = readApimartPrivateAvatarAsset(_0x2f9f30);
  if (!isApimartPrivateAvatarAssetPassed(apimartPrivateAvatarAsset)) {
    return [];
  }
  return [{
    provider: "apimart",
    capability: APIMART_PRIVATE_AVATAR_CAPABILITY,
    status: apimartPrivateAvatarAsset.status || "passed",
    assetUrl: apimartPrivateAvatarAsset.assetUrl,
    sourceUrl: String(sourceUrl || apimartPrivateAvatarAsset.sourceUrl || "").trim(),
    uploadedSourceUrl: String(apimartPrivateAvatarAsset.uploadedSourceUrl || "").trim(),
    sourceKind: String(kind || apimartPrivateAvatarAsset.sourceKind || "").trim(),
    assetType: String(apimartPrivateAvatarAsset.assetType || "").trim(),
    refSlot: String(refSlot || "").trim(),
    edgeId: String(edgeId || "").trim(),
    nodeId: String(_0x2f9f30?.id || "").trim()
  }];
}
export function appendApimartPrivateAvatarProviderAssetRefs(_0x191097, _0x9b3405, _0x70d737 = {}) {
  if (!Array.isArray(_0x191097)) {
    return _0x191097;
  }
  const apimartPrivateAvatarProviderAssetRefs = collectApimartPrivateAvatarProviderAssetRefs(_0x9b3405, _0x70d737);
  for (const _0x2cba61 of apimartPrivateAvatarProviderAssetRefs) {
    const _0x5ea5cf = [_0x2cba61.provider, _0x2cba61.capability, _0x2cba61.assetUrl, _0x2cba61.sourceUrl, _0x2cba61.sourceKind, _0x2cba61.refSlot, _0x2cba61.nodeId].join("|");
    const _0x27e67d = _0x191097.some(_0x2ceaaa => [_0x2ceaaa.provider, _0x2ceaaa.capability, _0x2ceaaa.assetUrl, _0x2ceaaa.sourceUrl, _0x2ceaaa.sourceKind, _0x2ceaaa.refSlot, _0x2ceaaa.nodeId].join("|") === _0x5ea5cf);
    if (!_0x27e67d) {
      _0x191097.push(_0x2cba61);
    }
  }
  return _0x191097;
}
