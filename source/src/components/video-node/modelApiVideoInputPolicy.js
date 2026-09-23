import { getActiveManifestInputPolicyVariant, getTargetInputPolicy } from "../../modules/modelInputPolicy.js";
function getInputArray(_0x2be4fc, _0x1b2c22) {
  if (Array.isArray(_0x2be4fc?.[_0x1b2c22])) {
    return _0x2be4fc[_0x1b2c22];
  } else {
    return [];
  }
}
function getKindMax(_0x45566f, _0x8a986f) {
  const _0x2458f7 = Number(_0x45566f?.maxByKind?.[_0x8a986f]);
  if (Number.isFinite(_0x2458f7) && _0x2458f7 >= 0) {
    return _0x2458f7;
  } else {
    return Infinity;
  }
}
function filterKindMaterials({
  allowedKinds: _0x3699f8,
  policy: _0x58f86e,
  kind: _0x3d55da,
  urls: _0x146c50,
  refs: _0x3f3ff9,
  entries: _0x489417
}) {
  const _0x401f7b = _0x3699f8.has(_0x3d55da) ? _0x146c50.slice(0, getKindMax(_0x58f86e, _0x3d55da)) : [];
  const set = new Set(_0x401f7b);
  return {
    urls: _0x401f7b,
    refs: _0x3f3ff9.filter(_0x5c7cfc => set.has(String(_0x5c7cfc?.url || "").trim())),
    entries: _0x489417.filter(_0x588c45 => set.has(String(_0x588c45?.url || "").trim()))
  };
}
export function resolveModelApiVideoInputMaterials({
  inputMaterials = {},
  modelManifest = null,
  nodeData = {}
} = {}) {
  const _0x246216 = {
    images: getInputArray(inputMaterials, "images"),
    imageRefs: getInputArray(inputMaterials, "imageRefs"),
    imageEntries: getInputArray(inputMaterials, "imageEntries"),
    videos: getInputArray(inputMaterials, "videos"),
    videoRefs: getInputArray(inputMaterials, "videoRefs"),
    videoEntries: getInputArray(inputMaterials, "videoEntries"),
    audios: getInputArray(inputMaterials, "audios"),
    audioEntries: getInputArray(inputMaterials, "audioEntries"),
    providerAssetRefs: getInputArray(inputMaterials, "providerAssetRefs")
  };
  if (!getActiveManifestInputPolicyVariant(modelManifest?.inputSlots, nodeData)) {
    return _0x246216;
  }
  const targetInputPolicy = getTargetInputPolicy({
    ...nodeData,
    type: nodeData?.type || "ai-video",
    model: nodeData?.model || modelManifest?.modelId || "",
    provider: nodeData?.provider || modelManifest?.provider || ""
  });
  const set = new Set(Array.isArray(targetInputPolicy?.allowedKinds) ? targetInputPolicy.allowedKinds : []);
  const _0x4b0c7f = filterKindMaterials({
    allowedKinds: set,
    policy: targetInputPolicy,
    kind: "image",
    urls: _0x246216.images,
    refs: _0x246216.imageRefs,
    entries: _0x246216.imageEntries
  });
  const _0x251f9b = filterKindMaterials({
    allowedKinds: set,
    policy: targetInputPolicy,
    kind: "video",
    urls: _0x246216.videos,
    refs: _0x246216.videoRefs,
    entries: _0x246216.videoEntries
  });
  const _0x15508e = filterKindMaterials({
    allowedKinds: set,
    policy: targetInputPolicy,
    kind: "audio",
    urls: _0x246216.audios,
    refs: [],
    entries: _0x246216.audioEntries
  });
  return {
    images: _0x4b0c7f.urls,
    imageRefs: _0x4b0c7f.refs,
    imageEntries: _0x4b0c7f.entries,
    videos: _0x251f9b.urls,
    videoRefs: _0x251f9b.refs,
    videoEntries: _0x251f9b.entries,
    audios: _0x15508e.urls,
    audioEntries: _0x15508e.entries,
    providerAssetRefs: _0x246216.providerAssetRefs
  };
}
