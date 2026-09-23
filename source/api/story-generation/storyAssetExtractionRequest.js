import { normalizeStringArray, normalizeText } from "../utils/storyGenerationValues.js";
const REQUIRED_STORY_ASSET_INSTRUCTION = "requiredAssets 是由剧本结构确定的最低覆盖清单；每一项都必须按给定 kind 和 name 恰好返回一次，不得改名、合并或省略，同时继续从所提供的剧本证据发现清单外的必要资产。";
const CANDIDATE_STORY_ASSET_INSTRUCTION = "candidateAssets 只是本地召回线索，不是已确认资产或最低覆盖清单。必须逐项核验其 evidence 原文片段，只有片段明确支持且确需视觉一致性时才可返回；允许全部省略，禁止为照抄候选而创建资产。";
export const STORY_ASSET_COMPACT_RESPONSE_SCHEMA_VERSION = 2;
function normalizeStoryAssetClientKeyText(_0x1f7768 = "") {
  return normalizeText(_0x1f7768).normalize("NFKC").replace(/\s+/gu, "").replace(/[^\p{L}\p{N}]+/gu, "").toLowerCase();
}
function hashStoryAssetClientKeyText(_0x2d54b5 = "") {
  let _0x3e985d = 2166136261;
  const _0x4c32e3 = String(_0x2d54b5 || "");
  for (let _0x85a3e4 = 0; _0x85a3e4 < _0x4c32e3.length; _0x85a3e4 += 1) {
    _0x3e985d ^= _0x4c32e3.charCodeAt(_0x85a3e4);
    _0x3e985d = Math.imul(_0x3e985d, 16777619);
  }
  return (_0x3e985d >>> 0).toString(16).padStart(8, "0");
}
export function createStoryAssetContractClientKey({
  kind = "",
  tier = "",
  name = "",
  sourceSceneRefs = []
} = {}) {
  const text = normalizeText(kind);
  const _0x2ee6dc = tier === "required" ? "required" : "optional";
  const storyAssetClientKeyText = normalizeStoryAssetClientKeyText(name);
  const _0x966d32 = normalizeStringArray(sourceSceneRefs).map(normalizeStoryAssetClientKeyText).filter(Boolean).sort();
  const _0xe46b64 = "" + (text[0] || "a") + _0x2ee6dc[0] + "-";
  return "" + _0xe46b64 + hashStoryAssetClientKeyText([text, _0x2ee6dc, storyAssetClientKeyText, ..._0x966d32].join("\0"));
}
function createStoryAssetNames(_0x1eaf25, _0x4ec18f, _0x458820 = null, _0x596418 = false) {
  return normalizeStringArray(_0x1eaf25).flatMap(_0x32b776 => {
    const _0x1779d4 = Array.isArray(_0x458820?.[_0x32b776]) ? _0x458820[_0x32b776] : [];
    return normalizeStringArray(_0x4ec18f?.[_0x32b776]).map(_0x31ed8d => {
      const _0x409317 = _0x1779d4.find(_0x5bce6 => normalizeText(_0x5bce6?.name) === _0x31ed8d);
      const stringArray = normalizeStringArray(_0x409317?.sourceSceneRefs);
      const stringArray2 = normalizeStringArray(_0x409317?.sourceChapterIds);
      const text = normalizeText(_0x409317?.role);
      const text2 = normalizeText(_0x409317?.fixedTraits);
      const storyAssetContractClientKey = createStoryAssetContractClientKey({
        kind: _0x32b776,
        tier: "required",
        name: _0x31ed8d,
        sourceSceneRefs: stringArray
      });
      return {
        kind: _0x32b776,
        name: _0x31ed8d,
        ...(_0x596418 ? {
          clientKey: storyAssetContractClientKey
        } : {}),
        ...(_0x596418 && stringArray.length ? {
          sourceSceneRefs: stringArray
        } : {}),
        ...(_0x596418 && stringArray2.length ? {
          sourceChapterIds: stringArray2
        } : {}),
        ...(_0x596418 && _0x32b776 === "character" && text ? {
          role: text
        } : {}),
        ...(_0x596418 && _0x32b776 === "character" && text2 ? {
          fixedTraits: text2
        } : {})
      };
    });
  });
}
function createStoryAssetCandidates(_0xfb4525, _0x37520c, _0x369ce1 = false) {
  return normalizeStringArray(_0xfb4525).flatMap(_0x43c8b8 => {
    const _0x41e9c0 = Array.isArray(_0x37520c?.[_0x43c8b8]) ? _0x37520c[_0x43c8b8] : [];
    const map = new Map();
    _0x41e9c0.forEach(_0x5a5ab3 => {
      const text = normalizeText(_0x5a5ab3 && typeof _0x5a5ab3 === "object" ? _0x5a5ab3.name : _0x5a5ab3);
      if (!text) {
        return;
      }
      const text2 = normalizeText(_0x5a5ab3 && typeof _0x5a5ab3 === "object" ? _0x5a5ab3.evidence : "");
      const _0x543a7e = normalizeStringArray(_0x5a5ab3 && typeof _0x5a5ab3 === "object" ? _0x5a5ab3.sourceSceneRefs : []).slice(0, 3);
      const _0x2434d6 = normalizeStringArray(_0x5a5ab3 && typeof _0x5a5ab3 === "object" ? _0x5a5ab3.sourceChapterIds : []).slice(0, 3);
      const _0x1c0c89 = {
        kind: _0x43c8b8,
        name: text,
        ...(_0x369ce1 ? {
          clientKey: createStoryAssetContractClientKey({
            kind: _0x43c8b8,
            tier: "optional",
            name: text,
            sourceSceneRefs: _0x543a7e
          })
        } : {}),
        ...(text2 ? {
          evidence: text2
        } : {}),
        ...(_0x543a7e.length ? {
          sourceSceneRefs: _0x543a7e
        } : {}),
        ...(_0x2434d6.length ? {
          sourceChapterIds: _0x2434d6
        } : {})
      };
      if (!map.has(text)) {
        map.set(text, _0x1c0c89);
      }
    });
    return [...map.values()];
  });
}
export function createStoryAssetPromptContracts(_0x2c4ea0 = [], _0x4a7e46 = null, _0x4b8915 = null, _0x385753 = null, {
  includeClientKeys = false
} = {}) {
  const storyAssetCandidates = createStoryAssetCandidates(_0x2c4ea0, _0x4b8915, includeClientKeys);
  const storyAssetNames = createStoryAssetNames(_0x2c4ea0, _0x4a7e46, _0x385753, includeClientKeys);
  if (includeClientKeys) {
    const _0x3a9576 = [...storyAssetNames, ...storyAssetCandidates].map(_0xefb3e4 => _0xefb3e4.clientKey);
    if (new Set(_0x3a9576).size !== _0x3a9576.length) {
      throw new Error("资产合同生成了重复 clientKey，已在调用 API 前安全停止。");
    }
  }
  return {
    payload: {
      ...(storyAssetNames.length ? {
        requiredAssets: storyAssetNames
      } : {}),
      ...(storyAssetCandidates.length ? {
        candidateAssets: storyAssetCandidates
      } : {})
    },
    requirements: [...(storyAssetNames.length ? [REQUIRED_STORY_ASSET_INSTRUCTION] : []), ...(storyAssetCandidates.length ? [CANDIDATE_STORY_ASSET_INSTRUCTION] : [])]
  };
}
export function createStoryAssetExtractionStructuredOutput({
  assetKinds = [],
  schema: _0xffc983,
  fallback = "prompt",
  mode = "detailed"
} = {}) {
  const stringArray = normalizeStringArray(assetKinds);
  return {
    name: mode === "compact" ? "story_asset_" + (stringArray.join("_") || "all") + "_compact_v" + STORY_ASSET_COMPACT_RESPONSE_SCHEMA_VERSION : "story_asset_" + (stringArray.join("_") || "all") + "_detailed_v2",
    schema: _0xffc983,
    strict: true,
    fallback: fallback === "none" ? "none" : "prompt"
  };
}
