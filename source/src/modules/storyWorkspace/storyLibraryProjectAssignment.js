import { getStoryAssetAppearances, normalizeStoryAsset } from "./storyAssetAppearances.js";
function normalizeText(_0x1e9d2b) {
  return String(_0x1e9d2b || "").trim();
}
function getLibraryAssetSourceKey(_0x123221 = {}) {
  const text = normalizeText(_0x123221.sourceAssetId || _0x123221.assetId);
  const _0x3cc038 = Math.max(0, Math.trunc(Number(_0x123221.sourceItemIndex ?? _0x123221.itemIndex) || 0));
  return text + ":" + _0x3cc038;
}
function getLibraryAssetImage(asset = {}) {
  const _0x39f5e1 = normalizeText(asset.mediaKind || asset.type).toLowerCase();
  const text = normalizeText(asset.sourceUrl || asset.imageUrl);
  if (_0x39f5e1 !== "image" || !text) {
    return null;
  }
  return {
    imageUrl: text,
    sourceAssetId: normalizeText(asset.sourceAssetId || asset.assetId),
    sourceItemIndex: Math.max(0, Math.trunc(Number(asset.sourceItemIndex ?? asset.itemIndex) || 0))
  };
}
function createLibraryAppearanceId(_0x31f277 = {}, _0x5e0f3e = "", _0xce038c = new Set()) {
  const _0x2a0afb = normalizeText(_0x31f277.sourceAssetId || _0x31f277.assetId).replace(/[^\p{L}\p{N}_-]+/gu, "-").replace(/^-+|-+$/gu, "") || "asset";
  const _0x2cc9f4 = Math.max(0, Math.trunc(Number(_0x31f277.sourceItemIndex ?? _0x31f277.itemIndex) || 0));
  const _0x22f834 = (normalizeText(_0x5e0f3e) || "story-asset") + "-appearance-" + _0x2a0afb + "-" + (_0x2cc9f4 + 1);
  let _0x1544f7 = _0x22f834;
  let _0x1edff6 = 2;
  while (_0xce038c.has(_0x1544f7)) {
    _0x1544f7 = _0x22f834 + "-" + _0x1edff6;
    _0x1edff6 += 1;
  }
  _0xce038c.add(_0x1544f7);
  return _0x1544f7;
}
function createLibraryAppearance(_0x4f927c, _0x3a1ba9, _0x4ef5b9) {
  const libraryAssetImage = getLibraryAssetImage(_0x4f927c);
  return {
    id: _0x4ef5b9,
    name: normalizeText(_0x4f927c.name || _0x4f927c.assetName) || (_0x3a1ba9.kind === "scene" ? "新增场景形象" : _0x3a1ba9.kind === "prop" ? "新增道具形象" : "新增角色形象"),
    sourceOrigin: "library",
    sourceAssetId: libraryAssetImage.sourceAssetId,
    sourceItemIndex: libraryAssetImage.sourceItemIndex,
    occurrences: "总素材",
    prompt: "",
    imageUrl: libraryAssetImage.imageUrl,
    referenceImageUrl: "",
    error: ""
  };
}
function replaceLibraryAppearance(_0x5a483d, _0x5d25ac) {
  const libraryAssetImage = getLibraryAssetImage(_0x5d25ac);
  const {
    generatedImage: generatedImage,
    generatedImages: generatedImages,
    activeIndex: activeIndex,
    totalAssetRef: totalAssetRef,
    ..._0x9f5095
  } = _0x5a483d;
  return {
    ..._0x9f5095,
    sourceOrigin: "library",
    sourceAssetId: libraryAssetImage.sourceAssetId,
    sourceItemIndex: libraryAssetImage.sourceItemIndex,
    imageUrl: libraryAssetImage.imageUrl,
    error: ""
  };
}
function createEmptyResult(_0x4a534e, _0x3e5101, _0x483d9c = "") {
  return {
    assets: _0x4a534e,
    addedAssetIds: [],
    updatedAppearanceIds: [],
    existingAssetIds: [],
    skippedAssetIds: (Array.isArray(_0x3e5101) ? _0x3e5101 : []).map(normalizeText).filter(Boolean),
    targetAssetId: _0x483d9c
  };
}
export function addStoryLibraryAssetsToProject(_0x16c48e = [], _0x3981be = [], _0x5a7e7c = [], _0x344185 = "", {
  targetAppearanceId = "",
  createAppearance = false
} = {}) {
  const _0x36ce6a = Array.isArray(_0x16c48e) ? _0x16c48e : [];
  const text = normalizeText(_0x344185);
  const index = _0x36ce6a.findIndex(_0x4891a1 => normalizeText(_0x4891a1?.id) === text);
  if (index < 0) {
    return createEmptyResult(_0x36ce6a, _0x5a7e7c);
  }
  const _0x551576 = _0x36ce6a[index];
  const set = new Set((Array.isArray(_0x5a7e7c) ? _0x5a7e7c : []).map(normalizeText).filter(Boolean));
  const _0x2aee4f = (Array.isArray(_0x3981be) ? _0x3981be : []).filter(_0x3f9e8e => set.has(normalizeText(_0x3f9e8e?.id)));
  const _0x493210 = _0x2aee4f.filter(getLibraryAssetImage);
  const _0x506b9d = _0x2aee4f.filter(_0x564870 => !getLibraryAssetImage(_0x564870)).map(_0x34175d => normalizeText(_0x34175d?.id)).filter(Boolean);
  const storyAssetAppearances = getStoryAssetAppearances(_0x551576);
  const text2 = normalizeText(targetAppearanceId);
  if (text2) {
    const index2 = storyAssetAppearances.findIndex(_0x360cde => normalizeText(_0x360cde?.id) === text2);
    if (index2 < 0 || _0x493210.length !== 1) {
      return createEmptyResult(_0x36ce6a, _0x5a7e7c, text);
    }
    const _0x412130 = [...storyAssetAppearances];
    _0x412130[index2] = replaceLibraryAppearance(_0x412130[index2], _0x493210[0]);
    const storyAsset = normalizeStoryAsset({
      ..._0x551576,
      appearances: _0x412130
    }, index);
    return {
      assets: _0x36ce6a.map((_0x244922, _0x147c81) => _0x147c81 === index ? storyAsset : _0x244922),
      addedAssetIds: [],
      updatedAppearanceIds: [text2],
      existingAssetIds: [],
      skippedAssetIds: _0x506b9d,
      targetAssetId: text
    };
  }
  const set2 = new Set(storyAssetAppearances.map(_0x170921 => normalizeText(_0x170921?.id)).filter(Boolean));
  const map = new Map(storyAssetAppearances.filter(_0x2355e0 => normalizeText(_0x2355e0?.sourceOrigin) === "library").map(_0x1cd3e8 => [getLibraryAssetSourceKey(_0x1cd3e8), _0x1cd3e8]));
  const _0x3068ca = [];
  const _0x1667bb = [];
  _0x493210.forEach(_0x487fbf => {
    const libraryAssetSourceKey = getLibraryAssetSourceKey(_0x487fbf);
    const _0x5af4b5 = createAppearance ? null : map.get(libraryAssetSourceKey);
    if (_0x5af4b5) {
      _0x1667bb.push(_0x5af4b5.id);
      return;
    }
    const libraryAppearance = createLibraryAppearance(_0x487fbf, _0x551576, createLibraryAppearanceId(_0x487fbf, text, set2));
    _0x3068ca.push(libraryAppearance);
    map.set(libraryAssetSourceKey, libraryAppearance);
  });
  const storyAsset = normalizeStoryAsset({
    ..._0x551576,
    appearances: [...storyAssetAppearances, ..._0x3068ca]
  }, index);
  return {
    assets: _0x36ce6a.map((_0x51f656, _0x364767) => _0x364767 === index ? storyAsset : _0x51f656),
    addedAssetIds: _0x3068ca.map(_0x67db52 => _0x67db52.id),
    updatedAppearanceIds: [],
    existingAssetIds: _0x1667bb,
    skippedAssetIds: _0x506b9d,
    targetAssetId: text
  };
}
