export const OBJECT_STORAGE_KEY_PREFIX = "SHUO-Canvas";
export const OBJECT_STORAGE_PROVIDER_IDS = Object.freeze(["cloudflare-r2", "tencent-cos", "aliyun-oss", "s3-compatible"]);
export const DEFAULT_OBJECT_STORAGE_PROVIDER_ID = "cloudflare-r2";
export const PASSED_OBJECT_STORAGE_CONNECTION_STATUS = "passed";
const OBJECT_STORAGE_PROVIDER_ID_SET = new Set(OBJECT_STORAGE_PROVIDER_IDS);
const PROFILE_FIELDS = Object.freeze(["endpoint", "region", "bucket", "accessKeyId", "secretAccessKey", "sessionToken", "publicBaseUrl", "addressingStyle"]);
const LEGACY_PROFILE_HINT_FIELDS = Object.freeze(["endpoint", "region", "bucket", "publicBaseUrl", "addressingStyle"]);
function isPlainObject(_0x2db27c) {
  return !!_0x2db27c && typeof _0x2db27c === "object" && !Array.isArray(_0x2db27c);
}
function normalizeUrl(_0x232ecc) {
  return String(_0x232ecc || "").trim().replace(/\/+$/, "");
}
function normalizeConnectionVerification(response_51b246) {
  if (!isPlainObject(response_51b246) || response_51b246.status !== PASSED_OBJECT_STORAGE_CONNECTION_STATUS) {
    return null;
  }
  const _0x18a35f = Number(response_51b246.verifiedAt);
  return {
    status: PASSED_OBJECT_STORAGE_CONNECTION_STATUS,
    ...(Number.isFinite(_0x18a35f) && _0x18a35f > 0 ? {
      verifiedAt: _0x18a35f
    } : {})
  };
}
function getNormalizedProfileIdentity(_0x17edba = {}) {
  return JSON.stringify(PROFILE_FIELDS.map(_0x1d0e55 => String(_0x17edba[_0x1d0e55] || "").trim()));
}
function hasLegacyProfile(_0x23a34f) {
  if (!isPlainObject(_0x23a34f)) {
    return false;
  }
  return LEGACY_PROFILE_HINT_FIELDS.some(_0x241099 => Object.prototype.hasOwnProperty.call(_0x23a34f, _0x241099));
}
export function detectObjectStorageProviderId(_0x280f37 = {}) {
  const _0xaa7cfd = isPlainObject(_0x280f37) ? _0x280f37 : {};
  const _0x1518c8 = String(_0xaa7cfd.providerId || "").trim();
  if (OBJECT_STORAGE_PROVIDER_ID_SET.has(_0x1518c8)) {
    return _0x1518c8;
  }
  const _0x421b75 = String(_0xaa7cfd.endpoint || "").trim().toLowerCase();
  if (_0x421b75.includes(".r2.cloudflarestorage.com")) {
    return "cloudflare-r2";
  }
  if (_0x421b75.includes(".myqcloud.com") || _0x421b75.includes(".tencentcos.cn")) {
    return "tencent-cos";
  }
  if (_0x421b75.includes(".aliyuncs.com")) {
    return "aliyun-oss";
  }
  if (_0x421b75) {
    return "s3-compatible";
  } else {
    return DEFAULT_OBJECT_STORAGE_PROVIDER_ID;
  }
}
export function normalizeObjectStorageProviderId(_0x160055, _0x15f081 = {}) {
  const _0x2f7731 = String(_0x160055 || "").trim();
  if (OBJECT_STORAGE_PROVIDER_ID_SET.has(_0x2f7731)) {
    return _0x2f7731;
  } else {
    return detectObjectStorageProviderId(_0x15f081);
  }
}
export function normalizeObjectStorageProfile(_0x4c0335 = {}, _0x5de4f8) {
  const _0x3f7007 = isPlainObject(_0x4c0335) ? _0x4c0335 : {};
  const objectStorageProviderId = normalizeObjectStorageProviderId(_0x5de4f8, _0x3f7007);
  const _0x16e55d = objectStorageProviderId === "tencent-cos" || objectStorageProviderId === "aliyun-oss" ? "virtual-hosted" : objectStorageProviderId === "cloudflare-r2" ? "path" : String(_0x3f7007.addressingStyle || "").trim() === "virtual-hosted" ? "virtual-hosted" : "path";
  const _0x3bbec8 = {
    endpoint: normalizeUrl(_0x3f7007.endpoint),
    region: String(_0x3f7007.region || (objectStorageProviderId === "cloudflare-r2" ? "auto" : "")).trim(),
    bucket: String(_0x3f7007.bucket || "").trim(),
    accessKeyId: String(_0x3f7007.accessKeyId || "").trim(),
    secretAccessKey: String(_0x3f7007.secretAccessKey || "").trim(),
    sessionToken: String(_0x3f7007.sessionToken || "").trim(),
    publicBaseUrl: normalizeUrl(_0x3f7007.publicBaseUrl),
    addressingStyle: _0x16e55d
  };
  const connectionVerification = normalizeConnectionVerification(_0x3f7007.connectionVerification);
  if (connectionVerification) {
    _0x3bbec8.connectionVerification = connectionVerification;
  }
  return _0x3bbec8;
}
export function normalizeObjectStorageSettings(_0x33b260 = {}) {
  const _0x29a84d = isPlainObject(_0x33b260) ? _0x33b260 : {};
  const objectStorageProviderId = normalizeObjectStorageProviderId(_0x29a84d.providerId, _0x29a84d);
  const _0x539525 = {};
  const _0x46ace6 = isPlainObject(_0x29a84d.profiles) ? _0x29a84d.profiles : {};
  Object.entries(_0x46ace6).forEach(([_0x54ddd6, _0x25a041]) => {
    if (!OBJECT_STORAGE_PROVIDER_ID_SET.has(_0x54ddd6) || !isPlainObject(_0x25a041)) {
      return;
    }
    _0x539525[_0x54ddd6] = normalizeObjectStorageProfile(_0x25a041, _0x54ddd6);
  });
  if (hasLegacyProfile(_0x29a84d)) {
    const _0x1055d4 = detectObjectStorageProviderId(_0x29a84d);
    if (!_0x539525[_0x1055d4]) {
      _0x539525[_0x1055d4] = normalizeObjectStorageProfile(_0x29a84d, _0x1055d4);
    }
  }
  if (!_0x539525[objectStorageProviderId]) {
    _0x539525[objectStorageProviderId] = normalizeObjectStorageProfile({}, objectStorageProviderId);
  }
  const _0x31a0d3 = _0x539525[objectStorageProviderId]?.connectionVerification?.status === PASSED_OBJECT_STORAGE_CONNECTION_STATUS;
  return {
    enabled: _0x29a84d.enabled === true && _0x31a0d3,
    providerId: objectStorageProviderId,
    profiles: _0x539525
  };
}
export function getObjectStorageProviderProfile(_0x293753 = {}, _0x1ca5dd) {
  const objectStorageSettings = normalizeObjectStorageSettings(_0x293753);
  const objectStorageProviderId = normalizeObjectStorageProviderId(_0x1ca5dd || objectStorageSettings.providerId);
  return normalizeObjectStorageProfile(objectStorageSettings.profiles[objectStorageProviderId], objectStorageProviderId);
}
export function updateObjectStorageProviderProfile(_0x4bac1d = {}, _0x51fe94, _0x4c104d = {}) {
  const objectStorageSettings = normalizeObjectStorageSettings(_0x4bac1d);
  const objectStorageProviderId = normalizeObjectStorageProviderId(_0x51fe94 || objectStorageSettings.providerId);
  const _0x32e528 = isPlainObject(_0x4c104d) ? _0x4c104d : {};
  const objectStorageProfile = normalizeObjectStorageProfile(objectStorageSettings.profiles[objectStorageProviderId], objectStorageProviderId);
  const objectStorageProfile2 = normalizeObjectStorageProfile({
    ...objectStorageProfile,
    ..._0x32e528
  }, objectStorageProviderId);
  if (!Object.prototype.hasOwnProperty.call(_0x32e528, "connectionVerification") && getNormalizedProfileIdentity(objectStorageProfile) !== getNormalizedProfileIdentity(objectStorageProfile2)) {
    delete objectStorageProfile2.connectionVerification;
  }
  return {
    ...objectStorageSettings,
    providerId: objectStorageProviderId,
    profiles: {
      ...objectStorageSettings.profiles,
      [objectStorageProviderId]: objectStorageProfile2
    }
  };
}
export function isObjectStorageProviderVerified(_0x341725 = {}, _0x323602) {
  return getObjectStorageProviderProfile(_0x341725, _0x323602)?.connectionVerification?.status === PASSED_OBJECT_STORAGE_CONNECTION_STATUS;
}
export function markObjectStorageProviderVerified(_0x1e1c51 = {}, _0x4491c9, {
  verifiedAt = Date.now()
} = {}) {
  const objectStorageSettings = normalizeObjectStorageSettings(_0x1e1c51);
  const objectStorageProviderId = normalizeObjectStorageProviderId(_0x4491c9 || objectStorageSettings.providerId);
  return updateObjectStorageProviderProfile(objectStorageSettings, objectStorageProviderId, {
    connectionVerification: {
      status: PASSED_OBJECT_STORAGE_CONNECTION_STATUS,
      verifiedAt: verifiedAt
    }
  });
}
export function resolveObjectStorageConfig(_0xe2c954 = {}) {
  const objectStorageSettings = normalizeObjectStorageSettings(_0xe2c954);
  const objectStorageProviderProfile = getObjectStorageProviderProfile(objectStorageSettings, objectStorageSettings.providerId);
  const _0xa22bdd = String(objectStorageProviderProfile.region || "").trim();
  let endpoint = objectStorageProviderProfile.endpoint;
  let _0xecba70 = _0xa22bdd;
  if (objectStorageSettings.providerId === "cloudflare-r2") {
    _0xecba70 = "auto";
  } else if (objectStorageSettings.providerId === "tencent-cos") {
    endpoint = _0xa22bdd ? "https://cos." + _0xa22bdd + ".myqcloud.com" : "";
    _0xecba70 = _0xa22bdd;
  } else if (objectStorageSettings.providerId === "aliyun-oss") {
    endpoint = _0xa22bdd ? "https://s3.oss-" + _0xa22bdd + ".aliyuncs.com" : "";
  }
  return {
    enabled: objectStorageSettings.enabled,
    provider: "s3",
    providerId: objectStorageSettings.providerId,
    endpoint: normalizeUrl(endpoint),
    region: String(_0xecba70 || "").trim(),
    location: objectStorageSettings.providerId === "cloudflare-r2" ? "" : _0xa22bdd,
    bucket: objectStorageProviderProfile.bucket,
    accessKeyId: objectStorageProviderProfile.accessKeyId,
    secretAccessKey: objectStorageProviderProfile.secretAccessKey,
    sessionToken: objectStorageProviderProfile.sessionToken,
    publicBaseUrl: objectStorageProviderProfile.publicBaseUrl,
    pathPrefix: OBJECT_STORAGE_KEY_PREFIX,
    addressingStyle: objectStorageProviderProfile.addressingStyle
  };
}
export function serializeObjectStorageSettings(_0x2801a3 = {}) {
  const objectStorageSettings = normalizeObjectStorageSettings(_0x2801a3);
  const _0x5a1647 = {};
  OBJECT_STORAGE_PROVIDER_IDS.forEach(_0x42e988 => {
    const _0x2be868 = objectStorageSettings.profiles[_0x42e988];
    if (!_0x2be868) {
      return;
    }
    const objectStorageProfile = normalizeObjectStorageProfile(_0x2be868, _0x42e988);
    const _0x486e12 = PROFILE_FIELDS.some(_0x5cd2fc => String(objectStorageProfile[_0x5cd2fc] || "").trim());
    if (_0x486e12) {
      _0x5a1647[_0x42e988] = objectStorageProfile;
    }
  });
  if (!_0x5a1647[objectStorageSettings.providerId]) {
    _0x5a1647[objectStorageSettings.providerId] = normalizeObjectStorageProfile({}, objectStorageSettings.providerId);
  }
  return {
    enabled: objectStorageSettings.enabled,
    providerId: objectStorageSettings.providerId,
    profiles: _0x5a1647
  };
}
