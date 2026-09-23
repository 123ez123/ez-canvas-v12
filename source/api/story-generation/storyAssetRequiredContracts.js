import { getStorySceneIdentityKey } from "../utils/storySceneIdentity.js";
const STORY_ASSET_KINDS = Object.freeze(["character", "scene", "prop"]);
function normalizeText(_0x2db8b7) {
  if (typeof _0x2db8b7 === "string") {
    return _0x2db8b7.trim();
  } else {
    return "";
  }
}
function normalizeStringArray(_0x4c83a6 = []) {
  return [...new Set((Array.isArray(_0x4c83a6) ? _0x4c83a6 : []).map(normalizeText).filter(Boolean))];
}
function normalizeAssetName(_0x2b5021 = "") {
  return normalizeText(_0x2b5021).normalize("NFKC").replace(/[（(][^（）()]{0,30}[）)]/gu, "").replace(/[^\p{L}\p{N}]+/gu, "").toLowerCase();
}
function createCharacterAliases(_0x20df91 = "") {
  const assetName = normalizeAssetName(_0x20df91);
  if (!assetName) {
    return [];
  }
  const _0x5cab78 = assetName.replace(/^(?:房东|编辑|医生|护士|警察|老师|老板|经理|店员|保安|司机|队长|主任|主管)/u, "");
  return [...new Set([assetName, _0x5cab78].filter(Boolean))];
}
function assetNamesMatch(_0x3b77b1, _0x45d2d7 = "", _0x2ace7b = "") {
  if (_0x3b77b1 === "scene") {
    const storySceneIdentityKey = getStorySceneIdentityKey(_0x45d2d7);
    const storySceneIdentityKey2 = getStorySceneIdentityKey(_0x2ace7b);
    return Boolean(storySceneIdentityKey && storySceneIdentityKey2 && (storySceneIdentityKey === storySceneIdentityKey2 || storySceneIdentityKey.includes(storySceneIdentityKey2) || storySceneIdentityKey2.includes(storySceneIdentityKey)));
  }
  if (_0x3b77b1 === "character") {
    const characterAliases = createCharacterAliases(_0x45d2d7);
    const characterAliases2 = createCharacterAliases(_0x2ace7b);
    return characterAliases.some(_0xd67542 => characterAliases2.includes(_0xd67542));
  }
  return normalizeAssetName(_0x45d2d7) === normalizeAssetName(_0x2ace7b);
}
function assetNamesMatchExactly(_0x122cc5, _0x31810d = "", _0x5519ac = "") {
  if (_0x122cc5 === "scene") {
    return Boolean(getStorySceneIdentityKey(_0x31810d) && getStorySceneIdentityKey(_0x31810d) === getStorySceneIdentityKey(_0x5519ac));
  }
  return normalizeAssetName(_0x31810d) === normalizeAssetName(_0x5519ac);
}
function normalizeStoryAssetCharacterRole(_0x1127a1 = "") {
  const _0x346ea5 = normalizeText(_0x1127a1).toLowerCase();
  if (/^(?:主角|protagonist|lead|hero)$/iu.test(_0x346ea5)) {
    return "主角";
  }
  if (/^(?:反派|antagonist|villain)$/iu.test(_0x346ea5)) {
    return "反派";
  }
  if (/^(?:路人|extra|passerby)$/iu.test(_0x346ea5)) {
    return "路人";
  }
  return "配角";
}
export function createStoryAssetRequiredContractsByKind({
  project = {},
  requirementEvidence = {},
  sourceScenes = [],
  requiredAssetNamesByKind = {}
} = {}) {
  const _0x168b85 = Array.isArray(project?.characters) ? project.characters : [];
  const map = new Map((Array.isArray(sourceScenes) ? sourceScenes : []).map(_0x439fec => [normalizeText(_0x439fec?.ref), normalizeText(_0x439fec?.episodeRef)]));
  const _0x3b3785 = Array.isArray(requirementEvidence?.hardRequired) ? requirementEvidence.hardRequired : [];
  return Object.fromEntries(STORY_ASSET_KINDS.map(_0x4c688a => [_0x4c688a, normalizeStringArray(requiredAssetNamesByKind?.[_0x4c688a]).map(_0x349885 => {
    const _0x2a0297 = _0x3b3785.filter(_0x3930e6 => _0x3930e6?.kind === _0x4c688a);
    const _0x125a55 = _0x2a0297.filter(_0x5636c7 => assetNamesMatchExactly(_0x4c688a, _0x5636c7?.name, _0x349885));
    const _0xd31f52 = _0x125a55.length ? _0x125a55 : _0x2a0297.filter(_0x4137b8 => assetNamesMatch(_0x4c688a, _0x4137b8?.name, _0x349885));
    const stringArray = normalizeStringArray(_0xd31f52.flatMap(_0x3f8131 => _0x3f8131?.hardSourceSceneRefs?.length ? _0x3f8131.hardSourceSceneRefs : _0x3f8131?.sourceSceneRefs || []));
    const stringArray2 = normalizeStringArray(stringArray.map(_0x199661 => map.get(_0x199661)));
    const _0x457755 = _0x4c688a === "character" ? _0x168b85.find(_0x5edd56 => assetNamesMatchExactly("character", _0x5edd56?.name, _0x349885)) : null;
    const _0x4bef1c = normalizeText(Array.isArray(_0x457755?.fixedTraits) ? _0x457755.fixedTraits.join("、") : _0x457755?.fixedTraits).slice(0, 160);
    return {
      name: _0x349885,
      sourceSceneRefs: stringArray,
      sourceChapterIds: stringArray2,
      ...(_0x4c688a === "character" ? {
        role: normalizeStoryAssetCharacterRole(_0x457755?.roleType || _0x457755?.role),
        ...(_0x4bef1c ? {
          fixedTraits: _0x4bef1c
        } : {})
      } : {})
    };
  })]));
}
export function lockStoryAssetRequiredSourceChapterIds(_0x1dec6f = {}, _0x38e716 = {}, _0x40d314 = {}) {
  return {
    ..._0x1dec6f,
    assets: (Array.isArray(_0x1dec6f?.assets) ? _0x1dec6f.assets : []).map(_0x9972d1 => {
      const text = normalizeText(_0x9972d1?.kind);
      const _0xcaa73f = [...(Array.isArray(_0x38e716?.[text]) ? _0x38e716[text] : []), ...(Array.isArray(_0x40d314?.[text]) ? _0x40d314[text] : [])];
      const _0x2422ec = _0xcaa73f.filter(_0x5621f4 => assetNamesMatchExactly(text, _0x9972d1?.name, _0x5621f4?.name));
      const _0x48bf4d = _0x2422ec.length ? _0x2422ec : _0xcaa73f.filter(_0x1c8162 => assetNamesMatch(text, _0x9972d1?.name, _0x1c8162?.name));
      const set = new Set(_0x48bf4d.map(_0x4708c7 => getStorySceneIdentityKey(_0x4708c7?.name)));
      const _0x5dd197 = text === "scene" && !_0x2422ec.length && set.size > 1 ? [] : _0x48bf4d;
      if (!_0x5dd197.length) {
        return _0x9972d1;
      }
      const stringArray = normalizeStringArray(_0x5dd197.flatMap(_0x15b2fc => _0x15b2fc.sourceChapterIds || []));
      if (!stringArray.length) {
        return _0x9972d1;
      }
      const _0x176c44 = text === "character" ? _0x5dd197.map(_0x5e0942 => normalizeText(_0x5e0942?.role)).find(_0x10af3d => ["主角", "配角", "反派", "路人"].includes(_0x10af3d)) : "";
      return {
        ..._0x9972d1,
        ...(_0x176c44 ? {
          role: _0x176c44
        } : {}),
        sourceChapterIds: stringArray,
        appearances: (Array.isArray(_0x9972d1?.appearances) ? _0x9972d1.appearances : []).map(_0x44bbf9 => ({
          ..._0x44bbf9,
          sourceChapterIds: stringArray
        }))
      };
    })
  };
}
