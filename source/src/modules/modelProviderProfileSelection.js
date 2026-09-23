import { getModelManifest } from "../manifests/index.js";
import { getProviderConfig } from "../../api/configApi.js";
import { normalizeRunningHubModelApiProfileId, RUNNINGHUB_SITE_PROFILE_IDS } from "./runningHubProviderProfiles.js";
export const MODEL_PROVIDER_PROFILE_MEMORY_KEY = "providerProfileIdByModel";
function isPlainObject(_0x12f293) {
  return !!_0x12f293 && typeof _0x12f293 === "object" && !Array.isArray(_0x12f293);
}
function resolveManifest(_0x3e52b9) {
  if (isPlainObject(_0x3e52b9)) {
    return _0x3e52b9;
  }
  const _0x16f349 = String(_0x3e52b9 || "").trim();
  if (_0x16f349) {
    return getModelManifest(_0x16f349);
  } else {
    return null;
  }
}
export function getModelProviderProfileMemoryKey(_0x4cf3f7) {
  const manifest = resolveManifest(_0x4cf3f7);
  return String(manifest?.modelId || _0x4cf3f7 || "").trim();
}
export function getModelProviderProfileIds(_0x5c72d0) {
  const manifest = resolveManifest(_0x5c72d0);
  const _0x3c7c14 = Array.isArray(manifest?.extensions?.providerProfiles) ? manifest.extensions.providerProfiles : [];
  const _0x589a2d = _0x3c7c14.length > 0 ? _0x3c7c14 : manifest?.provider === "runninghubwf" && manifest?.adapterType === "workflow" ? RUNNINGHUB_SITE_PROFILE_IDS : [];
  return [...new Set(_0x589a2d.map(_0x346ae2 => String(_0x346ae2 || "").trim()).filter(Boolean))];
}
export function normalizeModelProviderProfileId(_0x34f0a3, _0x4145c1) {
  const manifest = resolveManifest(_0x34f0a3);
  const modelProviderProfileIds = getModelProviderProfileIds(_0x34f0a3);
  if (!modelProviderProfileIds.length) {
    return "";
  }
  const _0x20c09d = String(_0x4145c1 || "").trim();
  if (modelProviderProfileIds.includes(_0x20c09d)) {
    return _0x20c09d;
  }
  if (manifest?.provider === "runninghubwf" && manifest?.adapterType === "workflow") {
    const _0x333baf = String(getProviderConfig("runninghubwf")?.providerProfileId || "").trim();
    if (modelProviderProfileIds.includes(_0x333baf)) {
      return _0x333baf;
    }
  }
  return modelProviderProfileIds[0];
}
export function resolveModelGenerationProviderProfileId(_0x4ee700, _0x50100e, _0x1c94a1) {
  const manifest = resolveManifest(_0x4ee700);
  const _0x3944a4 = isPlainObject(_0x4ee700) ? "" : String(_0x4ee700 || "").trim();
  const _0x3ce936 = Boolean(manifest?.provider && (isPlainObject(_0x4ee700) || String(manifest.modelId || "").trim() === _0x3944a4));
  const _0x31286d = String(_0x3ce936 ? manifest.provider : _0x50100e || "").trim().toLowerCase();
  const _0x5a7f09 = _0x31286d === "runninghub" ? "" : normalizeModelProviderProfileId(manifest || _0x4ee700, _0x1c94a1);
  if (_0x5a7f09) {
    return _0x5a7f09;
  }
  const _0x3fb3ac = String(_0x1c94a1 || "").trim();
  if (_0x31286d === "runninghub" || _0x31286d === "runninghubwf" && _0x3fb3ac) {
    return normalizeRunningHubModelApiProfileId(_0x3fb3ac);
  } else {
    return "";
  }
}
export function resolveReadyModelProviderProfileId(_0x7aed48, _0x30eb2c, _0xa6f4ff) {
  const modelProviderProfileIds = getModelProviderProfileIds(_0x7aed48);
  const modelProviderProfileId = normalizeModelProviderProfileId(_0x7aed48, _0x30eb2c);
  if (!modelProviderProfileId || typeof _0xa6f4ff !== "function") {
    return modelProviderProfileId;
  }
  const _0x13ae35 = _0xa6f4ff(modelProviderProfileId);
  if (_0x13ae35 !== false) {
    return modelProviderProfileId;
  }
  return modelProviderProfileIds.find(_0x5b0e6a => _0xa6f4ff(_0x5b0e6a) === true) || modelProviderProfileId;
}
export function sanitizeModelProviderProfileMemory(_0x20c4e2) {
  if (!isPlainObject(_0x20c4e2)) {
    return {};
  }
  const _0x3de7d0 = {};
  Object.entries(_0x20c4e2).forEach(([_0x5d4fba, _0x292a7d]) => {
    const modelProviderProfileMemoryKey = getModelProviderProfileMemoryKey(_0x5d4fba);
    const modelProviderProfileId = normalizeModelProviderProfileId(modelProviderProfileMemoryKey, _0x292a7d);
    if (modelProviderProfileMemoryKey && modelProviderProfileId) {
      _0x3de7d0[modelProviderProfileMemoryKey] = modelProviderProfileId;
    }
  });
  return _0x3de7d0;
}
export function resolveModelProviderProfileId(_0x5c115a = {}, _0x2ef590 = _0x5c115a?.model) {
  const modelProviderProfileMemoryKey = getModelProviderProfileMemoryKey(_0x2ef590);
  if (!modelProviderProfileMemoryKey) {
    return "";
  }
  const _0x21c644 = sanitizeModelProviderProfileMemory(_0x5c115a?.[MODEL_PROVIDER_PROFILE_MEMORY_KEY]);
  const _0x3ce2f1 = String(_0x5c115a?.model || "").trim() === String(_0x2ef590 || "").trim() ? _0x5c115a?.providerProfileId || _0x21c644[modelProviderProfileMemoryKey] : _0x21c644[modelProviderProfileMemoryKey];
  return normalizeModelProviderProfileId(modelProviderProfileMemoryKey, _0x3ce2f1);
}
export function buildModelProviderProfileSelectionPatch(_0x1326f4 = {}, _0x14ce04 = _0x1326f4?.model, _0x1a903e) {
  const _0x3c2a39 = sanitizeModelProviderProfileMemory(_0x1326f4?.[MODEL_PROVIDER_PROFILE_MEMORY_KEY]);
  const modelProviderProfileMemoryKey = getModelProviderProfileMemoryKey(_0x1326f4?.model);
  if (modelProviderProfileMemoryKey && getModelProviderProfileIds(modelProviderProfileMemoryKey).length) {
    _0x3c2a39[modelProviderProfileMemoryKey] = normalizeModelProviderProfileId(modelProviderProfileMemoryKey, _0x1326f4?.providerProfileId || _0x3c2a39[modelProviderProfileMemoryKey]);
  }
  const modelProviderProfileMemoryKey2 = getModelProviderProfileMemoryKey(_0x14ce04);
  const modelProviderProfileIds = getModelProviderProfileIds(modelProviderProfileMemoryKey2);
  if (!modelProviderProfileMemoryKey2 || !modelProviderProfileIds.length) {
    return {
      providerProfileId: "",
      rhProviderProfileId: "",
      [MODEL_PROVIDER_PROFILE_MEMORY_KEY]: _0x3c2a39
    };
  }
  const _0x5eb757 = _0x1a903e !== undefined && _0x1a903e !== null && String(_0x1a903e).trim() !== "";
  const modelProviderProfileId = normalizeModelProviderProfileId(modelProviderProfileMemoryKey2, _0x5eb757 ? _0x1a903e : _0x3c2a39[modelProviderProfileMemoryKey2] || (modelProviderProfileMemoryKey === modelProviderProfileMemoryKey2 ? _0x1326f4?.providerProfileId : ""));
  _0x3c2a39[modelProviderProfileMemoryKey2] = modelProviderProfileId;
  return {
    providerProfileId: modelProviderProfileId,
    rhProviderProfileId: "",
    [MODEL_PROVIDER_PROFILE_MEMORY_KEY]: _0x3c2a39
  };
}
export function getNextModelProviderProfileId(_0x27e793 = {}) {
  const modelProviderProfileIds = getModelProviderProfileIds(_0x27e793?.model);
  if (modelProviderProfileIds.length < 2) {
    return modelProviderProfileIds[0] || "";
  }
  const modelProviderProfileId = resolveModelProviderProfileId(_0x27e793);
  const _0xffa5dc = modelProviderProfileIds.indexOf(modelProviderProfileId);
  return modelProviderProfileIds[(_0xffa5dc + 1 + modelProviderProfileIds.length) % modelProviderProfileIds.length];
}
